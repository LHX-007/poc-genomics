#!/bin/bash
set -e
mkdir -p data refs outputs

# 1. Download public influenza data
fasterq-dump SRR13426852 --split-files -O data/
gzip -c data/SRR13426852_1.fastq > data/SRR13426852_1.fastq.gz
rm data/SRR13426852_1.fastq

# 2. De novo assembly (SPAdes alternative to IRMA)
spades.py -s data/SRR13426852_1.fastq.gz -o spades_out -t 4

# 3. Extract top 5 longest contigs
seqkit sort -l -r spades_out/contigs.fasta | seqkit head -n 5 > outputs/top5_contigs.fasta

# 4. Download reference sequences
curl -s "https://eutils.ncbi.nlm.nih.gov/entrez/eutils/efetch.fcgi?db=nucleotide&id=NC_002016,NC_002017,NC_002018&rettype=fasta&retmode=text" > refs/flu_refs.fasta

# 5. Merge and align
cat outputs/top5_contigs.fasta refs/flu_refs.fasta > outputs/all.fasta
mafft --auto outputs/all.fasta > outputs/aligned.fasta

# 6. Phylogenetic tree
iqtree -s outputs/aligned.fasta -m GTR+G -nt AUTO -pre outputs/flu_tree
cp outputs/flu_tree.treefile outputs/flu_tree.nwk

echo "PoC workflow completed successfully."
