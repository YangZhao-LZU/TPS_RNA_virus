## CD-HIT v4.8.1
cd-hit -i 10499_vcontig_rdrp.faa  -o 10499_vcontig_rdrp_cdhit09 -c 0.9 -d 0 
cd-hit -i all_7_databases_TPS_rdrp.faa -o all_7_databases_TPS_vOTUs_rdrp_cdhit09 -c  0.9 -d 0 
cd-hit -i all_7_databases_TPS_rdrp.faa -o all_7_databases_TPS_vOTUs_rdrp_cdhit05 -c  0.5 -d 0 

## Taxonomy assignment level1
cd-hit -i ICTV_8158_cdhit.faa -o ICTV_8158rdrp_cdhit09 -c  0.9  -d 0

## Taxonomy assignmen level2
cd-hit -i RVMT_8158_cdhit.faa -o RVMT_8158rdrp_cdhit09 -c  0.9  -d 0

## Taxonomy assignmen level3
python3 anicalc.py -i 79MT_ICTV_conitg_ani.tsv  -o 79MT_ICTV_conitg_aniclust.tsv 
python3 aniclust.py --fna 79MT_ICTV_conitg.fasta --ani 79MT_ICTV_conitg_aniclust.tsv  --out 79MT_ICTV_conitg_ani_clusters9080.tsv  --min_ani 90 --min_tcov 80 --min_qcov 0

## Taxonomy assignmen level4
python3 anicalc.py -i 79MT_RVMT_conitg_ani.tsv  -o 79MT_RVMT_conitg_aniclust.tsv 
python3 aniclust.py --fna 79MT_RVMT_conitg.fasta --ani 79MT_RVMT_conitg_aniclust.tsv  --out 79MT_RVMT_conitg_ani_clusters9080.tsv  --min_ani 90 --min_tcov 80 --min_qcov 0

## Taxonomy assignmen level5
diamond blastp --db /datanode02/zhaoy/database/ICTV_RdRP/ICTV_DB.dmnd --query 79MT_8158_rna_rdrp.faa --out 79MT_ICTV_8158_rna_rdrp.tsv -f 6 qseqid sseqid pident length qcovhsp mismatch gapopen qstart qend sstart send evalue bitscore --sensitive -k 1 --max-target-seqs 1 --id 90 --query-cover 75  -p 10

## Taxonomy assignmen level6
diamond blastp --db /datanode02/zhangzh/database/RVMT_RdRP/RVMT_DB.dmnd --query 79MT_8158_rna_rdrp.faa --out 79MT_RVMT_8158_rna_rdrp.tsv -f 6 qseqid sseqid pident length qcovhsp mismatch gapopen qstart qend sstart send evalue bitscore --sensitive -k 1 --max-target-seqs 1 --id 90 --query-cover 75  -p 10

## Taxonomy assignmen level7
blastn -query 79MT_8157_rna_vcontigs.fasta -db /datanode02/zhaoy/database/ICTV_RdRP/ICTV_Contigs -use_index true -task megablast -outfmt '7 qseqid sseqid pident length qcovs mismatch gapopen qstart qend sstart send evalue bitscore' -max_target_seqs 1  -out 79MT_8157_rna_vcontigs_blastICTV.tsv -num_threads 10

## Taxonomy assignmen level8
blastn -query 79MT_8157_rna_vcontigs.fasta -db /datanode02/zhangzh/database/RVMT_contig/RiboV1.6_Contigs -use_index true -task megablast -outfmt '7 qseqid sseqid pident length qcovs mismatch gapopen qstart qend sstart send evalue bitscore' -max_target_seqs 1  -out 79MT_8157_rna_vcontigs_blastRVMT.tsv -num_threads 10

## Taxonomy assignmen level9
cd-hit -i ICTV_8158_cdhit.faa -o ICTV_8158rdrp_cdhit05 -c  0.5  -d 0

## Taxonomy assignmen level10
cd-hit -i RVMT_8158_cdhit.faa -o RVMT_8158rdrp_cdhit05 -c  0.5  -d 0

## Taxonomy assignmen level11
cd-hit -i TO_8158_cdhit.faa -o TO_8158rdrp_cdhit09 -c  0.9  -d 0

## Taxonomy assignmen level12
diamond blastp --db /datanode02/zhangzh/database/TaraOcean/TaraOcean_DB.dmnd --query 79MT_8158_rna_rdrp.faa --out 79MT_TO_8158_rna_rdrp.tsv -f 6 qseqid sseqid pident length qcovhsp mismatch gapopen qstart qend sstart send evalue bitscore --sensitive -k 1 --max-target-seqs 1 --id 90 --query-cover 75 -p 10

## Taxonomy assignmen level13
cd-hit -i TO_8158_cdhit.faa -o TO_8158rdrp_cdhit05 -c  0.5  -d 0

## Taxonomy assignmen level14
blastn -query 79MT_8157_rna_vcontigs.fasta -db /datanode02/zhangzh/database/TaraOcean/Tara_RdRP_contigs -use_index true -task megablast -outfmt '7 qseqid sseqid pident length qcovs mismatch gapopen qstart qend sstart send evalue bitscore' -max_target_seqs 1  -out 79MT_8157_rna_vcontigs_blastTO.tsv -num_threads 10

## Taxonomy assignmen level15
blastn -query 79MT_8157_rna_vcontigs.fasta -db /datanode02/zhangzh/database/IMGV/IMGVR_all_nucleotides  -use_index true -task megablast -outfmt '7 qseqid sseqid pident length qcovs mismatch gapopen qstart qend sstart send evalue bitscore' -max_target_seqs 1  -out 79MT_8157_rna_vcontigs_blastIMGV.tsv -num_threads 10

## Taxonomy assignmen level16
/datanode03/songq/software/VITAP-mainscripts/VITAP assignment -i 79MT_8157_rna_vcontigs.fasta -d ${dir}/DB_hybrid_MSL37_RefSeq209_IMGVR -o vitap-out -p 10

## Taxonomy assignmen level17
cd-hit -i Luca_8158_cdhit.faa -o Luca_8158rdrp_cdhit05 -c  0.5  -d 0

## Taxonomy assignmen level18
diamond blastp --db /datanode02/zhangzh/database/NCBI_database/NR_202307.dmnd --query 79MT_8158_rna_rdrp.faa --out 79MT_8158_rna_rdrp_nr.tsv -f 6 qseqid sseqid pident length qcovhsp mismatch gapopen qstart qend sstart send evalue bitscore --sensitive -k 1 --max-target-seqs 1 -query-cover 30 -e 1e-5 -p 10
