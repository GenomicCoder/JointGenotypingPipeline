#!/bin/bash
set -euo pipefail
source ../00_config/config.sh

mkdir -p "$QC_RAW"

echo "Running FastQC on raw FASTQ files in $DATA_DIR ..."
for fq in "$DATA_DIR"/*_R1*.fastq.gz "$DATA_DIR"/*_R2*.fastq.gz; do
    [ -e "$fq" ] || continue
    "$FASTQC" "$fq" -o "$QC_RAW"
done
echo "FastQC (raw) completed."
