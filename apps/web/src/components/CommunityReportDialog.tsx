import type { FeatureType } from '@landpast/core';
import { X } from 'lucide-react';
import { useState } from 'react';

import { submitCommunityReport } from '../api';

interface CommunityReportDialogProps {
  latitude: number;
  longitude: number;
  onClose: () => void;
  onSaved: (mode: 'live-api' | 'edge-local') => void;
}

export function CommunityReportDialog({
  latitude,
  longitude,
  onClose,
  onSaved,
}: CommunityReportDialogProps) {
  const [type, setType] = useState<FeatureType>('flood');
  const [note, setNote] = useState('');
  const [sending, setSending] = useState(false);
  const [error, setError] = useState<string | null>(null);

  async function handleSubmit(e: React.FormEvent) {
    e.preventDefault();
    setSending(true);
    setError(null);
    try {
      const result = await submitCommunityReport({ type, note, latitude, longitude });
      onSaved(result.savedMode);
      onClose();
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Could not send report.');
    } finally {
      setSending(false);
    }
  }

  return (
    <div
      className="fixed inset-0 z-[2000] flex items-center justify-center bg-black/40 p-4"
      role="dialog"
      aria-modal="true"
      aria-labelledby="report-dialog-title"
    >
      <form
        onSubmit={handleSubmit}
        className="w-full max-w-md rounded-2xl border border-lp-border bg-lp-surface p-6 shadow-xl"
      >
        <div className="mb-4 flex items-center justify-between">
          <h2 id="report-dialog-title" className="text-[17px] font-semibold text-lp-ink">
            Report a local issue
          </h2>
          <button
            type="button"
            onClick={onClose}
            className="rounded-lg p-1 text-lp-inkSecondary hover:bg-lp-muted"
            aria-label="Close dialog"
          >
            <X className="h-4 w-4" />
          </button>
        </div>

        <label className="mb-1 block text-xs font-medium text-lp-inkSecondary">
          Issue category
        </label>
        <select
          value={type}
          onChange={(e) => setType(e.target.value as FeatureType)}
          className="mb-3 w-full rounded-[10px] border border-lp-border bg-lp-bg px-3 py-2.5 text-sm text-lp-ink outline-none focus:border-lp-primary"
        >
          <option value="flood">Area floods / waterlogging</option>
          <option value="waterBody">Former lake, tank or pond</option>
          <option value="industrial">Past industrial use</option>
          <option value="landfill">Former dump or landfill</option>
        </select>

        <label className="mb-1 block text-xs font-medium text-lp-inkSecondary">
          What did you observe or verify?
        </label>
        <textarea
          value={note}
          onChange={(e) => setNote(e.target.value)}
          maxLength={500}
          rows={3}
          placeholder="e.g., Waterlogging up to 2 ft during August monsoon..."
          className="w-full rounded-[10px] border border-lp-border bg-lp-bg px-3 py-2.5 text-sm text-lp-ink outline-none focus:border-lp-primary"
        />
        <div className="mt-1 text-right text-[11px] text-lp-inkTertiary">{note.length}/500</div>

        {error && (
          <p className="mt-2 rounded-lg border border-lp-riskCrit/30 bg-lp-riskCrit/10 px-3 py-2 text-xs text-lp-riskCrit">
            {error}
          </p>
        )}

        <div className="mt-4 flex justify-end gap-2">
          <button
            type="button"
            onClick={onClose}
            className="rounded-[10px] border border-lp-borderStrong px-4 py-2 text-sm font-medium text-lp-ink hover:bg-lp-bg"
          >
            Cancel
          </button>
          <button
            type="submit"
            disabled={sending}
            className="rounded-[10px] bg-lp-primary px-4 py-2 text-sm font-semibold text-white hover:bg-lp-primaryHover disabled:opacity-60"
          >
            {sending ? 'Saving...' : 'Submit Report'}
          </button>
        </div>
      </form>
    </div>
  );
}
