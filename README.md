# PoC: Influenza NGS Assembly and Phylogeny Workflow

## Data
- Public dataset: NCBI SRA SRR13426852 (single-end FASTQ)
- Reference sequences: NCBI accessions NC_002016, NC_002017, NC_002018

## Workflow
1. Download FASTQ via fasterq-dump
2. De novo assembly with SPAdes
3. Extract top 5 longest contigs with seqkit
4. Multiple sequence alignment with MAFFT
5. Maximum-likelihood phylogenetic tree with IQ-TREE (GTR+G)

## Outputs
- outputs/top5_contigs.fasta
- outputs/aligned.fasta
- outputs/flu_tree.nwk
- outputs/flu_tree.iqtree

## Reproduce
conda env create -f environment.yml
conda activate flu_poc
bash run_poc.sh