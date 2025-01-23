# nanopore_aav_basecalling

````
nextflow run epi2me-labs/wf-basecalling \
	--basecaller_cfg 'dna_r10.4.1_e8.2_400bps_hac@v4.1.0' \
	--dorado_ext 'fast5' \
	--input NGS_IND-EXP-1912/fast5_pass \
	--remora_cfg "dna_r10.4.1_e8.2_260bps_hac@v4.1.0_5mCG_5hmCG@v2" \
	-profile standard
--qscore_filter 0 \
--out_dir output_pass_qscore0 \
````

# nanopore_aav_qc
 Material for analysis of fast5 files in nanopore nextflow workflows for AAV QC reporting

## Background
In order to get read length, quality, and contamination stats from nanopore fast5 files, two nanopore workflows can be used:

1. epi2me-labs/wf-basecalling – using the dorado basecaller to get fastq files from fast5 (the format that Salva has).
Repo here: https://github.com/epi2me-labs/wf-basecalling. This also requires the docker image ontresearch/dorado.

2. epi2me-labs/wf-aav-qc – for doing the QC (read length, quality, percentage alignment of target vs. contamination).
Repo here: https://github.com/epi2me-labs/wf-aav-qc

See code/example_nextflow_commands_and_parameters.sh for details of the docker image and nextflow workflows. The two nanopore nextflow workflows need to be pulled as well.

## Samples and reference files

-   Collection of fast5 files on non-clinical drive (Analytics for AAV2 Drug Substance release/NGS IND-EXP-1912) are the samples.

-   The fast5 files are from a single sample.

-   Most of the reference sequences are also in this folder (Analytics for AAV2 Drug Substance release/ sequences) except for the human genome (I downloaded a repeat masked version from Ensembl).

## Desired outputs

-   Read lengths and quality.
-   Contamination stats (e.g. % reads aligned to backbone, helper plasmids, etc... - see example aav-qc report for examples).

## Progress up to 15/07/2024

-   Basecalling workflow working on fast5 files that Salva provided and the AAV QC workflow partially working.
 
-   I had to fork the AAV QC workflow and remove contamination analysis to get the workflow to run.

-   An issue arose with the ITR locations in the GFP plasmid. A specific sequence was not detected by the workflow which prevents it from executing. The 22bp deletion was available in the .dna file, so I simply copied the sequence and pasted it in the location it was deleted from. This edited file is the "deletion_inserted.fa" version. This needs to be checked with Salva to ensure this is an appropriate fix. Otherwise the workflow may need to be adjusted to accommodate the lack of this particular sequence (or a different workflow/analysis pipeline may need to be used).

-   Not sure whether to run the pipeline on all the files and hope that there is some contamination or try to fix the issue in the code properly (e.g. display "No contamination" if there is 0% reads mapping to non-target).

## Progress up to 07/08/2024

- Basecalling workflow completed
- QC workflow completed. However, none of the plots are rendered in QC report other than read summary. I suspect that our refrence plasmid is incoorect.
- Used below commands
  
````
```
nextflow run epi2me-labs/wf-aav-qc
--fastq /mnt/c/Users/kpandey/'OneDrive - Cell and Gene Therapy Catapult'/Documents/Nanopore_AAV/sequences/combined_sample.fastq
--ref_host /mnt/c/Users/kpandey/'OneDrive - Cell and Gene Therapy Catapult'/Documents/Nanopore_AAV/sequences/Homo_sapiens.GRCh38.dna.primary_assembly.fa
--ref_helper /mnt/c/Users/kpandey/'OneDrive - Cell and Gene Therapy Catapult'/Documents/Nanopore_AAV/sequences/pSNAP-tag_T7_2.fa
--ref_rep_cap  /mnt/c/Users/kpandey/'OneDrive - Cell and Gene Therapy Catapult'/Documents/Nanopore_AAV/sequences/PF421_pDG_v3_ver_e.fa
--ref_transgene_plasmid /mnt/c/Users/kpandey/'OneDrive - Cell and Gene Therapy Catapult'/Documents/Nanopore_AAV/sequences/PF1451_pGFPAnne_v3_ver_e_deletion_inserted.fa
--itr1_start 68
--itr1_end 194
--itr2_start 4322
--itr2_end 4448
-profile standard
--override_basecaller_cfg dna_r10.4.1_e8.2_400bps_sup@v5.0.0
```
````



