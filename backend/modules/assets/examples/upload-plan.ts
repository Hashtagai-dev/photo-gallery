// Reference: backing up a phone's camera roll. The app hashes each file (SHA-1, like Immich) and asks the
// server which hashes it already has, so a re-install or a second device never uploads a photo twice.
// Large videos upload in chunks that can resume after the connection drops.
export interface LocalAsset { deviceAssetId: string; checksum: string; sizeBytes: number; modifiedAt: string }

export type UploadDecision =
  | { kind: 'skip'; deviceAssetId: string; reason: 'already_on_server' | 'duplicate_in_batch' }
  | { kind: 'upload'; deviceAssetId: string; chunks: number };

export const CHUNK_SIZE = 8 * 1024 * 1024;  // 8 MB

export function planUpload(assets: LocalAsset[], serverChecksums: ReadonlySet<string>): UploadDecision[] {
  const seenInBatch = new Set<string>();
  return assets.map((asset) => {
    if (serverChecksums.has(asset.checksum)) return { kind: 'skip', deviceAssetId: asset.deviceAssetId, reason: 'already_on_server' };
    if (seenInBatch.has(asset.checksum)) return { kind: 'skip', deviceAssetId: asset.deviceAssetId, reason: 'duplicate_in_batch' };
    seenInBatch.add(asset.checksum);
    return { kind: 'upload', deviceAssetId: asset.deviceAssetId, chunks: Math.max(1, Math.ceil(asset.sizeBytes / CHUNK_SIZE)) };
  });
}

/** After a reconnect: which chunks are still missing (the server reports the ones it received). */
export function missingChunks(totalChunks: number, received: ReadonlySet<number>): number[] {
  return Array.from({ length: totalChunks }, (_, index) => index).filter((index) => !received.has(index));
}
