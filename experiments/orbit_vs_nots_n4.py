import itertools

N = 4
INPUTS = list(itertools.product([0, 1], repeat=N))
MASK = (1 << 16) - 1

def eval_to_int(vals):
    res = 0
    for i, v in enumerate(vals):
        if v:
            res |= (1 << i)
    return res

def is_symmetric(tt):
    """Check if truth table depends only on Hamming weight (fully S_4-invariant)."""
    by_weight = {}
    for i, inp in enumerate(INPUTS):
        w = sum(inp)
        bit = (tt >> i) & 1
        if w in by_weight and by_weight[w] != bit:
            return False
        by_weight[w] = bit
    return True

X_TT = [eval_to_int([inp[var] for inp in INPUTS]) for var in range(N)]
best_gates = {tt: 0 for tt in X_TT + [0, MASK]}
best_nots = {tt: 0 for tt in X_TT + [0, MASK]}
known = set(best_gates.keys())

for step in range(1, 5):
    new_items = []
    known_list = list(known)
    for tt in known_list:
        new_items.append(((~tt) & MASK, best_gates[tt] + 1, best_nots[tt] + 1))
    for i in range(len(known_list)):
        t1 = known_list[i]
        for j in range(i, len(known_list)):
            t2 = known_list[j]
            new_items.append((t1 & t2, max(best_gates[t1], best_gates[t2]) + 1, best_nots[t1] + best_nots[t2]))
            new_items.append((t1 | t2, max(best_gates[t1], best_gates[t2]) + 1, best_nots[t1] + best_nots[t2]))
    for tt, g, nc in new_items:
        if tt not in best_gates or g < best_gates[tt]:
            best_gates[tt] = g
        if tt not in best_nots or nc < best_nots[tt]:
            best_nots[tt] = nc
        known.add(tt)

sym_funcs = [tt for tt in known if is_symmetric(tt)]
asym_funcs = [tt for tt in known if not is_symmetric(tt)]

print(f"Reached {len(known)} functions (n=4, <=4 steps):")
print(f"  S_4-symmetric functions reached: {len(sym_funcs)} / 32 total symmetric")
print(f"  Asymmetric functions reached:    {len(asym_funcs)}")
if sym_funcs:
    avg_g_sym = sum(best_gates[t] for t in sym_funcs) / len(sym_funcs)
    avg_n_sym = sum(best_nots[t] for t in sym_funcs) / len(sym_funcs)
    print(f"  Symmetric  -> avg min_gates={avg_g_sym:.2f}, avg min_nots={avg_n_sym:.2f}")
if asym_funcs:
    avg_g_asym = sum(best_gates[t] for t in asym_funcs) / len(asym_funcs)
    avg_n_asym = sum(best_nots[t] for t in asym_funcs) / len(asym_funcs)
    print(f"  Asymmetric -> avg min_gates={avg_g_asym:.2f}, avg min_nots={avg_n_asym:.2f}")
