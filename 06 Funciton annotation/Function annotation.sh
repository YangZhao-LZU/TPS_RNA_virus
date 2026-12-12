## InterProScan v5.76-107.0
interproscan.sh -i 8158_vOTUs.fna -appl CDD,Pfam,SUPERFAMILY,Gene3D,PRINTS,SMART,PANTHER,HAMAP,MobiDBLite,PIRSF,SFLD,TIGRFAM -goterms -dp -pa -cpu 30

## HHsuite v3.3.0
hhblits -cpu 10 -i ${seq} -d UniRef30_2023_02 -oa3m a3m/${seq}.a3m -n 1 -e 0.001
hhsearch -cpu 10 -i a3m/${seq}.a3m -d pfam NCBI_CD pdb70 phrogs_v4 scope70 uniprot_sprot_vir70 -o hh_r/${seq}.hhr -n 1 -e 0.001 

## DRAM v1.5.0
virsorter run --seqname-suffix-off --provirus-off  --keep-original-seq --viral-gene-enrich-off -w virsorter_prepare2/ -i 10499_vContigs.fna --prep-for-dramv --min-length 0 --min-score 0  -j 30 all 
DRAM-v.py annotate -i virsorter_prepare2/for-dramv/final-viral-combined-for-dramv.fa -v virsorter_prepare2/for-dramv/viral-affi-contigs-for-dramv.tab -o 10499_vContigs_DRAMv --threads 30



