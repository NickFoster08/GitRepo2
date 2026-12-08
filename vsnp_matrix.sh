cat << 'EOF' > run_snp_matrix.sh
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
python3 calc_all_snps.py
EOF