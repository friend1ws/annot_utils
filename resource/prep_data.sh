#! /usr/bin/env bash

# Download the gene model files from the UCSC genome browser into ../annot_utils/data/
# Usage: bash prep_data.sh   (run from the resource/ directory)

set -eu

UCSC=https://hgdownload.soe.ucsc.edu/goldenPath

prep_gene_model() {

    genome_id=$1
    gencode_table=$2

    data_dir=../annot_utils/data/${genome_id}
    mkdir -p ${data_dir}

    # RefSeq: refGene has not been updated at UCSC since 2020-08, so ncbiRefSeqCurated is used instead
    curl -sSf -o ncbiRefSeqCurated.${genome_id}.txt.gz ${UCSC}/${genome_id}/database/ncbiRefSeqCurated.txt.gz

    # Keep only NM_ and NR_ records (drops the YP_/NP_ records on chrM)
    zcat ncbiRefSeqCurated.${genome_id}.txt.gz > ncbiRefSeqCurated.${genome_id}.txt
    awk -F'\t' '$2 ~ /^N[MR]_/' ncbiRefSeqCurated.${genome_id}.txt > ncbiRefSeqCurated.${genome_id}.filt.txt
    gzip -n -c ncbiRefSeqCurated.${genome_id}.filt.txt > ${data_dir}/ncbiRefSeqCurated.txt.gz

    rm ncbiRefSeqCurated.${genome_id}.txt.gz ncbiRefSeqCurated.${genome_id}.txt ncbiRefSeqCurated.${genome_id}.filt.txt

    # GENCODE: the basic set (full-length transcripts) is used, not the comprehensive set
    curl -sSf -o ${data_dir}/${gencode_table}.txt.gz ${UCSC}/${genome_id}/database/${gencode_table}.txt.gz

}

# GENCODE V46 is the last release before the number of transcripts grows sharply (V47 and later).
# VM25 is the last release for mm10.
prep_gene_model hg19 wgEncodeGencodeBasicV46lift37
prep_gene_model hg38 wgEncodeGencodeBasicV46
prep_gene_model mm10 wgEncodeGencodeBasicVM25
