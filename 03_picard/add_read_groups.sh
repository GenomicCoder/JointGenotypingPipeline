#!/bin/bash
set -euo pipefail
source ../00_config/config.sh

mkdir -p "$RG_DIR"

for bam in "$ALIGN_DIR"/*.sorted.bam; do
    [ -e "$bam" ] || continue
    sample=$(basename "$bam" .sorted.bam)
    rg_bam="$RG_DIR/${sample}.rg.bam"

    echo "Adding read groups to $sample ..."
    java -Xmx4g -jar "$PICARD_JAR" AddOrReplaceReadGroups         I="$bam" O="$rg_bam" RGID="$sample" RGLB="lib1" RGPL="ILLUMINA" RGPU="unit1" RGSM="$sample" VALIDATION_STRINGENCY=LENIENT

    "$SAMTOOLS" index "$rg_bam"
    echo "Read groups added: $rg_bam"
done
echo "All read groups added."
