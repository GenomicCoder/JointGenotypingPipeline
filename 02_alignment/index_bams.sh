#!/bin/bash
set -euo pipefail
source ../00_config/config.sh

for bam in "$ALIGN_DIR"/*.sorted.bam; do
    [ -e "$bam" ] || continue
    "$SAMTOOLS" index "$bam"
done
echo "Indexing completed."
