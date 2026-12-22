export type FeatureType = 'waterBody' | 'flood' | 'industrial' | 'landfill';

export interface LatLngPoint {
  latitude: number;
  longitude: number;
}

export interface RiskFeature {
  id: number;
  type: FeatureType;
  name: string;
  latitude: number;
  longitude: number;
  radiusM: number;
  bufferM: number;
  source: string;
  confidence: number;
  height?: number;
}

export interface ParcelRecord {
  id: number;
  surveyNo: string;
  district: string;
  mandal: string;
  village: string;
  latitude: number;
  longitude: number;
  radiusM: number;
  zone: string;
  authority: string;
  permittedFloors: number;
  maxHeightM: number;
  floorGuidance: string;
  roadWidthM: number;
  fsiNote: string;
  soilType: string;
  groundwaterNote: string;
  seismicZone: string;
  currentHolderName: string;
  ownershipType: string;
  khataNo: string;
  landClassification: string;
  mutationStatus: string;
  extentLabel: string;
  historySummary: string;
  dataSource: string;
}

export interface LandPaper {
  id: number;
  parcelId: number;
  year: number;
  documentNo: string;
  documentType: string;
  summary: string;
  fromParty: string;
  toParty: string;
  status: string;
  source: string;
}

export interface EarthquakeEvent {
  id: number;
  eventDate: string; // ISO-8601 UTC timestamp
  magnitude: number;
  depthKm: number;
  latitude: number;
  longitude: number;
  locationName: string;
  source: string;
}

export interface CommunityReport {
  id?: number;
  type: FeatureType;
  note: string;
  latitude: number;
  longitude: number;
  createdAt: string;
}

export interface Flag {
  category: FeatureType;
  title: string;
  detail: string;
  distanceM: number;
  severity: number;
  source: string;
  confidence: number;
}

export interface LandReport {
  latitude: number;
  longitude: number;
  overallScore: number;
  verdict: string;
  waterScore: number;
  floodScore: number;
  industrialScore: number;
  landfillScore: number;
  flags: Flag[];
  checklist: string[];
  generatedAt: string;
}

export interface LandHistoryEvent {
  year: number;
  landUse: string;
  note: string;
  source: string;
}

export interface ParcelReport {
  points: LatLngPoint[];
  centroidLatitude: number;
  centroidLongitude: number;
  areaSqM: number;
  areaSqYards: number;
  areaAcres: number;
  perimeterM: number;
  withinTelangana: boolean;
  exactRecordMatch: boolean;
  districtEstimate: string;
  mandalVillageLabel: string;
  authority: string;
  zone: string;
  surveyReference: string;
  riskReport: LandReport;
  permittedFloors: number;
  maxHeightM: number;
  floorGuidance: string;
  roadWidthM: number;
  fsiNote: string;
  setbackNote: string;
  soilType: string;
  groundwaterNote: string;
  seismicZone: string;
  currentHolderName: string;
  ownershipType: string;
  khataNo: string;
  landClassification: string;
  mutationStatus: string;
  extentLabel: string;
  papers: LandPaper[];
  historyEvents: LandHistoryEvent[];
  earthquakeCount: number;
  earthquakeSearchRadiusKm: number;
  maxEarthquakeMagnitude: number;
  earthquakes: EarthquakeEvent[];
  dataDisclaimer: string;
  generatedAt: string;
  dataSourceMode?: 'live-api' | 'edge-local';
  overpassChecked?: boolean;
}

export interface MapOverview {
  riskFeatures: RiskFeature[];
  sampleParcels: ParcelRecord[];
  earthquakes: EarthquakeEvent[];
  communityReportsCount?: number;
}

export interface TelanganaHub {
  label: string;
  latitude: number;
  longitude: number;
  zoom: number;
}

export interface ScreeningDataset {
  riskFeatures: RiskFeature[];
  sampleParcels: ParcelRecord[];
  landPapers: LandPaper[];
  earthquakes: EarthquakeEvent[];
}
