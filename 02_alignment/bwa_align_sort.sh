#!/bin/bash
set -euo pipefail
source ../00_config/config.sh

mkdir -p "$ALIGN_DIR"

echo "Aligning reads with BWA and generating sorted BAMs ..."
for fq1 in "$FASTP_OUT"/*_R1_trimmed.fastq.gz; do
    [ -e "$fq1" ] || continue
    sample=$(basename "$fq1")
    sample=${sample%%_R1*}
    fq2="$FASTP_OUT/${sample}_R2_trimmed.fastq.gz"
    sam="$ALIGN_DIR/${sample}.sam"
    bam="$ALIGN_DIR/${sample}.bam"
    sorted="$ALIGN_DIR/${sample}.sorted.bam"

    echo "Aligning $sample ..."
    "$BWA" mem -t "$THREADS" "$REFERENCE" "$fq1" "$fq2" > "$sam"
    "$SAMTOOLS" view -@ "$THREADS" -Sb "$sam" > "$bam"
    "$SAMTOOLS" sort -@ "$THREADS" -o "$sorted" "$bam"
    "$SAMTOOLS" index "$sorted"

    rm -f "$sam" "$bam"
    echo "Finished alignment for $sample: $sorted"
done
echo "All alignments completed."
