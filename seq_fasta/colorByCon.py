from collections import OrderedDict, defaultdict
import sys

ALIGNMENT_FILE = "3l0d.aln-clustal_num"
OUTPUT_PML = "3l0d_colors.pml"

REFERENCE_INDEX = 0
PDB_OFFSET = 21 # Auth sequence begins at 22
EXPECTED_NSEQ = 9
SELECTION_PREFIX = "3l0dA01 and "

def parse_clustal(path):
    seqs = OrderedDict()

    with open(path, "r", encoding="utf-8") as f:
        for raw_line in f:
            line = raw_line.rstrip("\n")
            stripped = line.strip()

            if not stripped:
                continue
            if stripped.upper().startswith("CLUSTAL"):
                continue

            if set(stripped) <= set("*:. "):
                continue

            parts = stripped.split()
            if len(parts) < 2:
                continue

            seq_id = parts[0]
            frag = parts[1]

            if not all(c.isalpha() or c == "-" for c in frag):
                continue

            if seq_id not in seqs:
                seqs[seq_id] = []
            seqs[seq_id].append(frag)

    seqs = OrderedDict((k, "".join(v)) for k, v in seqs.items())
    lengths = {len(v) for v in seqs.values()}
    return seqs


def conservation_score(n_identical, n_total):
    frac = n_identical / n_total

    if frac == 1.0:
        return 4
    elif frac >= 0.75:
        return 3
    elif frac >= 0.50:
        return 2
    elif frac >= 0.25:
        return 1
    else:
        return 0


def score_alignment(seqs, ref_index=0, pdb_offset=21):
    names = list(seqs.keys())

    ref_name = names[ref_index]
    ref_seq = seqs[ref_name]
    all_seqs = [seqs[name] for name in names]

    score_to_resi = defaultdict(list)

    ref_pos = 0

    for col in range(len(ref_seq)):
        ref_aa = ref_seq[col]

        if ref_aa == "-":
            continue

        ref_pos += 1
        pymol_resi = ref_pos - pdb_offset

        if pymol_resi <= 0:
            continue

        n_identical = sum(seq[col] == ref_aa for seq in all_seqs)
        score = conservation_score(n_identical, len(all_seqs))

        score_to_resi[score].append(pymol_resi)

    return ref_name, score_to_resi


def compress_ranges(numbers):
    if not numbers:
        return []

    nums = sorted(set(numbers))
    ranges = []
    start = prev = nums[0]

    for n in nums[1:]:
        if n == prev + 1:
            prev = n
        else:
            ranges.append((start, prev))
            start = prev = n

    ranges.append((start, prev))

    out = []
    for a, b in ranges:
        if a == b:
            out.append(str(a))
        else:
            out.append(f"{a}-{b}")
    return out


def write_pymol_colors(score_to_resi, out_path, selection_prefix=""):
    lines = []

    for score in range(5):
        residues = score_to_resi.get(score, [])
        if not residues:
            continue

        resi_expr = "+".join(compress_ranges(residues))
        selection = f"{selection_prefix}resi {resi_expr}".strip()
        lines.append(f"color s0{score}, {selection}")

    with open(out_path, "w", encoding="utf-8") as f:
        f.write("\n".join(lines) + "\n")

    return lines


def main():
    alignment_file = sys.argv[1] if len(sys.argv) > 1 else ALIGNMENT_FILE
    output_pml = sys.argv[2] if len(sys.argv) > 2 else OUTPUT_PML

    seqs = parse_clustal(alignment_file)
    ref_name, score_to_resi = score_alignment(
        seqs,
        ref_index=REFERENCE_INDEX,
        pdb_offset=PDB_OFFSET
    )

    lines = write_pymol_colors(
        score_to_resi,
        output_pml,
        selection_prefix=SELECTION_PREFIX
    )


if __name__ == "__main__":
    main()