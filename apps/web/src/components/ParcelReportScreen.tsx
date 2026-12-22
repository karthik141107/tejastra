import type { ParcelReport } from '@landpast/core';
import {
  AlertTriangle,
  ArrowLeft,
  CheckCircle2,
  ExternalLink,
  Flag,
  History,
  Info,
  Layers,
  Shield,
  Square,
  Waves,
} from 'lucide-react';
import { useState } from 'react';

import { COLORS, magnitudeColor, scoreColor } from '../colors';
import { CommunityReportDialog } from './CommunityReportDialog';
import { MiniParcelMap } from './MiniParcelMap';

interface ParcelReportScreenProps {
  report: ParcelReport;
  onBack: () => void;
  onToast: (message: string) => void;
}

function formatDate(iso: string): string {
  const d = new Date(iso);
  const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
  return `${d.getUTCDate()} ${months[d.getUTCMonth()]} ${d.getUTCFullYear()}`;
}

function floorLabel(floors: number): string {
  if (floors <= 0) return 'Restricted';
  if (floors === 1) return 'G only';
  return `G+${floors - 1}`;
}

export function ParcelReportScreen({ report, onBack, onToast }: ParcelReportScreenProps) {
  const [checkedItems, setCheckedItems] = useState<Set<number>>(new Set());
  const [showReportDialog, setShowReportDialog] = useState(false);

  const risk = report.riskReport;
  const overallColor = scoreColor(risk.overallScore);

  const earthUrl = `https://earth.google.com/web/@${report.centroidLatitude},${report.centroidLongitude},350a,700d,35y,0h,0t,0r`;
  const usgsUrl =
    `https://earthquake.usgs.gov/earthquakes/map/?extent=` +
    `${(report.centroidLatitude - 1.5).toFixed(2)},${(report.centroidLongitude - 1.5).toFixed(2)}` +
    `&extent=${(report.centroidLatitude + 1.5).toFixed(2)},${(report.centroidLongitude + 1.5).toFixed(2)}`;

  function toggleItem(idx: number) {
    setCheckedItems((prev) => {
      const next = new Set(prev);
      if (next.has(idx)) next.delete(idx);
      else next.add(idx);
      return next;
    });
  }

  return (
    <div className="min-h-screen bg-lp-bg">
      {/* Header */}
      <header className="sticky top-0 z-30 border-b border-lp-border bg-lp-surface">
        <div className="mx-auto flex max-w-[1080px] items-center justify-between gap-3 px-4 py-3 sm:px-5">
          <div className="flex min-w-0 items-center gap-3">
            <button
              onClick={onBack}
              className="inline-flex h-9 w-9 shrink-0 items-center justify-center rounded-lg border border-lp-border text-lp-ink hover:bg-lp-bg"
              aria-label="Back to map"
            >
              <ArrowLeft className="h-4 w-4" />
            </button>
            <div className="min-w-0">
              <h1 className="truncate text-[17px] font-semibold tracking-tight text-lp-ink">
                {report.districtEstimate}
              </h1>
              <p className="truncate text-[11.5px] text-lp-inkSecondary">
                {report.surveyReference} · {report.centroidLatitude.toFixed(5)},{' '}
                {report.centroidLongitude.toFixed(5)}
              </p>
            </div>
          </div>
          <button
            onClick={() => setShowReportDialog(true)}
            className="inline-flex shrink-0 items-center gap-1.5 rounded-[10px] border border-lp-borderStrong bg-lp-surface px-3.5 py-2 text-[13px] font-medium text-lp-ink hover:bg-lp-bg"
          >
            <Flag className="h-4 w-4" />
            <span className="hidden sm:inline">Report Issue</span>
          </button>
        </div>
      </header>

      <main className="mx-auto max-w-[1080px] space-y-4 px-4 py-5 pb-12 sm:px-5">
        {/* Notice Banner */}
        <div className="flex items-start gap-2.5 rounded-xl border border-lp-noticeBorder bg-lp-noticeBg px-3.5 py-3 text-[12.5px] leading-relaxed text-lp-noticeText">
          <Info className="mt-0.5 h-4 w-4 shrink-0" />
          <p>
            {report.exactRecordMatch
              ? `Showing linked demo record for ${report.surveyReference}. Verify official ownership, link deeds, and floor permissions via Bhu Bharati / IGRS Telangana and TS-bPASS.`
              : `No exact survey record is loaded for these 4 corners. Showing screening estimates based on nearest regional data. ${report.mandalVillageLabel}.`}
            {report.dataSourceMode === 'edge-local' && (
              <span className="ml-1.5 font-medium">
                (Standalone mode — connect backend API for shared PostgreSQL storage.)
              </span>
            )}
          </p>
        </div>

        {/* 4 Top KPI Cards */}
        <div className="grid grid-cols-2 gap-3 lg:grid-cols-4">
          <KpiCard
            icon={<Shield className="h-4 w-4 text-lp-inkSecondary" />}
            label="Risk Screening Score"
            value={`${risk.overallScore}/100`}
            subtitle={risk.overallScore === 0 ? 'No mapped flag (verify imagery)' : risk.verdict}
            accent={risk.overallScore === 0 ? COLORS.textSecondary : overallColor}
          />
          <KpiCard
            icon={<Layers className="h-4 w-4 text-lp-inkSecondary" />}
            label="Permitted Floors (Est.)"
            value={floorLabel(report.permittedFloors)}
            subtitle={
              report.permittedFloors > 0
                ? `Up to ${report.maxHeightM.toFixed(0)} m · ${report.authority}`
                : 'FTL / buffer / landfill review'
            }
            accent={report.permittedFloors > 0 ? COLORS.primary : COLORS.riskCritical}
          />
          <KpiCard
            icon={<Waves className="h-4 w-4 text-lp-inkSecondary" />}
            label={`Earthquakes (${Math.round(report.earthquakeSearchRadiusKm)} km)`}
            value={String(report.earthquakeCount)}
            subtitle={
              report.earthquakeCount > 0
                ? `Max M${report.maxEarthquakeMagnitude.toFixed(1)} · ${report.seismicZone.split('(')[0].trim()}`
                : report.seismicZone.split('(')[0].trim()
            }
            accent={report.seismicZone.includes('III') ? COLORS.riskModerate : COLORS.textPrimary}
          />
          <KpiCard
            icon={<Square className="h-4 w-4 text-lp-inkSecondary" />}
            label="Selected Parcel Area"
            value={`${report.areaSqYards.toFixed(0)} sq. yd`}
            subtitle={`${report.areaSqM.toFixed(0)} sq. m · ${report.areaAcres.toFixed(3)} ac`}
            accent={COLORS.textPrimary}
          />
        </div>

        {/* Plot Preview + Current Land Holder */}
        <div className="grid grid-cols-1 gap-4 lg:grid-cols-2">
          <SectionCard
            title="Selected 4-Point Parcel"
            trailing={
              <StatusPill
                label={report.withinTelangana ? 'Inside Telangana' : 'Outside Telangana'}
                color={report.withinTelangana ? COLORS.riskLow : COLORS.riskModerate}
              />
            }
          >
            <MiniParcelMap points={report.points} />
            <div className="mt-3 grid grid-cols-2 gap-3">
              <div>
                <div className="text-[11.5px] text-lp-inkTertiary">Perimeter</div>
                <div className="text-[12.5px] font-semibold text-lp-ink">
                  {report.perimeterM.toFixed(1)} m
                </div>
              </div>
              <div>
                <div className="text-[11.5px] text-lp-inkTertiary">Location</div>
                <div className="text-[12.5px] font-semibold text-lp-ink">
                  {report.mandalVillageLabel}
                </div>
              </div>
            </div>
            <a
              href={earthUrl}
              target="_blank"
              rel="noreferrer"
              className="mt-3 inline-flex items-center gap-2 rounded-[10px] border border-lp-borderStrong px-3.5 py-2 text-[13px] font-medium text-lp-ink hover:bg-lp-bg"
            >
              <History className="h-4 w-4" />
              Open Historical Satellite Imagery (Google Earth)
            </a>
          </SectionCard>

          <SectionCard
            title="Current Land Holder Details"
            trailing={<StatusPill label="Demo Record" color={COLORS.noticeText} />}
          >
            <KeyValueTable
              rows={[
                ['Holder Name', report.currentHolderName],
                ['Ownership Type', report.ownershipType],
                ['Khata / Passbook Ref', report.khataNo],
                ['Survey Reference', report.surveyReference],
                ['Land Classification', report.landClassification],
                ['Mutation Status', report.mutationStatus],
                ['Selected Extent', report.extentLabel],
                ['Authority', report.authority],
              ]}
            />
          </SectionCard>
        </div>

        {/* Construction & Floor Permissions */}
        <SectionCard
          title="Construction & Floor Permissions"
          trailing={<StatusPill label={report.zone.split('—')[0].trim()} color={COLORS.primary} />}
        >
          <KeyValueTable
            rows={[
              [
                'Permitted Floors',
                report.permittedFloors > 0
                  ? `${floorLabel(report.permittedFloors)} (up to ${report.maxHeightM.toFixed(0)} m approx.)`
                  : '0 — Restricted pending FTL / buffer / NOC review',
              ],
              ['Zoning / Land Use', report.zone],
              ['Abutting Road Width', `${report.roadWidthM.toFixed(0)} m (reference estimate)`],
              ['Setback Guidance', report.setbackNote],
              ['FSI / FAR Note', report.fsiNote],
              ['Soil Type (Ref)', report.soilType],
              ['Groundwater / Table', report.groundwaterNote],
              ['BIS Seismic Zone', report.seismicZone],
            ]}
          />
          <div className="mt-3 rounded-[10px] bg-lp-primarySoft p-3 text-[12.5px] leading-relaxed text-lp-primary">
            {report.floorGuidance}
          </div>
        </SectionCard>

        {/* Previous Land Papers */}
        <SectionCard
          title="Previous Land Papers & Title Chain"
          trailing={<StatusPill label={`${report.papers.length} records`} color={COLORS.textSecondary} />}
        >
          {report.papers.length === 0 ? (
            <p className="py-1 text-[13px] leading-relaxed text-lp-inkSecondary">
              No sample deed documents are attached to this exact coordinate. Request the last 30
              years Encumbrance Certificate (EC), link documents, original pahani, and mutation
              order from IGRS Telangana / Bhu Bharati.
            </p>
          ) : (
            <div className="divide-y divide-lp-border">
              {report.papers.map((paper) => (
                <div key={paper.id} className="flex items-start gap-3.5 py-3 first:pt-0 last:pb-0">
                  <div className="w-14 shrink-0 rounded-lg bg-lp-muted py-1.5 text-center text-[13px] font-bold text-lp-ink">
                    {paper.year}
                  </div>
                  <div className="min-w-0 flex-1 space-y-0.5">
                    <div className="flex flex-wrap items-center gap-2">
                      <span className="text-[13.5px] font-semibold text-lp-ink">
                        {paper.documentType}
                      </span>
                      <StatusPill label={paper.status} color={COLORS.noticeText} />
                    </div>
                    <div className="text-[12px] font-medium text-lp-primary">{paper.documentNo}</div>
                    <div className="text-[12.5px] text-lp-ink">
                      {paper.fromParty} &rarr; {paper.toParty}
                    </div>
                    <div className="text-[12px] leading-snug text-lp-inkSecondary">
                      {paper.summary} ({paper.source})
                    </div>
                  </div>
                </div>
              ))}
            </div>
          )}
        </SectionCard>

        {/* History Timeline + Risk Breakdown */}
        <div className="grid grid-cols-1 gap-4 lg:grid-cols-2">
          <SectionCard title="Land History Timeline">
            <div>
              {report.historyEvents.map((ev, i) => {
                const isFlag = ev.landUse.toLowerCase().includes('flag');
                const isLast = i === report.historyEvents.length - 1;
                return (
                  <div key={`${ev.year}-${ev.landUse}-${i}`} className="flex gap-3">
                    <div className="w-11 shrink-0 pt-0.5 text-[12px] font-semibold text-lp-inkSecondary">
                      {ev.year}
                    </div>
                    <div className="flex flex-col items-center">
                      <span
                        className="mt-1.5 h-2.5 w-2.5 shrink-0 rounded-full"
                        style={{ background: isFlag ? COLORS.riskHigh : COLORS.primary }}
                      />
                      {!isLast && <span className="my-1 w-[1.5px] flex-1 bg-lp-border" />}
                    </div>
                    <div className={isLast ? 'pb-0' : 'pb-3.5'}>
                      <div className="text-[13px] font-semibold text-lp-ink">{ev.landUse}</div>
                      <div className="mt-0.5 text-[12.5px] leading-snug text-lp-inkSecondary">
                        {ev.note}
                      </div>
                      <div className="mt-0.5 text-[11px] text-lp-inkTertiary">{ev.source}</div>
                    </div>
                  </div>
                );
              })}
            </div>
          </SectionCard>

          <SectionCard
            title="Risk Score & Evidence"
            trailing={
              <StatusPill
                label={risk.overallScore === 0 ? 'No mapped flag' : risk.verdict}
                color={risk.overallScore === 0 ? COLORS.textSecondary : overallColor}
              />
            }
          >
            <div className="space-y-2.5">
              <SubScoreBar label="Lake bed / water body" score={risk.waterScore} />
              <SubScoreBar label="Flood risk" score={risk.floodScore} />
              <SubScoreBar label="Industrial history" score={risk.industrialScore} />
              <SubScoreBar label="Landfill / dump" score={risk.landfillScore} />
            </div>

            <div className="mt-4 space-y-2">
              {risk.flags.length === 0 ? (
                <div className="flex items-start gap-2.5 rounded-[10px] border border-lp-border bg-lp-bg p-3">
                  <CheckCircle2 className="mt-0.5 h-5 w-5 shrink-0 text-lp-riskLow" />
                  <p className="text-[12.5px] leading-relaxed text-lp-inkSecondary">
                    No mapped water, flood, industrial, or landfill flags at this centroid. Still
                    verify on site and with official records.
                  </p>
                </div>
              ) : (
                risk.flags.map((f, idx) => (
                  <div
                    key={`${f.title}-${idx}`}
                    className="flex items-start gap-2.5 rounded-[10px] border border-lp-border bg-lp-bg p-3"
                  >
                    <AlertTriangle
                      className="mt-0.5 h-5 w-5 shrink-0"
                      style={{ color: scoreColor(f.severity) }}
                    />
                    <div>
                      <div className="text-[13px] font-semibold text-lp-ink">{f.title}</div>
                      <div className="mt-0.5 text-[12px] leading-snug text-lp-inkSecondary">
                        {f.detail} · Source: {f.source} ({Math.round(f.confidence * 100)}%
                        confidence)
                      </div>
                    </div>
                  </div>
                ))
              )}
            </div>
          </SectionCard>
        </div>

        {/* Earthquakes */}
        <SectionCard
          title={`Earthquakes Recorded (${Math.round(report.earthquakeSearchRadiusKm)} km radius)`}
          trailing={
            <a
              href={usgsUrl}
              target="_blank"
              rel="noreferrer"
              className="inline-flex items-center gap-1.5 rounded-[10px] border border-lp-borderStrong px-3 py-1.5 text-[12.5px] font-medium text-lp-ink hover:bg-lp-bg"
            >
              <ExternalLink className="h-3.5 w-3.5" />
              Verify on USGS
            </a>
          }
        >
          <p className="text-[13px] leading-relaxed text-lp-inkSecondary">
            Seismic classification: {report.seismicZone}. {report.earthquakeCount} event(s) in the
            loaded screening catalog within {Math.round(report.earthquakeSearchRadiusKm)} km
            {report.earthquakeCount > 0
              ? ` (max M${report.maxEarthquakeMagnitude.toFixed(1)}).`
              : '.'}
          </p>
          <div className="mt-3 divide-y divide-lp-border">
            {report.earthquakes.length === 0 ? (
              <p className="text-[13px] text-lp-inkSecondary">
                No cataloged earthquakes within this radius in the loaded sample dataset.
              </p>
            ) : (
              report.earthquakes.map((q) => {
                const mc = magnitudeColor(q.magnitude);
                return (
                  <div key={q.id} className="flex items-center gap-3 py-2.5 first:pt-0 last:pb-0">
                    <div
                      className="w-14 shrink-0 rounded-lg py-1.5 text-center text-[13px] font-bold"
                      style={{ color: mc, background: `${mc}1A` }}
                    >
                      M{q.magnitude.toFixed(1)}
                    </div>
                    <div className="min-w-0">
                      <div className="text-[13px] font-semibold text-lp-ink">{q.locationName}</div>
                      <div className="text-[11.5px] text-lp-inkSecondary">
                        {formatDate(q.eventDate)} · Depth {q.depthKm.toFixed(0)} km · {q.source}
                      </div>
                    </div>
                  </div>
                );
              })
            )}
          </div>
        </SectionCard>

        {/* Due-diligence Checklist */}
        <SectionCard
          title="Due-Diligence Checklist Before Purchase or Construction"
          trailing={
            <StatusPill
              label={`${checkedItems.size}/${risk.checklist.length} done`}
              color={COLORS.primary}
            />
          }
        >
          <div className="space-y-1.5">
            {risk.checklist.map((item, idx) => {
              const checked = checkedItems.has(idx);
              return (
                <label
                  key={idx}
                  className="flex cursor-pointer items-start gap-2.5 rounded-lg px-1 py-1.5 hover:bg-lp-bg"
                >
                  <input
                    type="checkbox"
                    checked={checked}
                    onChange={() => toggleItem(idx)}
                    className="mt-0.5 h-4 w-4 rounded border-lp-borderStrong accent-[#264D47]"
                  />
                  <span
                    className={`text-[13px] leading-snug ${
                      checked ? 'text-lp-inkTertiary line-through' : 'text-lp-ink'
                    }`}
                  >
                    {item}
                  </span>
                </label>
              );
            })}
          </div>
        </SectionCard>

        {/* Footer Disclaimer */}
        <p className="text-[12px] leading-relaxed text-lp-inkTertiary">{report.dataDisclaimer}</p>
      </main>

      {showReportDialog && (
        <CommunityReportDialog
          latitude={report.centroidLatitude}
          longitude={report.centroidLongitude}
          onClose={() => setShowReportDialog(false)}
          onSaved={(mode) =>
            onToast(
              mode === 'live-api'
                ? 'Report saved to PostgreSQL database. Thank you.'
                : 'Report saved locally (demo mode). Thank you.',
            )
          }
        />
      )}
    </div>
  );
}

