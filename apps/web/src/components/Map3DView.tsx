import {
  TELANGANA_BORDER,
  TELANGANA_BOUNDS,
  buildCirclePolygonLngLat,
  sampleParcelAround,
  type LatLngPoint,
  type MapOverview,
  type ParcelRecord,
} from '@landpast/core';
import maplibregl from 'maplibre-gl';
import 'maplibre-gl/dist/maplibre-gl.css';
import { useEffect, useRef } from 'react';

import { COLORS, magnitudeColor, riskZoneColor } from '../colors';
import type { CameraState } from './Map2DView';

const DEFAULT_STYLE_URL =
  (import.meta.env.VITE_MAP_3D_STYLE_URL as string | undefined) ||
  'https://tiles.openfreemap.org/styles/liberty';

interface Map3DViewProps {
  camera: CameraState;
  fitSignal: number;
  jumpSignal: number;
  overview: MapOverview | null;
  points: LatLngPoint[];
  orderedPolygon: LatLngPoint[];
  showRiskZones: boolean;
  showSampleParcels: boolean;
  showEarthquakes: boolean;
  onMapTap: (point: LatLngPoint) => void;
  onSelectSampleParcel: (parcel: ParcelRecord) => void;
  onCameraChange: (cam: CameraState) => void;
  onFallbackTo2D: (reason: string) => void;
}

function emptyFeatureCollection(): GeoJSON.FeatureCollection {
  return { type: 'FeatureCollection', features: [] };
}

function isWebGLAvailable(): boolean {
  try {
    const canvas = document.createElement('canvas');
    return Boolean(
      window.WebGLRenderingContext &&
        (canvas.getContext('webgl2') || canvas.getContext('webgl') || canvas.getContext('experimental-webgl')),
    );
  } catch {
    return false;
  }
}

