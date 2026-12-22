import type { FeatureType } from '@landpast/core';

export const COLORS = {
  background: '#F6F5F1',
  surface: '#FFFFFF',
  surfaceMuted: '#EFEDE7',
  border: '#E2DFD7',
  borderStrong: '#CBC6B9',
  primary: '#264D47',
  primarySoft: '#E6EFEC',
  textPrimary: '#1C242B',
  textSecondary: '#5C6770',
  textTertiary: '#838E96',
  riskLow: '#2E7D5B',
  riskModerate: '#B2741A',
  riskHigh: '#B85020',
  riskCritical: '#9E3434',
  water: '#3E7891',
  noticeBg: '#F7F2E8',
  noticeBorder: '#E4D6BC',
  noticeText: '#755522',
} as const;

export function scoreColor(score: number): string {
  if (score < 25) return COLORS.riskLow;
  if (score < 50) return COLORS.riskModerate;
  if (score < 75) return COLORS.riskHigh;
  return COLORS.riskCritical;
}

export function magnitudeColor(magnitude: number): string {
  if (magnitude >= 5.0) return COLORS.riskCritical;
  if (magnitude >= 4.0) return COLORS.riskHigh;
  if (magnitude >= 3.0) return COLORS.riskModerate;
  return COLORS.textSecondary;
}

export function riskZoneColor(type: FeatureType): string {
  switch (type) {
    case 'waterBody':
      return COLORS.water;
    case 'flood':
      return COLORS.riskModerate;
    case 'industrial':
      return COLORS.riskHigh;
    case 'landfill':
      return COLORS.riskCritical;
  }
}
