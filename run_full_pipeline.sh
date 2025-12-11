#!/bin/bash
set -euo pipefail
# Master pipeline to run all modules in order.
# Edit 00_config/config.sh before running.

echo "Starting JointGenotypingPipeline..."

echo "1) Quality control (FastQC raw)"
bash 01_quality_control/fastqc_raw.sh

echo "2) Trimming and QC (fastp + FastQC)"
bash 01_quality_control/fastp_trim.sh

echo "3) Alignment (BWA + samtools)"
bash 02_alignment/bwa_align_sort.sh

echo "4) Add read groups (Picard)"
bash 03_picard/add_read_groups.sh

echo "5) Mark duplicates (Picard)"
bash 03_picard/mark_duplicates.sh

echo "6) Variant calling (GATK HaplotypeCaller sex-aware)"
bash 04_variant_calling/run_variant_module.sh

echo "Pipeline completed successfully."
