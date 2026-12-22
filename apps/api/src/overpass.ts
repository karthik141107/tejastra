import {
  buildOverpassWaterQuery,
  parseOverpassWaterFlags,
  type Flag,
  type LatLngPoint,
} from '@landpast/core';

interface CacheEntry {
  flags: Flag[];
  expiresAt: number;
}

const MAX_CACHE_ENTRIES = 2_000;
const CACHE_TTL_MS = 15 * 60 * 1_000; // 15 minutes
const CIRCUIT_OPEN_MS = 60_000; // Pause upstream calls for 60s after repeated failures

/**
 * High-concurrency Overpass water polygon lookup with:
 * - Spatial grid key caching (prevents hammering Overpass when many users click the same lake)
 * - In-flight request coalescing (deduplicates simultaneous calls to the same grid cell)
 * - Circuit breaker + 4.5s hard timeout + clean offline fallback
 */
export class OverpassWaterService {
  private cache = new Map<string, CacheEntry>();
  private inFlight = new Map<string, Promise<Flag[]>>();
  private consecutiveFailures = 0;
  private circuitOpenUntil = 0;

  async lookup(params: {
    ordered: ReadonlyArray<LatLngPoint>;
    centroidLat: number;
    centroidLng: number;
    existingFlags: ReadonlyArray<Flag>;
  }): Promise<{ flags: Flag[]; checked: boolean }> {
    const { ordered, centroidLat, centroidLng, existingFlags } = params;
    if (process.env.DISABLE_OVERPASS === 'true' || process.env.NODE_ENV === 'test') {
      return { flags: [], checked: false };
    }

    // Already confirmed inside a mapped water body via DB check -> skip upstream call.
    if (existingFlags.some((f) => f.category === 'waterBody' && f.severity >= 95)) {
      return { flags: [], checked: false };
    }

    if (Date.now() < this.circuitOpenUntil) {
      return { flags: [], checked: false };
    }

    // ~220m spatial grid cell key for high cache hit ratio under load.
    const key = `${centroidLat.toFixed(3)}:${centroidLng.toFixed(3)}`;
    const cached = this.cache.get(key);
    if (cached && cached.expiresAt > Date.now()) {
      return { flags: cached.flags, checked: true };
    }

    const pending = this.inFlight.get(key);
    if (pending) {
      return { flags: await pending, checked: true };
    }

    const promise = this.fetchWaterFlags(ordered, centroidLat, centroidLng)
      .then((flags) => {
        this.consecutiveFailures = 0;
        this.setCache(key, flags);
        return flags;
      })
      .catch(() => {
        this.consecutiveFailures += 1;
        if (this.consecutiveFailures >= 3) {
          this.circuitOpenUntil = Date.now() + CIRCUIT_OPEN_MS;
        }
        return [];
      })
      .finally(() => {
        this.inFlight.delete(key);
      });

    this.inFlight.set(key, promise);
    const flags = await promise;
    return { flags, checked: true };
  }

  private setCache(key: string, flags: Flag[]): void {
    if (this.cache.size >= MAX_CACHE_ENTRIES) {
      const oldestKey = this.cache.keys().next().value;
      if (oldestKey !== undefined) {
        this.cache.delete(oldestKey);
      }
    }
    this.cache.set(key, { flags, expiresAt: Date.now() + CACHE_TTL_MS });
  }

  private async fetchWaterFlags(
    ordered: ReadonlyArray<LatLngPoint>,
    centroidLat: number,
    centroidLng: number,
  ): Promise<Flag[]> {
    const query = buildOverpassWaterQuery(ordered);
    const controller = new AbortController();
    const timer = setTimeout(() => controller.abort(), 4_500);
    try {
      const response = await fetch('https://overpass-api.de/api/interpreter', {
        method: 'POST',
        headers: { 'Content-Type': 'application/x-www-form-urlencoded; charset=utf-8' },
        body: `data=${encodeURIComponent(query)}`,
        signal: controller.signal,
      });
      if (!response.ok) return [];
      const payload = await response.json();
      return parseOverpassWaterFlags(payload, ordered, centroidLat, centroidLng);
    } finally {
      clearTimeout(timer);
    }
  }
}