function SectionCard({
  title,
  trailing,
  children,
}: {
  title: string;
  trailing?: React.ReactNode;
  children: React.ReactNode;
}) {
  return (
    <section className="rounded-[14px] border border-lp-border bg-lp-surface p-[18px]">
      <div className="mb-3.5 flex items-center justify-between gap-2">
        <h2 className="text-[15px] font-semibold tracking-tight text-lp-ink">{title}</h2>
        {trailing}
      </div>
      {children}
    </section>
  );
}

function KpiCard({
  icon,
  label,
  value,
  subtitle,
  accent,
}: {
  icon: React.ReactNode;
  label: string;
  value: string;
  subtitle: string;
  accent: string;
}) {
  return (
    <div className="rounded-[14px] border border-lp-border bg-lp-surface p-4">
      <div className="flex items-center gap-1.5 text-[11.5px] font-medium text-lp-inkSecondary">
        {icon}
        <span className="truncate">{label}</span>
      </div>
      <div className="mt-2 text-[22px] font-bold tracking-tight" style={{ color: accent }}>
        {value}
      </div>
      <div className="mt-1 line-clamp-2 text-[12px] text-lp-inkSecondary">{subtitle}</div>
    </div>
  );
}

function StatusPill({ label, color }: { label: string; color: string }) {
  return (
    <span
      className="inline-flex shrink-0 items-center rounded-full px-2.5 py-1 text-[11.5px] font-semibold"
      style={{
        color,
        background: `${color}1A`,
        border: `1px solid ${color}40`,
      }}
    >
      {label}
    </span>
  );
}

function KeyValueTable({ rows }: { rows: Array<[string, string]> }) {
  return (
    <div className="divide-y divide-lp-border">
      {rows.map(([k, v]) => (
        <div key={k} className="flex flex-col gap-0.5 py-2 first:pt-0 last:pb-0 sm:flex-row sm:gap-3">
          <div className="w-full shrink-0 text-[12.5px] text-lp-inkSecondary sm:w-[148px]">{k}</div>
          <div className="text-[13px] font-medium leading-snug text-lp-ink">{v}</div>
        </div>
      ))}
    </div>
  );
}

function SubScoreBar({ label, score }: { label: string; score: number }) {
  const color = scoreColor(score);
  return (
    <div className="flex items-center gap-3">
      <div className="w-[152px] shrink-0 text-[12.5px] text-lp-inkSecondary">{label}</div>
      <div className="h-[7px] flex-1 overflow-hidden rounded bg-lp-muted">
        <div
          className="h-full rounded transition-all"
          style={{ width: `${Math.min(100, Math.max(0, score))}%`, background: color }}
        />
      </div>
      <div className="w-8 text-right text-[12.5px] font-semibold text-lp-ink">{score}</div>
    </div>
  );
}
