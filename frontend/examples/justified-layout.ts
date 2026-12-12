// Reference: the "justified" photo grid (Google Photos / Immich / Flickr). Photos keep their aspect ratio;
// each row is scaled so it exactly fills the width, and rows stay close to a target height.
export interface Tile { aspectRatio: number }                 // width / height
export interface Placed { index: number; left: number; top: number; width: number; height: number }

export interface LayoutOptions { containerWidth: number; targetRowHeight: number; gap: number; maxRowHeight?: number }

export function justifiedLayout(tiles: Tile[], options: LayoutOptions): { boxes: Placed[]; height: number } {
  const { containerWidth, targetRowHeight, gap } = options;
  const maxRowHeight = options.maxRowHeight ?? targetRowHeight * 1.5;
  const boxes: Placed[] = [];
  let top = 0;
  let row: number[] = [];

  const placeRow = (indexes: number[], height: number) => {
    let left = 0;
    for (const index of indexes) {
      const width = height * tiles[index].aspectRatio;
      boxes.push({ index, left, top, width, height });
      left += width + gap;
    }
    top += height + gap;
  };

  for (let index = 0; index < tiles.length; index++) {
    row.push(index);
    const ratioSum = row.reduce((sum, i) => sum + tiles[i].aspectRatio, 0);
    const availableWidth = containerWidth - gap * (row.length - 1);
    const heightIfFull = availableWidth / ratioSum;              // the height that makes this row fill the width
    if (heightIfFull <= targetRowHeight) {
      placeRow(row, Math.min(heightIfFull, maxRowHeight));
      row = [];
    }
  }
  if (row.length) placeRow(row, targetRowHeight);               // last row: don't stretch it
  return { boxes, height: Math.max(0, top - gap) };
}

/**
 * Before photos load, the timeline needs the HEIGHT of each month to size the scrollbar. Estimate it
 * from the count (the server sends counts per month) so jumping to "2019" is instant; correct it once
 * the real layout is computed.
 */
export function estimateSectionHeight(count: number, containerWidth: number, targetRowHeight: number, gap: number, averageAspect = 1.5): number {
  const perRow = Math.max(1, Math.floor((containerWidth + gap) / (targetRowHeight * averageAspect + gap)));
  const rows = Math.ceil(count / perRow);
  return rows * targetRowHeight + Math.max(0, rows - 1) * gap;
}
