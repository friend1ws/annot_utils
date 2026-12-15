# annot_utils

[![test](https://github.com/friend1ws/annot_utils/actions/workflows/test.yml/badge.svg)](https://github.com/friend1ws/annot_utils/actions/workflows/test.yml)
[![License: GPL v3](https://img.shields.io/badge/License-GPL%20v3-blue.svg)](https://www.gnu.org/licenses/gpl-3.0)
[![PyPI](https://img.shields.io/pypi/v/annot-utils.svg?)](https://pypi.python.org/pypi/annot-utils)

## Introduction
`annot_utils` is a software for generating tabix-indexed annotation files, which can be shared by other softwares by Y.S.
Currently, this software support only annotatioin files for hg19 (GRCh37), hg38 (GRCh38) and mm10 (GRCm38).

## Dependency

### Software

[hstlib](http://www.htslib.org)

## Install

``annot_utils`` is available through pypi. 
To install, type:
```
pip install annot_utils 
```
When you are not the root user, you may want to type:
```
pip install annot_utils --user
```

Alternatively, install from the source code:
```
git clone https://github.com/friend1ws/annot_utils.git
cd annot_utils
pip install .
```

A Docker image can be built from the source code:
```
docker build -f docker/Dockerfile -t annot_utils .
```

This package is tested on Python 3.11, 3.12, 3.13 and 3.14.

## Gene model files
`annot_utils` stores the following files from [UCSC genome browser](https://genome.ucsc.edu) upon installation (downloaded on 2026-12-15).

| genome_id | refseq | gencode |
|---|---|---|
| hg19 | ncbiRefSeqCurated (2024-09-18) | wgEncodeGencodeBasicV46lift37 |
| hg38 | ncbiRefSeqCurated (2025-08-13) | wgEncodeGencodeBasicV46 |
| mm10 | ncbiRefSeqCurated (2021-04-23) | wgEncodeGencodeBasicVM25 |

For `ncbiRefSeqCurated`, only NM_ and NR_ records are kept.
For GENCODE, the basic set is used.
The default gene model of all the commands is gencode (it was refseq until v0.3.1).
The default genome of all the commands is hg38 from v0.4.1 (it was hg19).
For both gene models, the name column is the gene symbol, or `symbol(transcript ID)` with `--add_transcript_id`
(e.g., `TP53(NM_000546.6)` for refseq and `TP53(ENST00000269305.9)` for gencode).
Transcript IDs include the version suffix.
Until v0.3.1, refseq IDs had no version suffix (`NM_000546`) and only the transcript ID was shown for gencode.
Until v0.3.1, `refGene` (2019-09) and the GENCODE comprehensive set (V31 / VM22) were used, so the results of softwares using `annot_utils` can change from v0.4.0.

If you want to update the files:
```
cd annot_utils/resource
bash prep_data.sh
```
Then, install the software from the source code.

## Commands

### gene

Generate gene annotation bed flies indexed by tabix.

```
annot_utils gene [-h] 
                 [--gene_model {refseq,gencode}] [--grc]
                 [--genome_id {hg19,hg38,mm10}] [--add_transcript_id]
                 gene.bed.gz
```


### exon

Generate exon annotation bed flies indexed by tabix.


```
annot_utils exon [-h] 
                 [--gene_model {refseq,gencode}] [--grc]
                 [--genome_id {hg19,hg38,mm10}] [--add_transcript_id]
                 exon.bed.gz
```


### coding

Generate regional (coding, intronic, 5'UTR, 3'UTR and so on) annotation bed flies indexed by tabix.

```
annot_utils coding [-h] 
                   [--gene_model {refseq,gencode}] [--grc]
                   [--genome_id {hg19,hg38,mm10}] [--add_transcript_id]
                   coding.bed.gz
```

### junction

Generate annotated splicing junction bed files indexed by tabix.

```
annot_utils junction
usage: annot_utils junction [-h] 
                            [--gene_model {refseq,gencode}] [--grc]
                            [--genome_id {hg19,hg38,mm10}] [--add_transcript_id]
                            junction.bed.gz
```

### boundary


Generate exon intron boundary annotation files index by tabix.

```
annot_utils boundary [-h] 
                     [--gene_model {refseq,gencode}]
                     [--genome_id {hg19,hg38,mm10}] [--grc]
                     [--donor_size donor_size]
                     [--acceptor_size acceptor_size]
                     boudary.bed.gz
```

