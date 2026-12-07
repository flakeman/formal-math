import itertools
from collections import deque

# All 8 inputs for n = 3: (x0, x1, x2) in {0, 1}^3
N = 3
INPUTS = list(itertools.product([0, 1], repeat=N))  # 8 tuples

def eval_to_int(vals):
    """Encode 8-bit truth table as integer 0..255."""
    res = 0
    for i, v in enumerate(vals):
        if v:
            res |= (1 << i)
    return res

# Base input truth tables
X_TT = []
for var in range(N):
    X_TT.append(eval_to_int([inp[var] for inp in INPUTS]))

# Target functions
PARITY_3 = eval_to_int([sum(inp) % 2 for inp in INPUTS])
MAJ_3 = eval_to_int([1 if sum(inp) >= 2 else 0 for inp in INPUTS])
EXACT_ONE_3 = eval_to_int([1 if sum(inp) == 1 else 0 for inp in INPUTS])
NAE_3 = eval_to_int([0 if (sum(inp) == 0 or sum(inp) == 3) else 1 for inp in INPUTS])

MASK = (1 << 8) - 1

# BFS over DAGs by gate count (0..6)
# State: tuple of (tt, not_count, not_depth)
# We track for each truth table: min_gates, min_nots, min_not_depth
best_gates = {}
best_nots = {}
best_not_depth = {}

# Initial wires (inputs + constants)
init_wires = []
for tt in X_TT:
    init_wires.append((tt, 0, 0))
init_wires.append((0, 0, 0))
init_wires.append((MASK, 0, 0))

for tt, nc, nd in init_wires:
    if tt not in best_gates:
        best_gates[tt] = 0
        best_nots[tt] = 0
        best_not_depth[tt] = 0

# Iterative deepening / BFS up to 5 gates
# Maintain reachable sets of truth tables with 0, 1, 2, ... gates
# For speed on n=3, we track (tt -> (min_gates, min_nots, min_not_depth))
# and expand pairwise from known truth tables
known = set(best_gates.keys())

for step in range(1, 6):
    new_items = []
    known_list = list(known)
    # Unary NOT
    for tt in known_list:
        ntt = (~tt) & MASK
        g = best_gates[tt] + 1
        nc = best_nots[tt] + 1
        nd = best_not_depth[tt] + 1
        new_items.append((ntt, g, nc, nd))
    # Binary AND / OR
    for i in range(len(known_list)):
        t1 = known_list[i]
        for j in range(i, len(known_list)):
            t2 = known_list[j]
            g = max(best_gates[t1], best_gates[t2]) + 1
            nc = best_nots[t1] + best_nots[t2]
            nd = max(best_not_depth[t1], best_not_depth[t2])
            new_items.append((t1 & t2, g, nc, nd))
            new_items.append((t1 | t2, g, nc, nd))
    for tt, g, nc, nd in new_items:
        if tt not in best_gates or g < best_gates[tt]:
            best_gates[tt] = g
        if tt not in best_nots or nc < best_nots[tt]:
            best_nots[tt] = nc
        if tt not in best_not_depth or nd < best_not_depth[tt]:
            best_not_depth[tt] = nd
        known.add(tt)

print(f"Total 3-variable boolean functions reached (out of 256): {len(known)}")
print("\n--- KEY FUNCTIONS COMPARISON (n=3) ---")
targets = [
    ("MAJ_3 (monotone)", MAJ_3),
    ("EXACT_ONE_3 (1-in-3 SAT)", EXACT_ONE_3),
    ("NAE_3 (Not-All-Equal SAT)", NAE_3),
    ("PARITY_3 (3-XOR)", PARITY_3),
]

for name, tt in targets:
    if tt in known:
        print(f"{name:28s} | min_gates={best_gates[tt]} | min_nots={best_nots[tt]} | min_not_depth={best_not_depth[tt]}")
    else:
        print(f"{name:28s} | NOT REACHED in 5 steps")

# Distribution of min_not_depth across all reached functions
depth_dist = {}
for tt in known:
    d = best_not_depth[tt]
    depth_dist[d] = depth_dist.get(d, 0) + 1

print("\n--- DISTRIBUTION BY MIN_NOT_DEPTH ---")
for d in sorted(depth_dist):
    print(f"not_depth = {d}: {depth_dist[d]} functions")
