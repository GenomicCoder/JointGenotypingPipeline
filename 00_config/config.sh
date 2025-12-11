#!/bin/bash
# Central configuration for JointGenotypingPipeline
# Edit these variables to match your system paths before running scripts.

# DATA_DIR should contain FASTQ files (paired-end naming: SAMPLE_R1.fastq.gz, SAMPLE_R2.fastq.gz)
DATA_DIR="/path/to/data"

# Work directories (will be created by scripts)
WORK_DIR="${DATA_DIR}/work"
FASTP_OUT="${WORK_DIR}/fastp"
QC_RAW="${WORK_DIR}/fastqc/raw"
QC_CLEAN="${WORK_DIR}/fastqc/cleaned"
ALIGN_DIR="${WORK_DIR}/aligned_bam"
RG_DIR="${WORK_DIR}/with_read_groups"
DEDUP_DIR="${WORK_DIR}/dedup_bam"
VCF_DIR="${WORK_DIR}/vcf"

# Reference and tools
REFERENCE="/path/to/reference/hg38.fa"
PICARD_JAR="/path/to/picard.jar"
GATK="/path/to/gatk"   # can be path to 'gatk' executable
BWA="/usr/bin/bwa"
SAMTOOLS="/usr/bin/samtools"
FASTP="/usr/bin/fastp"
FASTQC="/usr/bin/fastqc"

# Other settings
THREADS=4

# SEX_FILE: two-column tab-delimited file with sample and sex (M/F)
SEX_FILE="/path/to/sample_gender.txt"

# Export for subshells
export DATA_DIR WORK_DIR FASTP_OUT QC_RAW QC_CLEAN ALIGN_DIR RG_DIR DEDUP_DIR VCF_DIR
export REFERENCE PICARD_JAR GATK BWA SAMTOOLS FASTP FASTQC THREADS SEX_FILE