export function Map3DView(props: Map3DViewProps) {
  const {
    camera,
    fitSignal,
    jumpSignal,
    overview,
    points,
    orderedPolygon,
    showRiskZones,
    showSampleParcels,
    showEarthquakes,
    onMapTap,
    onSelectSampleParcel,
    onCameraChange,
    onFallbackTo2D,
  } = props;

  const containerRef = useRef<HTMLDivElement | null>(null);
  const mapRef = useRef<maplibregl.Map | null>(null);
  const loadedRef = useRef(false);
  const markersRef = useRef<maplibregl.Marker[]>([]);

  const onMapTapRef = useRef(onMapTap);
  const onSelectParcelRef = useRef(onSelectSampleParcel);
  const onCameraChangeRef = useRef(onCameraChange);
  const onFallbackRef = useRef(onFallbackTo2D);

  onMapTapRef.current = onMapTap;
  onSelectParcelRef.current = onSelectSampleParcel;
  onCameraChangeRef.current = onCameraChange;
  onFallbackRef.current = onFallbackTo2D;

  useEffect(() => {
    if (!containerRef.current || mapRef.current) return;

    if (!isWebGLAvailable()) {
      onFallbackRef.current('WebGL is not supported on this device — switched to 2D map.');
      return;
    }

    let settled = false;
    const timeoutId = window.setTimeout(() => {
      if (!settled) {
        settled = true;
        onFallbackRef.current('3D map style timed out after 12 seconds — switched to 2D map.');
      }
    }, 12_000);

    let map: maplibregl.Map;
    try {
      map = new maplibregl.Map({
        container: containerRef.current,
        style: DEFAULT_STYLE_URL,
        center: [camera.longitude, camera.latitude],
        zoom: Math.max(5.5, camera.zoom - 0.5),
        pitch: 0,
        bearing: 0,
        maxPitch: 75,
        attributionControl: { compact: true },
      });
    } catch {
      window.clearTimeout(timeoutId);
      onFallbackRef.current('Could not initialize 3D map — switched to 2D map.');
      return;
    }

    map.addControl(new maplibregl.NavigationControl({ visualizePitch: true }), 'top-right');

    map.on('error', (e) => {
      // Only fall back if initial style fails to load.
      if (!settled && e?.error) {
        settled = true;
        window.clearTimeout(timeoutId);
        onFallbackRef.current('3D map style failed to load — switched to 2D map.');
      }
    });

    map.on('load', () => {
      if (settled) return;
      settled = true;
      loadedRef.current = true;
      window.clearTimeout(timeoutId);

      // Telangana state border
      map.addSource('tg-border', {
        type: 'geojson',
        data: {
          type: 'Feature',
          properties: {},
          geometry: {
            type: 'Polygon',
            coordinates: [[
              ...TELANGANA_BORDER.map(([lat, lng]) => [lng, lat]),
              [TELANGANA_BORDER[0][1], TELANGANA_BORDER[0][0]],
            ]],
          },
        },
      });
      map.addLayer({
        id: 'tg-border-fill',
        type: 'fill',
        source: 'tg-border',
        paint: { 'fill-color': COLORS.primary, 'fill-opacity': 0.04 },
      });
      map.addLayer({
        id: 'tg-border-line',
        type: 'line',
        source: 'tg-border',
        paint: { 'line-color': COLORS.primary, 'line-width': 2.2, 'line-opacity': 0.75 },
      });

      // Height-extruded Risk Zones
      map.addSource('risk-zones', { type: 'geojson', data: emptyFeatureCollection() });
      map.addLayer({
        id: 'risk-zones-extrusion',
        type: 'fill-extrusion',
        source: 'risk-zones',
        paint: {
          'fill-extrusion-color': ['get', 'color'],
          'fill-extrusion-height': ['get', 'height'],
          'fill-extrusion-base': 0,
          'fill-extrusion-opacity': 0.38,
        },
      });

      // Height-extruded Sample Surveyed Parcels (uses maxHeightM)
      map.addSource('sample-parcels', { type: 'geojson', data: emptyFeatureCollection() });
      map.addLayer({
        id: 'sample-parcels-extrusion',
        type: 'fill-extrusion',
        source: 'sample-parcels',
        paint: {
          'fill-extrusion-color': COLORS.primary,
          'fill-extrusion-height': ['get', 'height'],
          'fill-extrusion-base': 0,
          'fill-extrusion-opacity': 0.78,
        },
      });

      // Selected 4-corner plot extruded at 18 m
      map.addSource('selected-parcel', { type: 'geojson', data: emptyFeatureCollection() });
      map.addLayer({
        id: 'selected-parcel-extrusion',
        type: 'fill-extrusion',
        source: 'selected-parcel',
        paint: {
          'fill-extrusion-color': COLORS.primary,
          'fill-extrusion-height': 18,
          'fill-extrusion-base': 0,
          'fill-extrusion-opacity': 0.65,
        },
      });

      // Selected polyline (when 2 points placed)
      map.addSource('selected-line', { type: 'geojson', data: emptyFeatureCollection() });
      map.addLayer({
        id: 'selected-line-layer',
        type: 'line',
        source: 'selected-line',
        paint: { 'line-color': COLORS.primary, 'line-width': 3 },
      });

      // Earthquakes layer
      map.addSource('earthquakes', { type: 'geojson', data: emptyFeatureCollection() });
      map.addLayer({
        id: 'earthquakes-circle',
        type: 'circle',
        source: 'earthquakes',
        paint: {
          'circle-radius': ['interpolate', ['linear'], ['get', 'magnitude'], 2.5, 6, 5.8, 13],
          'circle-color': ['get', 'color'],
          'circle-opacity': 0.45,
          'circle-stroke-color': ['get', 'color'],
          'circle-stroke-width': 2,
        },
      });

      // Smooth 0° -> 60° tilt animation after style load.
      map.easeTo({ pitch: 60, bearing: -12, duration: 1100 });

      syncSources(map);

      // Click on sample parcel extrusion -> auto-fill plot.
      map.on('click', 'sample-parcels-extrusion', (e) => {
        const feat = e.features?.[0];
        const parcelId = Number(feat?.properties?.parcelId);
        const match = overview?.sampleParcels.find((p) => p.id === parcelId);
        if (match) {
          onSelectParcelRef.current(match);
        }
      });

      // Tooltip on risk zone click
      map.on('click', (e) => {
        const hits = map.queryRenderedFeatures(e.point, { layers: ['sample-parcels-extrusion'] });
        if (hits.length > 0) return;
        onMapTapRef.current({ latitude: e.lngLat.lat, longitude: e.lngLat.lng });
      });

      map.on('moveend', () => {
        const c = map.getCenter();
        onCameraChangeRef.current({
          latitude: c.lat,
          longitude: c.lng,
          zoom: map.getZoom(),
        });
      });
    });

    function syncSources(m: maplibregl.Map) {
      updateGeoJsonSources(m, overview, orderedPolygon, points, showRiskZones, showSampleParcels, showEarthquakes);
    }

    mapRef.current = map;

    return () => {
      window.clearTimeout(timeoutId);
      loadedRef.current = false;
      markersRef.current.forEach((mk) => mk.remove());
      markersRef.current = [];
      map.remove();
      mapRef.current = null;
    };
  }, []);

  useEffect(() => {
    const map = mapRef.current;
    if (!map || !loadedRef.current) return;
    updateGeoJsonSources(map, overview, orderedPolygon, points, showRiskZones, showSampleParcels, showEarthquakes);
  }, [overview, orderedPolygon, points, showRiskZones, showSampleParcels, showEarthquakes]);

  // Numbered corner markers
  useEffect(() => {
    const map = mapRef.current;
    markersRef.current.forEach((mk) => mk.remove());
    markersRef.current = [];
    if (!map) return;

    points.forEach((p, idx) => {
      const el = document.createElement('div');
      el.className = 'lp-pin-marker';
      el.textContent = String(idx + 1);
      const mk = new maplibregl.Marker({ element: el })
        .setLngLat([p.longitude, p.latitude])
        .addTo(map);
      markersRef.current.push(mk);
    });
  }, [points]);

  useEffect(() => {
    if (!mapRef.current || fitSignal === 0) return;
    mapRef.current.fitBounds(
      [
        [TELANGANA_BOUNDS.west, TELANGANA_BOUNDS.south],
        [TELANGANA_BOUNDS.east, TELANGANA_BOUNDS.north],
      ],
      { padding: 36, pitch: 45, duration: 900 },
    );
  }, [fitSignal]);

  useEffect(() => {
    if (!mapRef.current || jumpSignal === 0) return;
    mapRef.current.flyTo({
      center: [camera.longitude, camera.latitude],
      zoom: Math.max(camera.zoom - 0.3, 10),
      pitch: 60,
      duration: 900,
    });
  }, [jumpSignal]);

  return <div ref={containerRef} className="h-full w-full" aria-label="3D Telangana MapLibre map" />;
}

