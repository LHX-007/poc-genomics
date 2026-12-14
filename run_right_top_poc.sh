#!/bin/bash
set -e
spades.py -s data/SRR13426852_1.fastq.gz -o right_top_poc/spades_out3 -t 4
seqkit sort -l -r right_top_poc/spades_out3/contigs.fasta | seqkit head -n 5 > right_top_poc/outputs/top5_contigs.fasta
bwa index right_top_poc/spades_out3/contigs.fasta
bwa mem -t 4 right_top_poc/spades_out3/contigs.fasta data/SRR13426852_1.fastq.gz | samtools sort -o right_top_poc/outputs/mapped.bam
samtools index right_top_poc/outputs/mapped.bam
bcftools mpileup -f right_top_poc/spades_out3/contigs.fasta right_top_poc/outputs/mapped.bam | bcftools call -mv -Oz -o right_top_poc/outputs/variants.vcf.gz
bcftools index right_top_poc/outputs/variants.vcf.gz
bcftools consensus -f right_top_poc/spades_out3/contigs.fasta right_top_poc/outputs/variants.vcf.gz > right_top_poc/outputs/consensus.fasta
cat right_top_poc/outputs/top5_contigs.fasta refs/flu_refs.fasta > right_top_poc/outputs/all_small.fasta
mafft --auto right_top_poc/outputs/all_small.fasta > right_top_poc/outputs/aligned_small.fasta
iqtree -s right_top_poc/outputs/aligned_small.fasta -m GTR+G -nt AUTO -pre right_top_poc/outputs/right_top_tree_small
cp right_top_poc/outputs/right_top_tree_small.treefile right_top_poc/outputs/right_top_tree.nwk
echo "Right-top panel PoC completed."
