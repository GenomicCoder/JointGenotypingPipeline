#!/bin/bash
set -euo pipefail
source ../00_config/config.sh

mkdir -p "$VCF_DIR/combined"

echo "Combining per-sample GVCFs into combined GVCFs ..."
for sample in $(ls "$VCF_DIR"/*_autosomes.g.vcf.gz 2>/dev/null | sed 's/_autosomes.g.vcf.gz//' | xargs -n1 basename); do
    inputs=""
    for f in "$VCF_DIR/${sample}"_*.g.vcf.gz; do
        [ -e "$f" ] || continue
        inputs="$inputs -V $f"
    done

    if [[ -z "$inputs" ]]; then
        echo "No GVCFs found for $sample, skipping..."
        continue
    fi

    out="$VCF_DIR/combined/${sample}.combined.g.vcf.gz"
    "$GATK" CombineGVCFs -R "$REFERENCE" $inputs -O "$out"
    echo "Combined GVCF for $sample -> $out"
done
echo "CombineGVCFs completed."
