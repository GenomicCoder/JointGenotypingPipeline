#!/bin/bash
set -euo pipefail
source ../00_config/config.sh

mkdir -p "$VCF_DIR/final"

MERGED_GVCF="$VCF_DIR/combined/merged_all_samples.g.vcf.gz"
GENOTYPED_VCF="$VCF_DIR/final/genotyped.vcf.gz"
FILTERED_VCF="$VCF_DIR/final/genotyped.filtered.vcf.gz"

echo "Merging combined GVCFs into a single multi-sample GVCF..."
# Merge all combined gvcfs
inputs=""
for f in "$VCF_DIR/combined/"*.combined.g.vcf.gz; do
    [ -e "$f" ] || continue
    inputs="$inputs -V $f"
done

if [[ -z "$inputs" ]]; then
    echo "No combined GVCFs found. Exiting."
    exit 1
fi

"$GATK" CombineGVCFs -R "$REFERENCE" $inputs -O "$MERGED_GVCF"
echo "Merged GVCF: $MERGED_GVCF"

echo "Running GenotypeGVCFs..."
"$GATK" GenotypeGVCFs -R "$REFERENCE" -V "$MERGED_GVCF" -O "$GENOTYPED_VCF"
echo "Genotyping completed: $GENOTYPED_VCF"

echo "Applying variant filters..."
"$GATK" VariantFiltration -R "$REFERENCE" -V "$GENOTYPED_VCF"     --filter-name "QDFilter" --filter-expression "QD < 2.0"     --filter-name "FSFilter" --filter-expression "FS > 60.0"     --filter-name "MQFilter" --filter-expression "MQ < 40.0"     -O "$FILTERED_VCF"

echo "Filtered VCF: $FILTERED_VCF"
echo "Genotype and filtering finished."
