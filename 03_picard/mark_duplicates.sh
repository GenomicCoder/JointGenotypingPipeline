#!/bin/bash
set -euo pipefail
source ../00_config/config.sh

mkdir -p "$DEDUP_DIR"

for rg_bam in "$RG_DIR"/*.rg.bam; do
    [ -e "$rg_bam" ] || continue
    sample=$(basename "$rg_bam" .rg.bam)
    dedup="$DEDUP_DIR/${sample}.dedup.bam"
    metrics="$DEDUP_DIR/${sample}_dedup_metrics.txt"

    echo "Marking duplicates for $sample ..."
    java -Xmx4g -jar "$PICARD_JAR" MarkDuplicates I="$rg_bam" O="$dedup" M="$metrics" CREATE_INDEX=true VALIDATION_STRINGENCY=SILENT

    if [ $? -eq 0 ]; then
        echo "Duplicates marked: $dedup"
    else
        echo "Error marking duplicates for $sample" >&2
    fi
done
echo "Duplicate marking completed."
