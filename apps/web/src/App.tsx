import {
  TELANGANA_CENTER,
  TELANGANA_HUBS,
  computePolygonAreaSqM,
  computePolygonPerimeterM,
  orderPolygonPoints,
  sampleParcelAround,
  type LatLngPoint,
  type MapOverview,
  type ParcelRecord,
  type ParcelReport,
} from '@landpast/core';
import {
  Box,
  Layers,
  Map as MapIcon,
  Maximize2,
  Search,
  Square,
  Undo2,
} from 'lucide-react';
import { Suspense, lazy, useCallback, useEffect, useMemo, useState } from 'react';

import { checkParcel, fetchMapOverview } from './api';
import { COLORS } from './colors';
import { Map2DView, type CameraState } from './components/Map2DView';
import { ParcelReportScreen } from './components/ParcelReportScreen';

const Map3DView = lazy(() =>
  import('./components/Map3DView').then((mod) => ({ default: mod.Map3DView })),
);

export function App() {
  const [overview, setOverview] = useState<MapOverview | null>(null);
  const [backendMode, setBackendMode] = useState<'live-api' | 'edge-local'>('edge-local');
  const [loadingOverview, setLoadingOverview] = useState(true);

  const [points, setPoints] = useState<LatLngPoint[]>([]);
  const [loadingReport, setLoadingReport] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [report, setReport] = useState<ParcelReport | null>(null);
  const [toast, setToast] = useState<string | null>(null);

  const [is3D, setIs3D] = useState(false);
  const [showRiskZones, setShowRiskZones] = useState(true);
  const [showSampleParcels, setShowSampleParcels] = useState(true);
  const [showEarthquakes, setShowEarthquakes] = useState(true);
  const [selectedHub, setSelectedHub] = useState<string>('');

  const [camera, setCamera] = useState<CameraState>({
    latitude: TELANGANA_CENTER.latitude,
    longitude: TELANGANA_CENTER.longitude,
    zoom: 7.3,
  });
  const [fitSignal, setFitSignal] = useState(0);
  const [jumpSignal, setJumpSignal] = useState(0);

  const showToast = useCallback((message: string) => {
    setToast(message);
    window.setTimeout(() => {
      setToast((prev) => (prev === message ? null : prev));
    }, 3200);
  }, []);

  useEffect(() => {
    let active = true;
    fetchMapOverview()
      .then(({ data, mode }) => {
        if (!active) return;
        setOverview(data);
        setBackendMode(mode);
      })
      .finally(() => {
        if (active) setLoadingOverview(false);
      });
    return () => {
      active = false;
    };
  }, []);

  const orderedPolygon = useMemo(() => orderPolygonPoints(points), [points]);
  const areaSqM = points.length >= 3 ? computePolygonAreaSqM(points) : 0;
  const areaSqYd = areaSqM * 1.1959900463;
  const areaAcres = areaSqM / 4046.8564224;
  const perimeterM = points.length >= 2 ? computePolygonPerimeterM(points) : 0;
  const ready = points.length === 4;

  const handleMapTap = useCallback(
    (point: LatLngPoint) => {
      setPoints((prev) => {
        if (prev.length >= 4) {
          showToast('4 corners selected. Clear or undo a point to adjust the plot.');
          return prev;
        }
        return [...prev, point];
      });
      setError(null);
    },
    [showToast],
  );

  const handleUndo = () => {
    setPoints((prev) => prev.slice(0, -1));
    setError(null);
  };

  const handleClear = () => {
    setPoints([]);
    setError(null);
  };

  const handleFitTelangana = () => {
    setSelectedHub('');
    setFitSignal((s) => s + 1);
  };

  const handleJumpHub = (label: string, autofillSample: boolean) => {
    const hub = TELANGANA_HUBS.find((h) => h.label === label) ?? TELANGANA_HUBS[0];
    setSelectedHub(hub.label);
    setCamera({
      latitude: hub.latitude,
      longitude: hub.longitude,
      zoom: autofillSample ? 16.5 : hub.zoom,
    });
    setJumpSignal((s) => s + 1);
    if (autofillSample) {
      setPoints(sampleParcelAround({ latitude: hub.latitude, longitude: hub.longitude }));
      setError(null);
    }
  };

  const handleSelectSampleParcel = useCallback((parcel: ParcelRecord) => {
    setSelectedHub(parcel.district);
    setCamera({ latitude: parcel.latitude, longitude: parcel.longitude, zoom: 16.5 });
    setJumpSignal((s) => s + 1);
    setPoints(sampleParcelAround({ latitude: parcel.latitude, longitude: parcel.longitude }));
    setError(null);
  }, []);

  const handleInspect = async () => {
    if (!ready) return;
    setLoadingReport(true);
    setError(null);
    try {
      const result = await checkParcel(points);
      setReport(result);
    } catch (e) {
      setError(`Could not generate report: ${e instanceof Error ? e.message : String(e)}`);
    } finally {
      setLoadingReport(false);
    }
  };

  const handleFallbackTo2D = useCallback(
    (reason: string) => {
      setIs3D(false);
      showToast(reason);
    },
    [showToast],
  );

  if (report) {
    return (
      <>
        <ParcelReportScreen report={report} onBack={() => setReport(null)} onToast={showToast} />
        {toast && <Toast message={toast} />}
      </>
    );
  }

  return (
    <div className="flex h-screen flex-col overflow-hidden bg-lp-bg">
      {/* Top AppBar */}
      <header className="z-30 flex shrink-0 items-center justify-between gap-3 border-b border-lp-border bg-lp-surface px-4 py-2.5">
        <div className="flex min-w-0 items-center gap-2.5">
          <div className="flex h-8 w-8 shrink-0 items-center justify-center rounded-lg bg-lp-primary text-white">
            <Layers className="h-[17px] w-[17px]" />
          </div>
          <div className="min-w-0">
            <div className="flex items-center gap-2">
              <h1 className="truncate text-[16px] font-semibold tracking-tight text-lp-ink sm:text-[17px]">
                LandPast · Telangana
              </h1>
              <span
                className="hidden rounded-full px-2 py-0.5 text-[10.5px] font-semibold sm:inline-flex"
                style={{
                  color: backendMode === 'live-api' ? COLORS.riskLow : COLORS.noticeText,
                  background: backendMode === 'live-api' ? `${COLORS.riskLow}18` : COLORS.noticeBg,
                }}
              >
                {backendMode === 'live-api' ? 'Live API' : 'Standalone Edge'}
              </span>
            </div>
            <p className="hidden truncate text-[11px] text-lp-inkSecondary sm:block">
              4-Point Land History, Floor Limits &amp; Seismic Screening
            </p>
          </div>
        </div>

        <div className="flex shrink-0 items-center gap-2">
          {/* 2D / 3D Map Toggle */}
          <div className="inline-flex rounded-[10px] border border-lp-border bg-lp-bg p-0.5">
            <button
              onClick={() => setIs3D(false)}
              className={`inline-flex items-center gap-1.5 rounded-lg px-2.5 py-1.5 text-[12px] font-semibold transition ${
                !is3D ? 'bg-lp-surface text-lp-primary shadow-sm' : 'text-lp-inkSecondary hover:text-lp-ink'
              }`}
            >
              <MapIcon className="h-3.5 w-3.5" />
              2D
            </button>
            <button
              onClick={() => setIs3D(true)}
              className={`inline-flex items-center gap-1.5 rounded-lg px-2.5 py-1.5 text-[12px] font-semibold transition ${
                is3D ? 'bg-lp-surface text-lp-primary shadow-sm' : 'text-lp-inkSecondary hover:text-lp-ink'
              }`}
            >
              <Box className="h-3.5 w-3.5" />
              3D
            </button>
          </div>

          <button
            onClick={handleFitTelangana}
            className="inline-flex items-center gap-1.5 rounded-[10px] border border-lp-borderStrong bg-lp-surface px-3 py-1.5 text-[12.5px] font-medium text-lp-ink hover:bg-lp-bg"
          >
            <Maximize2 className="h-3.5 w-3.5" />
            <span className="hidden sm:inline">Fit Telangana</span>
          </button>
        </div>
      </header>

      {/* Main Split-Pane Workspace */}
      <div className="relative flex min-h-0 flex-1 flex-col lg:flex-row">
        {/* Map Canvas */}
        <div className="relative min-h-0 flex-1">
          {is3D ? (
            <Suspense
              fallback={
                <div className="flex h-full w-full items-center justify-center bg-lp-bg text-sm text-lp-inkSecondary">
                  Loading 3D MapLibre view...
                </div>
              }
            >
              <Map3DView
                camera={camera}
                fitSignal={fitSignal}
                jumpSignal={jumpSignal}
                overview={overview}
                points={points}
                orderedPolygon={orderedPolygon}
                showRiskZones={showRiskZones}
                showSampleParcels={showSampleParcels}
                showEarthquakes={showEarthquakes}
                onMapTap={handleMapTap}
                onSelectSampleParcel={handleSelectSampleParcel}
                onCameraChange={setCamera}
                onFallbackTo2D={handleFallbackTo2D}
              />
            </Suspense>
          ) : (
            <Map2DView
              camera={camera}
              fitSignal={fitSignal}
              jumpSignal={jumpSignal}
              overview={overview}
              points={points}
              orderedPolygon={orderedPolygon}
              showRiskZones={showRiskZones}
              showSampleParcels={showSampleParcels}
              showEarthquakes={showEarthquakes}
              onMapTap={handleMapTap}
              onSelectSampleParcel={handleSelectSampleParcel}
              onCameraChange={setCamera}
            />
          )}

          {/* Floating Layer Toggle Chips */}
          <div className="pointer-events-none absolute left-3 right-14 top-3 z-[500] flex flex-wrap gap-2">
            <LayerChip
              label="Risk Zones"
              selected={showRiskZones}
              dotColor={COLORS.riskHigh}
              onClick={() => setShowRiskZones((v) => !v)}
            />
            <LayerChip
              label="Sample Plots"
              selected={showSampleParcels}
              dotColor={COLORS.primary}
              onClick={() => setShowSampleParcels((v) => !v)}
            />
            <LayerChip
              label="Earthquakes"
              selected={showEarthquakes}
              dotColor={COLORS.riskModerate}
              onClick={() => setShowEarthquakes((v) => !v)}
            />
            {loadingOverview && (
              <span className="pointer-events-auto inline-flex items-center gap-1.5 rounded-full border border-lp-border bg-lp-surface px-2.5 py-1 text-[11.5px] text-lp-inkSecondary">
                <span className="h-2.5 w-2.5 animate-spin rounded-full border-2 border-lp-primary border-t-transparent" />
                Loading layers...
              </span>
            )}
          </div>
        </div>

        {/* Side Control Panel (desktop ≥1024px) / Bottom Card (mobile) */}
        <aside className="z-[600] w-full shrink-0 border-t border-lp-border bg-lp-surface p-4 lg:w-[356px] lg:overflow-y-auto lg:border-l lg:border-t-0 lg:p-5">
          {/* Header + progress */}
          <div className="flex items-center justify-between gap-2">
            <h2 className="text-[15px] font-semibold text-lp-ink">
              {ready ? 'Parcel Ready to Inspect' : `Select 4 Corners (${points.length}/4)`}
            </h2>
            {points.length > 0 && (
              <button
                onClick={handleClear}
                className="text-[13px] font-semibold text-lp-primary hover:underline"
              >
                Clear
              </button>
            )}
          </div>
          <div className="mt-2 h-[5px] overflow-hidden rounded bg-lp-muted">
            <div
              className="h-full rounded bg-lp-primary transition-all"
              style={{ width: `${(points.length / 4) * 100}%` }}
            />
          </div>
          <p className="mt-2 text-[12.5px] leading-snug text-lp-inkSecondary">
            {ready
              ? 'All 4 corner pins placed. Run screening for history, permitted floors, papers, holder record & earthquakes.'
              : `Tap ${points.length === 0 ? 'point 1' : `point ${points.length + 1}`} on the Telangana map to outline the land plot.`}
          </p>

          {/* District Quick-Jump (visible on desktop) */}
          <div className="mt-4 hidden lg:block">
            <label className="mb-1.5 block text-[11.5px] font-semibold text-lp-inkSecondary">
              Jump to District / Demo Plot
            </label>
            <select
              value={selectedHub}
              onChange={(e) => {
                if (e.target.value) handleJumpHub(e.target.value, false);
              }}
              className="w-full rounded-[10px] border border-lp-border bg-lp-bg px-3 py-2.5 text-[13px] text-lp-ink outline-none focus:border-lp-primary"
            >
              <option value="">Choose a Telangana city or town</option>
              {TELANGANA_HUBS.map((hub) => (
                <option key={hub.label} value={hub.label}>
                  {hub.label}
                </option>
              ))}
            </select>
            <button
              onClick={() => handleJumpHub(selectedHub || TELANGANA_HUBS[0].label, true)}
              className="mt-2 inline-flex w-full items-center justify-center gap-2 rounded-[10px] border border-lp-borderStrong bg-lp-surface px-3.5 py-2 text-[13px] font-medium text-lp-ink hover:bg-lp-bg"
            >
              <Square className="h-4 w-4" />
              Auto-select 4-point demo plot
            </button>
            <hr className="my-4 border-lp-border" />
          </div>

          {/* Live Geometry Summary */}
          {points.length >= 3 && (
            <div className="mt-3 flex items-center gap-3 rounded-[10px] border border-lp-border bg-lp-bg p-3">
              <div className="flex-1">
                <div className="text-[11px] text-lp-inkTertiary">Area</div>
                <div className="text-[14px] font-bold text-lp-ink">{areaSqYd.toFixed(0)} sq. yd</div>
                <div className="text-[11px] text-lp-inkSecondary">{areaAcres.toFixed(3)} ac</div>
              </div>
              <div className="h-8 w-px bg-lp-border" />
              <div className="flex-1">
                <div className="text-[11px] text-lp-inkTertiary">Perimeter</div>
                <div className="text-[14px] font-bold text-lp-ink">{perimeterM.toFixed(0)} m</div>
                <div className="text-[11px] text-lp-inkSecondary">{areaSqM.toFixed(0)} sq. m</div>
              </div>
            </div>
          )}

          {points.length > 0 && (
            <div className="mt-2.5 hidden space-y-1 lg:block">
              {points.map((p, i) => (
                <div key={`${p.latitude}-${p.longitude}-${i}`} className="flex items-center gap-2">
                  <span className="inline-flex h-[18px] w-[18px] items-center justify-center rounded bg-lp-primarySoft text-[10.5px] font-bold text-lp-primary">
                    {i + 1}
                  </span>
                  <span className="text-[12px] text-lp-inkSecondary">
                    {p.latitude.toFixed(5)}, {p.longitude.toFixed(5)}
                  </span>
                </div>
              ))}
            </div>
          )}

          {error && (
            <div className="mt-3 rounded-lg border border-lp-riskCrit/30 bg-lp-riskCrit/10 p-2.5 text-[12px] text-lp-riskCrit">
              {error}
            </div>
          )}

          {/* Action Buttons */}
          <div className="mt-3 flex gap-2">
            {points.length > 0 && (
              <button
                onClick={handleUndo}
                className="inline-flex items-center gap-1.5 rounded-[10px] border border-lp-borderStrong px-3.5 py-2.5 text-[13px] font-medium text-lp-ink hover:bg-lp-bg"
              >
                <Undo2 className="h-4 w-4" />
                Undo
              </button>
            )}
            <button
              onClick={handleInspect}
              disabled={!ready || loadingReport}
              className="inline-flex flex-1 items-center justify-center gap-2 rounded-[10px] bg-lp-primary px-4 py-2.5 text-[14px] font-semibold text-white transition hover:bg-lp-primaryHover disabled:cursor-not-allowed disabled:bg-lp-muted disabled:text-lp-inkTertiary"
            >
              {loadingReport ? (
                <span className="h-4 w-4 animate-spin rounded-full border-2 border-white border-t-transparent" />
              ) : (
                <Search className="h-4 w-4" />
              )}
              {loadingReport ? 'Analyzing...' : 'Inspect Land'}
            </button>
          </div>

          {/* Map Legend (desktop) */}
          <div className="mt-5 hidden lg:block">
            <hr className="mb-3 border-lp-border" />
            <div className="mb-2 text-[11.5px] font-semibold text-lp-inkSecondary">Map Legend</div>
            <div className="space-y-1.5 text-[11.5px] text-lp-inkSecondary">
              <LegendItem color={COLORS.water} label="Water body / lake buffer (demo)" />
              <LegendItem color={COLORS.riskModerate} label="Flood-prone area (demo)" />
              <LegendItem color={COLORS.riskHigh} label="Industrial zone (demo)" />
              <LegendItem color={COLORS.riskCritical} label="Dump / landfill site (demo)" />
              <LegendItem color={COLORS.primary} label="Surveyed sample plot (tap icon)" />
            </div>
            <p className="mt-3 text-[11px] leading-relaxed text-lp-inkTertiary">
              Note: Sample ownership papers, floor estimates &amp; regional layers are illustrative.
              Always verify via Bhu Bharati, IGRS Telangana, TS-bPASS &amp; NCS/USGS.
            </p>
          </div>
        </aside>
      </div>

      {toast && <Toast message={toast} />}
    </div>
  );
}

