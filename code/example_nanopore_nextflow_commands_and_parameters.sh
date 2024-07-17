# docker image requirements
# need to pull the ontresearch/dorado image for the base-calling workflow

docker pull ontresearch/dorado:shac28cd94f2303b0493a4b16ca86e711852c2b8525

# command and parameters for running base-calling workflow
# The parameters below have been adjusted as follows:
#	- Changed from singularity to docker (called "standard") in "profile".
#	- Change input path to test fast5 file directory.
#	- Change reference sequence for alignment to none (just delete this as it says optional in GUI)
#	- Change dorado_ext to fast5 from pod5
#	- Change output directory to somewhere else
#	- I changed the basecaller and remora_cfg parameters to ones that actually work 
#   - Updated the qscore_filter as the qscore of the sequences was lower than the default of 10

nextflow run epi2me-labs/wf-basecalling \    
-profile standard \  
--input /mnt/c/Users/joddy/Documents/AAV_QC_files/AAV_sequences \    
--dorado_ext fast5 \  
--out_dir /mnt/c/Users/joddy/Documents/AAV_QC_files/output \   
--fastq_only True \    
--basecaller_cfg dna_r10.4.1_e8.2_400bps_hac@v4.1.0 \    
--remora_cfg "dna_r10.4.1_e8.2_260bps_hac@v4.1.0_5mCG_5hmCG@v2" \   
--qscore_filter 4

# command and parameters for running aav-qc workflow
# fastq parameter specifies path to fastq files
#   - ref_host is the reference genome (in this case I have just uploaded the human genome as this is what was done before)
#   - The helper and rep_cap sequences are actually contained in the same file (the pDG plasmid)
#   - The control plasmid sequence (pSNAP) was put in the helper parameter instead to overcome the above issue
#   - The transgene sequence is the GFP plasmid
#   - This is what Salva said about the ITR positions: "about the ITR: I m not 100% sure but I think they go from positions 68 to 172 and 4300 to 4426"

nextflow run epi2me-labs/wf-aav-qc \    
-profile standard \
--fastq /mnt/c/Users/joddy/Documents/AAV_QC_files/fastq_sequences \    
--ref_host /mnt/c/Users/joddy/Documents/AAV_QC_files/reference_sequences/Homo_sapiens.GRCh38.dna_rm.toplevel.fa.gz \    
--ref_helper /mnt/c/Users/joddy/Documents/AAV_QC_files/reference_sequences/pSNAP-tag_T7_2.fa \    
--ref_rep_cap  /mnt/c/Users/joddy/Documents/AAV_QC_files/reference_sequences/PF421_pDG_v3_ver_e.fa \   
--ref_transgene_plasmid /mnt/c/Users/joddy/Documents/AAV_QC_files/reference_sequences/PF1451_pGFPAnne_v3_ver_e_deletion_inserted.fa \    
--itr1_start 68 \    
--itr1_end 194 \    
--itr2_start 4322 \   
--itr2_end 4448 \    