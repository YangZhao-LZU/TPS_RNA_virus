## TransDecoder v6.0.0
TransDecoder-v6.0.0/util/TransDecoder.LongOrfs -t 10499_RNA_vcontig.fasta -m 30 -O Transdecoder_result
hmmscan --cpu 30 -E 1e-5 --domtblout Transdecoder_result/pfam.domtblout data/pfam/38.0/pfam_a.hmm Transdecoder_result/10499_vcontig.fasta.transdecoder_dir/longest_orfs.pep
TransDecoder-v6.0.0/util/TransDecoder.Predict -t 10499_RNA_vcontig.fasta --retain_pfam_hits Transdecoder_result/pfam.domtblout -O Transdecoder_result/


