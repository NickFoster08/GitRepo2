cat << 'EOF' > calc_all_snps.py
#!/usr/bin/env python3
import numpy as np

FASTA_FILE = "/scratch/nf26742/rerun_2025/step2_50883698/Mbovis-All/Mbovis-All-2026-12-07_14-55-11.fasta "
OUTPUT_CSV = "all_samples_snp_matrix.csv"
CHUNK_SIZE = 500

def load_fasta(path):
    names, seqs, chunks = [], [], []
    with open(path, "r") as f:
        for line in f:
            line = line.strip()
            if not line:
                continue
            if line.startswith(">"):
                if names:
                    seqs.append("".join(chunks).upper())
                names.append(line[1:].split()[0])
                chunks = []
            else:
                chunks.append(line)
        if names:
            seqs.append("".join(chunks).upper())
    arr = np.array([np.frombuffer(s.encode("ascii"), dtype=np.uint8) for s in seqs])
    return names, arr

names, seq_mat = load_fasta(FASTA_FILE)
n, length = seq_mat.shape
print(f"Loaded {n} samples x {length} variable sites.")

valid = (seq_mat == 65) | (seq_mat == 67) | (seq_mat == 71) | (seq_mat == 84)
dist_matrix = np.zeros((n, n), dtype=np.int32)

for start in range(0, n, CHUNK_SIZE):
    end = min(start + CHUNK_SIZE, n)
    diffs = ((seq_mat[start:end, None, :] != seq_mat[None, start:n, :]) & valid[start:end, None, :] & valid[None, start:n, :]).sum(axis=2, dtype=np.int32)
    dist_matrix[start:end, start:n] = diffs
    dist_matrix[start:n, start:end] = diffs.T
    print(f"Processed {end}/{n} samples...")

iu = np.triu_indices(n, k=1)
upper_vals = dist_matrix[iu]
print(f"Min pairwise SNPs:    {upper_vals.min()}")
print(f"Median pairwise SNPs: {int(np.median(upper_vals))}")
print(f"Max pairwise SNPs:    {upper_vals.max()}")

with open(OUTPUT_CSV, "w") as f:
    f.write("Sample," + ",".join(names) + "\n")
    for name, row in zip(names, dist_matrix):
        f.write(name + "," + ",".join(map(str, row)) + "\n")
print("Done.")
EOF