## prodigal v2.6.3
prodigal -p meta -q -m -i  ${sample}.contigs_750b.fa -a ${sample}.contigs_750b_prodigal.faa -d ${sample}.contigs_750b_prodigal.fna -o ${sample}.contigs_750b_prodigal.gff -f gff

## hmmsearch v3.3.2
hmmsearch --cpu 30 --tblout ./hmm_out/${id}_hmm.txt -E 0.01 /datanode03/songq/RdRp/all_RdRp.hmm ${id}.faa

## LucaProt
python predict_many_samples.py --fasta_file /data/groups/g1600002/home/liupf/lucaprot/protein/${sample}.contigs_750b_prodigal.faa --save_file /data/groups/g1600002/home/liupf/lucaprot/csv/${sample}.contigs_750b_prodigal.csv --emb_dir /data/groups/g1600002/home/liupf/lucaprot/emb/emb1/ --truncation_seq_length 4096 --dataset_name rdrp_40_extend --dataset_type protein --task_type binary_class --model_type sefn --time_str 20230201140320 --step 100000 --threshold 0.5 --print_per_number 10 --gpu_id 0

## palmscan
/datanode02/zhangzh/minisoft/palm_annot/py/palm_annot.py --search_pp ${sample}.contigs_750b_prodigal.faa  -rdrp -ppout ${output_dir}/${ini_name}_${out_su}_palmscan_pp.faa  -report ${output_dir}/${ini_name}_${out_su}_palmscan_pp.txt -fevout ${output_dir}/${ini_name}_${out_su}_palmscan_pp.fev -hiconf -threads ${THREADS}