function updateGeoJsonSources(
  map: maplibregl.Map,
  overview: MapOverview | null,
  orderedPolygon: LatLngPoint[],
  points: LatLngPoint[],
  showRiskZones: boolean,
  showSampleParcels: boolean,
  showEarthquakes: boolean,
) {
  const riskSrc = map.getSource('risk-zones') as maplibregl.GeoJSONSource | undefined;
  if (riskSrc) {
    if (showRiskZones && overview) {
      riskSrc.setData({
        type: 'FeatureCollection',
        features: overview.riskFeatures.map((f) => ({
          type: 'Feature',
          properties: {
            name: f.name,
            type: f.type,
            color: riskZoneColor(f.type),
            height: f.height ?? 18,
          },
          geometry: {
            type: 'Polygon',
            coordinates: [buildCirclePolygonLngLat(f.latitude, f.longitude, f.radiusM + f.bufferM, 36)],
          },
        })),
      });
    } else {
      riskSrc.setData(emptyFeatureCollection());
    }
  }

  const parcelSrc = map.getSource('sample-parcels') as maplibregl.GeoJSONSource | undefined;
  if (parcelSrc) {
    if (showSampleParcels && overview) {
      parcelSrc.setData({
        type: 'FeatureCollection',
        features: overview.sampleParcels.map((p) => {
          const ring = sampleParcelAround(
            { latitude: p.latitude, longitude: p.longitude },
            0.0005,
            0.0006,
          ).map((pt) => [pt.longitude, pt.latitude]);
          ring.push(ring[0]);
          return {
            type: 'Feature',
            properties: {
              parcelId: p.id,
              surveyNo: p.surveyNo,
              height: Math.max(10, p.maxHeightM),
            },
            geometry: { type: 'Polygon', coordinates: [ring] },
          };
        }),
      });
    } else {
      parcelSrc.setData(emptyFeatureCollection());
    }
  }

  const quakeSrc = map.getSource('earthquakes') as maplibregl.GeoJSONSource | undefined;
  if (quakeSrc) {
    if (showEarthquakes && overview) {
      quakeSrc.setData({
        type: 'FeatureCollection',
        features: overview.earthquakes.map((q) => ({
          type: 'Feature',
          properties: {
            magnitude: q.magnitude,
            color: magnitudeColor(q.magnitude),
            locationName: q.locationName,
          },
          geometry: { type: 'Point', coordinates: [q.longitude, q.latitude] },
        })),
      });
    } else {
      quakeSrc.setData(emptyFeatureCollection());
    }
  }

  const selSrc = map.getSource('selected-parcel') as maplibregl.GeoJSONSource | undefined;
  if (selSrc) {
    if (points.length >= 3) {
      const ring = orderedPolygon.map((pt) => [pt.longitude, pt.latitude]);
      ring.push(ring[0]);
      selSrc.setData({
        type: 'FeatureCollection',
        features: [
          {
            type: 'Feature',
            properties: {},
            geometry: { type: 'Polygon', coordinates: [ring] },
          },
        ],
      });
    } else {
      selSrc.setData(emptyFeatureCollection());
    }
  }

  const lineSrc = map.getSource('selected-line') as maplibregl.GeoJSONSource | undefined;
  if (lineSrc) {
    if (points.length === 2) {
      lineSrc.setData({
        type: 'FeatureCollection',
        features: [
          {
            type: 'Feature',
            properties: {},
            geometry: {
              type: 'LineString',
              coordinates: points.map((pt) => [pt.longitude, pt.latitude]),
            },
          },
        ],
      });
    } else {
      lineSrc.setData(emptyFeatureCollection());
    }
  }
}
