#!/bin/bash
set -euo pipefail
source ../00_config/config.sh

mkdir -p "$QC_CLEAN"

echo "Running FastQC on cleaned FASTQ files in $FASTP_OUT ..."
for fq in "$FASTP_OUT"/*_trimmed.fastq.gz; do
    [ -e "$fq" ] || continue
    "$FASTQC" "$fq" -o "$QC_CLEAN"
done
echo "FastQC (clean) completed."
