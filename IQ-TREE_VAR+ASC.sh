#!/bin/bash
#SBATCH --job-name=Vsnp_ASC_IQTREE_EUR_AFR_BOVIS     # Job name
#SBATCH --partition=batch   # Partition (queue) name
#SBATCH --ntasks=1                  # Run on a single CPU
#SBATCH --cpus-per-task=8     #number of cores per task
#SBATCH --mem=80gb                  # Job memory request
#SBATCH --time=01-00:00:00           # Time limit hrs:min:sec
#SBATCH --output=/scratch/nf26742/scratch/log.%j.out    # Standard output log
#SBATCH --error=/scratch/nf26742/scratch/log.%j.err     # Standard error log

#SBATCH --mail-type=END,FAIL          # Mail events (NONE, BEGIN, END, FAIL, ALL)
#SBATCH --mail-user=nf26742@uga.edu  # Where to send mail (change username@uga.edu to your email address)

set -e

OUTDIR=/scratch/nf26742/rerun_2025/step2_50944996/IQ_Tree

# Make sure the output directory exists
mkdir -p $OUTDIR

# Move to the folder containing the alignment
cd /scratch/nf26742/rerun_2025/step2_50944996/Mbovis-All

# Check that the cleaned alignment exists
if [ ! -f Mbovis-All-2026-12-10_13-26-15_CLEANED.fasta ]; then
    echo "Error: aln not found in this folder"
    exit 1
fi

# Load IQ-TREE module
module load IQ-TREE/3.0.1-gompi-2024a

# Run IQ-TREE with outputs going into the clean folder
iqtree3 \
  -s Mbovis-All-2026-12-10_13-26-15_CLEANED.fasta \
  -m MFP+ASC \
  -nt 8 \
  -pre "$OUTDIR/iqtree_ASC_vSNP" \
  -redo || {
    echo "ModelFinder failed, falling back to GTR+ASC+G4" >&2
    iqtree3 \
      -s Mbovis-All-2026-12-10_13-26-15_CLEANED.fasta \
      -m GTR+ASC+G4 \
      -B 1000 --bnni \
      -nt 8 \
      -pre "$OUTDIR/vSNP_Treemmer_ASC" \
      -redo
}


