## CRISPR-spacer screening
blastn -query IMGVR_CRISPR/IMGVR_spacers.fasta -db 8158_vOTUs.blastdb -dust no -word_size 7 -evalue 1e-3 -outfmt "6 qseqid sseqid pident length mismatch gapopen qstart qend sstart send evalue bitscore qlen slen" -out IMGVR_spacer_blast_results.tsv -num_threads 30 -max_hsps 1
iphop predict --f 8158_vOTUs.fasta --db_dir Jun_2025_pub_rw --out_dir iphop_result --num_threads 30

## AAUF/DUF/TUF
INPUT_DIR="8158_vOTU"
SCRIPT="AANuVis-Count_local_1.01.py"
OUT_ROOT="AA_D_TUF_result"

mkdir -p "$OUT_ROOT"

for f in "$INPUT_DIR"/*.fasta; do
    mag=$(basename "$f" .fasta)
    outdir="$OUT_ROOT/$mag"
    mkdir -p "$outdir"

    echo ">>> Processing $mag"
    (
        cd "$outdir"
        python "$SCRIPT" "$f" > run.log 2>&1
    )
done

## EVE based
tblastn -query 8158_vOTUs.faa -db NCBI_database/NT_202307/NT_202307 -out NT_tblastn_r.txt -max_target_seqs 20 -outfmt '7 qseqid sseqid pident length qcovs qcovhsp qcovus mismatch gapopen qstart qend qlen sstart send  slen evalue bitscore'  -num_threads 10  -evalue 1e-20 

## Identification of Shine-Dalgarno (SD) sequences of RNA viruses
ostir -i 8158_vOTUs.fa -o OSTIR -j 10

## zoonic_rnak detection
Rscript /datanode02/zhangzh/minisoft/zoonotic_rank-main/Scripts/PredictNovel.R fasta  8158_vOTUs.fa metadata.tsv  TPS_risk

