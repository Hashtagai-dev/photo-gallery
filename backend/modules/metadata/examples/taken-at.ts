// Reference: "when was this photo taken?" Cameras store a local time without a time zone
// (EXIF DateTimeOriginal) and only sometimes an offset (OffsetTimeOriginal) or GPS time. The timeline
// sorts by the real instant (UTC) but shows the local wall-clock time where the photo was taken.
export interface MediaMetadata {
  dateTimeOriginal?: string;        // "2026:08:14 19:32:05" (EXIF format, local, no zone)
  offsetTimeOriginal?: string;      // "+02:00"
  gpsDateStamp?: string;            // "2026:08:14" (UTC)
  gpsTimeStamp?: string;            // "17:32:05" (UTC)
  fileModifiedAt?: string;          // ISO from the uploading device (last resort)
  videoCreationTime?: string;       // ISO UTC from the video container (QuickTime / MP4)
}

export interface TakenAt {
  utc: string;                      // the instant, for sorting
  localDateTime: string;            // "2026-08-14T19:32:05" what the person saw on their clock
  offsetMinutes: number | null;     // null = unknown; the UI then shows the local time without a zone
  source: 'exif+offset' | 'exif+gps' | 'exif' | 'video' | 'file';
}

const EXIF_DATE = /^(\d{4}):(\d{2}):(\d{2}) (\d{2}):(\d{2}):(\d{2})/;

function exifToIso(value: string | undefined): string | null {
  const match = value ? EXIF_DATE.exec(value) : null;
  if (!match) return null;
  const [, year, month, day, hour, minute, second] = match;
  if (year === '0000') return null;                           // "0000:00:00 00:00:00" = unset on many cameras
  return `${year}-${month}-${day}T${hour}:${minute}:${second}`;
}

function parseOffset(offset: string | undefined): number | null {
  const match = offset ? /^([+-])(\d{2}):(\d{2})$/.exec(offset) : null;
  if (!match) return null;
  return (match[1] === '-' ? -1 : 1) * (Number(match[2]) * 60 + Number(match[3]));
}

const shiftMinutes = (isoLocal: string, minutes: number) =>
  new Date(Date.parse(`${isoLocal}Z`) - minutes * 60_000).toISOString().slice(0, 19) + 'Z';

export function resolveTakenAt(meta: MediaMetadata, uploaderOffsetMinutes: number): TakenAt {
  const local = exifToIso(meta.dateTimeOriginal);

  if (local) {
    const offset = parseOffset(meta.offsetTimeOriginal);
    if (offset !== null) return { utc: shiftMinutes(local, offset), localDateTime: local, offsetMinutes: offset, source: 'exif+offset' };

    const gpsDate = meta.gpsDateStamp?.replaceAll(':', '-');
    if (gpsDate && meta.gpsTimeStamp) {
      // GPS gives the UTC instant; the difference to the local time is the offset (rounded to 15 min).
      const utc = Date.parse(`${gpsDate}T${meta.gpsTimeStamp}Z`);
      const inferred = Math.round((Date.parse(`${local}Z`) - utc) / 60_000 / 15) * 15;
      if (Math.abs(inferred) <= 14 * 60) return { utc: shiftMinutes(local, inferred), localDateTime: local, offsetMinutes: inferred, source: 'exif+gps' };
    }
    // Unknown zone: assume the uploader's, but remember we don't know.
    return { utc: shiftMinutes(local, uploaderOffsetMinutes), localDateTime: local, offsetMinutes: null, source: 'exif' };
  }

  const fallback = meta.videoCreationTime ?? meta.fileModifiedAt ?? new Date(0).toISOString();
  const utc = new Date(fallback).toISOString().slice(0, 19) + 'Z';
  return {
    utc,
    localDateTime: shiftMinutes(utc.slice(0, 19), -uploaderOffsetMinutes).slice(0, 19),
    offsetMinutes: uploaderOffsetMinutes,
    source: meta.videoCreationTime ? 'video' : 'file',
  };
}
