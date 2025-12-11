# JointGenotypingPipeline

This repository contains a modular, portable pipeline for sample QC, alignment,
read-group handling, duplicate marking, and sex-aware variant calling using GATK.

## Structure
- `00_config/config.sh` : central configuration (set paths & variables)
- `01_quality_control/` : FastQC and fastp scripts
- `02_alignment/` : BWA alignment and indexing
- `03_picard/` : Add read groups and mark duplicates
- `04_variant_calling/` : HaplotypeCaller, CombineGVCFs, GenotypeGVCFs and filtering
- `run_full_pipeline.sh` : master script to run everything

## Quickstart
1. Edit `00_config/config.sh` and set correct paths (DATA_DIR, REFERENCE, PICARD_JAR, GATK, etc.)
2. Make scripts executable:
   ```bash
   chmod +x 00_config/*.sh 01_quality_control/*.sh 02_alignment/*.sh 03_picard/*.sh 04_variant_calling/*.sh run_full_pipeline.sh
   ```
3. Run the pipeline (recommended to test modules individually first):
   ```bash
   ./run_full_pipeline.sh
   ```

## Requirements
- bwa, samtools, fastp, fastqc
- Java (for Picard)
- Picard jar
- GATK 4+ (gatk executable)
- GNU bash

## Notes
- Scripts use relative paths from the repository root and centralize configuration in `00_config/config.sh`.
- The pipeline is modular; you can run individual scripts for debugging and testing.
- Adjust THREADS and memory parameters in `config.sh` for your system.

## License
MIT
