import itertools

N = 4
INPUTS = list(itertools.product([0, 1], repeat=N))  # 16 tuples
MASK = (1 << 16) - 1

def eval_to_int(vals):
    res = 0
    for i, v in enumerate(vals):
        if v:
            res |= (1 << i)
    return res

X_TT = [eval_to_int([inp[var] for inp in INPUTS]) for var in range(N)]

PARITY_4 = eval_to_int([sum(inp) % 2 for inp in INPUTS])
MAJ_4 = eval_to_int([1 if sum(inp) >= 3 else 0 for inp in INPUTS])
EXACT_TWO_4 = eval_to_int([1 if sum(inp) == 2 else 0 for inp in INPUTS])
NAE_4 = eval_to_int([0 if (sum(inp) == 0 or sum(inp) == 4) else 1 for inp in INPUTS])

best_gates = {}
best_nots = {}

for tt in X_TT + [0, MASK]:
    best_gates[tt] = 0
    best_nots[tt] = 0

known = set(best_gates.keys())

# Expand up to 4 steps (fast enough for n=4, tracks first-seen bounds)
for step in range(1, 5):
    new_items = []
    known_list = list(known)
    for tt in known_list:
        new_items.append(((~tt) & MASK, best_gates[tt] + 1, best_nots[tt] + 1))
    for i in range(len(known_list)):
        t1 = known_list[i]
        for j in range(i, len(known_list)):
            t2 = known_list[j]
            g = max(best_gates[t1], best_gates[t2]) + 1
            nc = best_nots[t1] + best_nots[t2]
            new_items.append((t1 & t2, g, nc))
            new_items.append((t1 | t2, g, nc))
    for tt, g, nc in new_items:
        if tt not in best_gates or g < best_gates[tt]:
            best_gates[tt] = g
        if tt not in best_nots or nc < best_nots[tt]:
            best_nots[tt] = nc
        known.add(tt)
    print(f"Step {step}: reached {len(known)} / 65536 functions")

print("\n--- KEY FUNCTIONS COMPARISON (n=4) ---")
targets = [
    ("MAJ_4 (monotone >=3)", MAJ_4),
    ("NAE_4 (Not-All-Equal SAT)", NAE_4),
    ("EXACT_TWO_4 (2-of-4)", EXACT_TWO_4),
    ("PARITY_4 (4-XOR)", PARITY_4),
]

for name, tt in targets:
    if tt in known:
        print(f"{name:28s} | min_gates={best_gates[tt]} | min_nots={best_nots[tt]}")
    else:
        print(f"{name:28s} | NOT REACHED in 4 steps (> 4 gates)")
