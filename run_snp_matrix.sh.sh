#!/bin/bash
#SBATCH --job-name=vsnp_matrix
#SBATCH --partition=batch
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=8gb
#SBATCH --time=00:30:00
#SBATCH --output=/scratch/nf26742/scratch/log.%j.out    # Standard output log
#SBATCH --error=/scratch/nf26742/scratch/log.%j.err     # Standard error log

#SBATCH --mail-type=END,FAIL          # Mail events (NONE, BEGIN, END, FAIL, ALL)
#SBATCH --mail-user=nf26742@uga.edu  # Where to send mail (change username@uga.edu to your email address)

cd $SLURM_SUBMIT_DIR
DATA=/scratch/nf26742/rerun_2025/step2_50883698/Mbovis-All
python3 calc_all_snps.py $DATA/Mbovis-All-2026-12-07_14-55-11.fasta $DATA/all_samples_snp_matrix.csv