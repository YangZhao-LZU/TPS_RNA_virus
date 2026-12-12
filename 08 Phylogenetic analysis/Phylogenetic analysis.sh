#IQ-TREE v3.0.1
mafft --maxiterate 1000 --localpair Tombusviridae_ICTV.fasta > Tombusviridae_ICTV.aln 
trimal -in Tombusviridae_ICTV.aln -out Tombusviridae_ICTV.trim -gappyout
iqtree -s Tombusviridae_ICTV.trim -m MFP -bb 1000 -alrt 1000 -nt AUTO -pre Tombusviridae_ICTV_iqtree

## Foldtree
snakemake --cores 5 --use-conda -s fold_tree --config folder=foldtree/myfam filter=False align_mode=1 custom_structs=True

## GRAViTy v2
python3 -m cli.gravity_new_classification --runfile gravity2/GRAViTy2_run_parameters.json