function LayerChip({
  label,
  selected,
  dotColor,
  onClick,
}: {
  label: string;
  selected: boolean;
  dotColor: string;
  onClick: () => void;
}) {
  return (
    <button
      onClick={onClick}
      className={`pointer-events-auto inline-flex items-center gap-1.5 rounded-full border px-2.5 py-1 text-[11.5px] font-medium transition ${
        selected
          ? 'border-lp-borderStrong bg-lp-surface text-lp-ink shadow-sm'
          : 'border-lp-border bg-lp-muted text-lp-inkSecondary'
      }`}
    >
      <span
        className="h-2 w-2 rounded-full"
        style={{ background: selected ? dotColor : COLORS.textTertiary }}
      />
      {label}
    </button>
  );
}

function LegendItem({ color, label }: { color: string; label: string }) {
  return (
    <div className="flex items-center gap-2">
      <span className="h-2.5 w-2.5 shrink-0 rounded-full" style={{ background: color }} />
      <span>{label}</span>
    </div>
  );
}

function Toast({ message }: { message: string }) {
  return (
    <div className="fixed bottom-5 left-1/2 z-[3000] -translate-x-1/2 rounded-[10px] bg-lp-ink px-4 py-2.5 text-[13px] font-medium text-white shadow-lg">
      {message}
    </div>
  );
}
