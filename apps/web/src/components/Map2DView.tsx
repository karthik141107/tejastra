import {
  TELANGANA_BORDER,
  TELANGANA_BOUNDS,
  type LatLngPoint,
  type MapOverview,
  type ParcelRecord,
} from '@landpast/core';
import L from 'leaflet';
import 'leaflet/dist/leaflet.css';
import { useEffect, useRef } from 'react';

import { COLORS, magnitudeColor, riskZoneColor } from '../colors';

export interface CameraState {
  latitude: number;
  longitude: number;
  zoom: number;
}

interface Map2DViewProps {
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
}

export function Map2DView(props: Map2DViewProps) {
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
  } = props;

  const containerRef = useRef<HTMLDivElement | null>(null);
  const mapRef = useRef<L.Map | null>(null);
  const overlaysRef = useRef<L.LayerGroup | null>(null);
  const parcelRef = useRef<L.LayerGroup | null>(null);
  const onMapTapRef = useRef(onMapTap);
  const onSelectParcelRef = useRef(onSelectSampleParcel);
  const onCameraChangeRef = useRef(onCameraChange);

  onMapTapRef.current = onMapTap;
  onSelectParcelRef.current = onSelectSampleParcel;
  onCameraChangeRef.current = onCameraChange;

  useEffect(() => {
    if (!containerRef.current || mapRef.current) return;

    const map = L.map(containerRef.current, {
      center: [camera.latitude, camera.longitude],
      zoom: camera.zoom,
      minZoom: 6,
      maxZoom: 19,
      zoomControl: true,
    });

    L.tileLayer('https://tile.openstreetmap.org/{z}/{x}/{y}.png', {
      maxZoom: 19,
      attribution: '&copy; OpenStreetMap contributors',
    }).addTo(map);

    // Simplified Telangana state boundary outline
    L.polygon(
      TELANGANA_BORDER.map(([lat, lng]) => [lat, lng] as [number, number]),
      {
        color: COLORS.primary,
        weight: 2.2,
        opacity: 0.72,
        fillColor: COLORS.primary,
        fillOpacity: 0.05,
        interactive: false,
      },
    ).addTo(map);

    overlaysRef.current = L.layerGroup().addTo(map);
    parcelRef.current = L.layerGroup().addTo(map);

    map.on('click', (e: L.LeafletMouseEvent) => {
      onMapTapRef.current({ latitude: e.latlng.lat, longitude: e.latlng.lng });
    });

    map.on('moveend', () => {
      const c = map.getCenter();
      onCameraChangeRef.current({
        latitude: c.lat,
        longitude: c.lng,
        zoom: map.getZoom(),
      });
    });

    mapRef.current = map;

    return () => {
      map.remove();
      mapRef.current = null;
      overlaysRef.current = null;
      parcelRef.current = null;
    };
  }, []);

  // Respond to explicit "Fit Telangana" button.
  useEffect(() => {
    if (!mapRef.current || fitSignal === 0) return;
    mapRef.current.fitBounds(
      [
        [TELANGANA_BOUNDS.south, TELANGANA_BOUNDS.west],
        [TELANGANA_BOUNDS.north, TELANGANA_BOUNDS.east],
      ],
      { padding: [28, 28] },
    );
  }, [fitSignal]);

  // Respond to district quick-jump / sample parcel click.
  useEffect(() => {
    if (!mapRef.current || jumpSignal === 0) return;
    mapRef.current.setView([camera.latitude, camera.longitude], camera.zoom, { animate: true });
  }, [jumpSignal]);

  // Render overlay layers (risk zones, earthquakes, sample plots).
  useEffect(() => {
    const group = overlaysRef.current;
    if (!group) return;
    group.clearLayers();
    if (!overview) return;

    if (showRiskZones) {
      for (const f of overview.riskFeatures) {
        const color = riskZoneColor(f.type);
        const circle = L.circle([f.latitude, f.longitude], {
          radius: f.radiusM + f.bufferM,
          color,
          weight: 1.4,
          opacity: 0.6,
          fillColor: color,
          fillOpacity: 0.14,
          interactive: true,
        });
        circle.bindTooltip(
          `<strong>${f.name}</strong><br/>${f.type} · radius ${Math.round(f.radiusM)}m + buffer ${Math.round(f.bufferM)}m`,
          { sticky: true },
        );
        circle.addTo(group);
      }
    }

    if (showEarthquakes) {
      for (const q of overview.earthquakes) {
        const color = magnitudeColor(q.magnitude);
        const icon = L.divIcon({
          className: '',
          html: `<div class="lp-quake-marker" style="width:24px;height:24px;background:${color}33;border:1.6px solid ${color}"><div class="lp-quake-dot" style="background:${color}"></div></div>`,
          iconSize: [24, 24],
          iconAnchor: [12, 12],
        });
        const marker = L.marker([q.latitude, q.longitude], { icon });
        marker.bindTooltip(`M${q.magnitude.toFixed(1)} · ${q.locationName}`);
        marker.addTo(group);
      }
    }

    if (showSampleParcels) {
      for (const p of overview.sampleParcels) {
        const icon = L.divIcon({
          className: '',
          html: `<div class="lp-parcel-marker" title="${p.district} — ${p.surveyNo}">
            <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
              <path d="M6 22V4a2 2 0 0 1 2-2h8a2 2 0 0 1 2 2v18Z"/>
              <path d="M6 12H4a2 2 0 0 0-2 2v6a2 2 0 0 0 2 2h2"/>
              <path d="M18 9h2a2 2 0 0 1 2 2v9a2 2 0 0 1-2 2h-2"/>
            </svg>
          </div>`,
          iconSize: [30, 30],
          iconAnchor: [15, 15],
        });
        const marker = L.marker([p.latitude, p.longitude], { icon });
        marker.bindTooltip(`${p.district} — ${p.surveyNo}<br/>Tap to load 4-point demo plot`);
        marker.on('click', (e) => {
          L.DomEvent.stopPropagation(e);
          onSelectParcelRef.current(p);
        });
        marker.addTo(group);
      }
    }
  }, [overview, showRiskZones, showSampleParcels, showEarthquakes]);

  // Render selected 4-corner polygon & numbered markers.
  useEffect(() => {
    const group = parcelRef.current;
    if (!group) return;
    group.clearLayers();

    if (points.length >= 3) {
      L.polygon(
        orderedPolygon.map((p) => [p.latitude, p.longitude] as [number, number]),
        {
          color: COLORS.primary,
          weight: 2.5,
          fillColor: COLORS.primary,
          fillOpacity: 0.24,
          interactive: false,
        },
      ).addTo(group);
    } else if (points.length === 2) {
      L.polyline(
        points.map((p) => [p.latitude, p.longitude] as [number, number]),
        {
          color: COLORS.primary,
          weight: 2.4,
          interactive: false,
        },
      ).addTo(group);
    }

    points.forEach((p, idx) => {
      const icon = L.divIcon({
        className: '',
        html: `<div class="lp-pin-marker">${idx + 1}</div>`,
        iconSize: [28, 28],
        iconAnchor: [14, 14],
      });
      L.marker([p.latitude, p.longitude], { icon, interactive: false }).addTo(group);
    });
  }, [points, orderedPolygon]);

  return <div ref={containerRef} className="h-full w-full" aria-label="2D Telangana land map" />;
}
