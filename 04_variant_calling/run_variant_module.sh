#!/bin/bash
set -euo pipefail
source ../00_config/config.sh

# Run haplotype caller (per-sample)
bash haplotypecaller_sex_aware.sh

# Combine per-sample GVCFs
bash combine_gvcfs.sh

# Genotype and filter
bash genotype_and_filter.sh

echo "Variant calling module completed."
