#!/bin/bash
set -euo pipefail
source ../00_config/config.sh

mkdir -p "$FASTP_OUT" "$QC_CLEAN"

for fq1 in "$DATA_DIR"/*_R1*.fastq.gz; do
    [ -e "$fq1" ] || continue
    sample=$(basename "$fq1")
    sample=${sample%%_R1*}
    fq2="$DATA_DIR/${sample}_R2.fastq.gz"
    out1="$FASTP_OUT/${sample}_R1_trimmed.fastq.gz"
    out2="$FASTP_OUT/${sample}_R2_trimmed.fastq.gz"
    html="$FASTP_OUT/${sample}_fastp.html"
    json="$FASTP_OUT/${sample}_fastp.json"

    echo "Cleaning ${sample} ..."
    "$FASTP" --disable_length_filtering --qualified_quality_phred 30         -i "$fq1" -I "$fq2"         -o "$out1" -O "$out2"         -h "$html" -j "$json"         --thread "$THREADS"

    "$FASTQC" "$out1" "$out2" -o "$QC_CLEAN"
done

echo "fastp trimming and FastQC (clean) completed."
