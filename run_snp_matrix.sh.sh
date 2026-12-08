#!/bin/bash
#SBATCH --job-name=vsnp_matrix
#SBATCH --partition=batch
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=8gb
#SBATCH --time=00:30:00
#SBATCH --output=vsnp_matrix_%j.out
#SBATCH --error=vsnp_matrix_%j.err

cd $SLURM_SUBMIT_DIR
DATA=/scratch/nf26742/rerun_2025/step2_50883698
python3 calc_all_snps.py $DATA/Mbovis-All-2026-12-07_14-55-11.fasta $DATA/all_samples_snp_matrix.csv