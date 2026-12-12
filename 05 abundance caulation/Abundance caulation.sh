### abundance caulation for vOTUs
## Bowtie2 2.5.4 and Samtools v1.15.1
bowtie2-build 8158_vOTUs.fasta 8158_vOTUs_bowtie2_ref
bowtie2 -x 8158_vOTUs_bowtie2_ref -1 ${sample}.fq.gz -2 ${sample}.unalign_rev.fq.gz -S ${sample}.sam --threads 30 --sensitive --no-unal
samtools view -@ 4 -bS ${sample}.sam > ${sample}.bam
samtools sort -@ 4 ${sample}.bam > ${sample}.bam.sorted
### CoverM v0.6.1
coverm contig --bam-files *.bam.sorted -t 10 --methods tpm -o process/vOTUs_tpm.tsv   

## MetaPop
metapop --input_samples bam --reference ref_seq --norm bam_norm.txt --output RNA_metapop

### abundance caulation for host MAGs
## dRep 3.3.0
dRep dereplicate MAG_drp99_final  -pa 0.99 -p 10 -sa 0.95 -comp 50 -con 10 -g Sdrep99MAG/*.fasta
## Bowtie2 2.5.4 and Samtools v1.15.1
bowtie2-build MAG_drp99.fasta drep99_MAGs_bowtie2_ref
bowtie2 -x drep99_MAGs_bowtie2_ref -1 ${sample}.fq.gz -2 ${sample}.unalign_rev.fq.gz -S ${sample}.sam --threads 30 --sensitive --no-unal
samtools view -@ 4 -bS ${sample}.sam > ${sample}.bam
samtools sort -@ 4 ${sample}.bam > ${sample}.bam.sorted
### CoverM v0.6.1
coverm genome --bam-files *.bam.sorted --genome-fasta-directory Sdrep99MAG/ -x fasta --output-file process/host_tpm.tsv -m mean -t 30


