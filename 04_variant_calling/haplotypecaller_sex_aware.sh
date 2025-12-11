#!/bin/bash
set -euo pipefail
source ../00_config/config.sh

mkdir -p "$VCF_DIR"

AUTOSOMES="${WORK_DIR}/bed/autosomes.bed"
X_PAR="${WORK_DIR}/bed/chrX_PAR.bed"
X_NONPAR="${WORK_DIR}/bed/chrX_nonPAR.bed"
Y_REGION="${WORK_DIR}/bed/chrY.bed"

for dedup in "$DEDUP_DIR"/*.dedup.bam; do
    [ -e "$dedup" ] || continue
    full=$(basename "$dedup" .dedup.bam)
    sample="$full"
    log="$VCF_DIR/${sample}_HC.log"

    sex=$(awk -v s="$sample" '$1==s {print toupper($2)}' "$SEX_FILE" || echo "F")
    if [[ "$sex" != "M" && "$sex" != "F" ]]; then
        sex="F"
    fi

    echo "Running HaplotypeCaller for $sample (sex=$sex) ..."

    "$GATK" HaplotypeCaller -R "$REFERENCE" -I "$dedup" -L "$AUTOSOMES" -ERC GVCF --native-pair-hmm-threads "$THREADS" --sample-ploidy 2 -O "$VCF_DIR/${sample}_autosomes.g.vcf.gz"
    "$GATK" HaplotypeCaller -R "$REFERENCE" -I "$dedup" -L "$X_PAR" -ERC GVCF --native-pair-hmm-threads "$THREADS" --sample-ploidy 2 -O "$VCF_DIR/${sample}_chrX_PAR.g.vcf.gz"

    if [[ "$sex" == "M" ]]; then
        ploidy_nonpar=1
    else
        ploidy_nonpar=2
    fi

    "$GATK" HaplotypeCaller -R "$REFERENCE" -I "$dedup" -L "$X_NONPAR" -ERC GVCF --native-pair-hmm-threads "$THREADS" --sample-ploidy "$ploidy_nonpar" -O "$VCF_DIR/${sample}_chrX_nonPAR.g.vcf.gz"

    if [[ "$sex" == "M" ]]; then
        "$GATK" HaplotypeCaller -R "$REFERENCE" -I "$dedup" -L "$Y_REGION" -ERC GVCF --native-pair-hmm-threads "$THREADS" --sample-ploidy 1 -O "$VCF_DIR/${sample}_chrY.g.vcf.gz"
    fi

    echo "HaplotypeCaller completed for $sample"
done
echo "All HaplotypeCaller runs finished."
