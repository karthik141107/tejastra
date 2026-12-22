import type { LatLngPoint } from '@landpast/core';
import L from 'leaflet';
import 'leaflet/dist/leaflet.css';
import { useEffect, useRef } from 'react';

import { COLORS } from '../colors';

export function MiniParcelMap({ points }: { points: LatLngPoint[] }) {
  const ref = useRef<HTMLDivElement | null>(null);

  useEffect(() => {
    if (!ref.current || points.length < 3) return;
    const map = L.map(ref.current, {
      scrollWheelZoom: false,
      doubleClickZoom: false,
      zoomControl: false,
      attributionControl: false,
    });

    L.tileLayer('https://tile.openstreetmap.org/{z}/{x}/{y}.png', { maxZoom: 19 }).addTo(map);

    const coords = points.map((p) => [p.latitude, p.longitude] as [number, number]);
    const poly = L.polygon(coords, {
      color: COLORS.primary,
      weight: 2.5,
      fillColor: COLORS.primary,
      fillOpacity: 0.22,
    }).addTo(map);

    points.forEach((p, idx) => {
      const icon = L.divIcon({
        className: '',
        html: `<div class="lp-pin-marker-sm">${idx + 1}</div>`,
        iconSize: [22, 22],
        iconAnchor: [11, 11],
      });
      L.marker([p.latitude, p.longitude], { icon, interactive: false }).addTo(map);
    });

    map.fitBounds(poly.getBounds(), { padding: [32, 32], maxZoom: 18 });
    return () => {
      map.remove();
    };
  }, [points]);

  return <div ref={ref} className="h-[210px] w-full overflow-hidden rounded-[10px] border border-lp-border" />;
}
