#!/usr/bin/env python3
import sys
import numpy as np

fasta, out = sys.argv[1], sys.argv[2]
names, seqs = [], []
with open(fasta) as f:
    for line in f:
        line = line.strip()
        if line.startswith(">"):
            names.append(line[1:].split()[0])
            seqs.append([])
        elif line:
            seqs[-1].append(line.upper())
seqs = ["".join(s) for s in seqs]
if len({len(s) for s in seqs}) != 1:
    sys.exit("Sequences differ in length; this is not an alignment.")
mat = np.array([np.frombuffer(s.encode(), dtype=np.uint8) for s in seqs])
n, length = mat.shape
print(f"Loaded {n} samples x {length} sites", flush=True)

# distance = sites where both are A/C/G/T, minus sites where they match
both = np.zeros((n, n))
same = np.zeros((n, n))
for start in range(0, length, 2000):
    block = mat[:, start:start + 2000]
    valid = np.zeros(block.shape, dtype=np.float32)
    for base in b"ACGT":
        x = (block == base).astype(np.float32)
        same += x @ x.T
        valid += x
    both += valid @ valid.T
dist = np.rint(both - same).astype(np.int64)

with open(out, "w") as f:
    f.write("Sample," + ",".join(names) + "\n")
    for name, row in zip(names, dist):
        f.write(name + "," + ",".join(map(str, row)) + "\n")
print("Done")