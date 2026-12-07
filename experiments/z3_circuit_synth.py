import itertools
import time
from z3 import *

def synth_parity(n_inputs, num_gates):
    t0 = time.time()
    s = Solver()
    total_wires = n_inputs + num_gates
    inputs = list(itertools.product([False, True], repeat=n_inputs))

    # Gate type: 0 = AND, 1 = OR, 2 = NOT
    g_type = [Int(f"t_{g}") for g in range(num_gates)]
    g_in1 = [Int(f"in1_{g}") for g in range(num_gates)]
    g_in2 = [Int(f"in2_{g}") for g in range(num_gates)]

    for g in range(num_gates):
        s.add(g_type[g] >= 0, g_type[g] <= 2)
        s.add(g_in1[g] >= 0, g_in1[g] < n_inputs + g)
        s.add(g_in2[g] >= 0, g_in2[g] < n_inputs + g)

    # Wire values for each input row
    for row_idx, inp in enumerate(inputs):
        w = [Bool(f"w_{row_idx}_{k}") for k in range(total_wires)]
        for i in range(n_inputs):
            s.add(w[i] == inp[i])
        for g in range(num_gates):
            idx = n_inputs + g
            # Select input values
            v1 = Bool(f"v1_{row_idx}_{g}")
            v2 = Bool(f"v2_{row_idx}_{g}")
            for prev in range(n_inputs + g):
                s.add(Implies(g_in1[g] == prev, v1 == w[prev]))
                s.add(Implies(g_in2[g] == prev, v2 == w[prev]))
            s.add(Implies(g_type[g] == 0, w[idx] == And(v1, v2)))
            s.add(Implies(g_type[g] == 1, w[idx] == Or(v1, v2)))
            s.add(Implies(g_type[g] == 2, w[idx] == Not(v1)))

        target = (sum(1 for b in inp if b) % 2 == 1)
        s.add(w[total_wires - 1] == target)

    res = s.check()
    dt = time.time() - t0
    if res == sat:
        m = s.model()
        nots = sum(1 for g in range(num_gates) if m.evaluate(g_type[g]).as_long() == 2)
        print(f"[n={n_inputs}] SAT with {num_gates} gates (NOTs={nots}) in {dt:.2f}s")
        return True
    else:
        print(f"[n={n_inputs}] UNSAT with {num_gates} gates ({dt:.2f}s)")
        return False

if __name__ == "__main__":
    print("=== Z3 EXACT CIRCUIT SYNTHESIS ===")
    for k in range(4, 8):
        if synth_parity(3, k):
            break
    for k in range(7, 11):
        if synth_parity(4, k):
            break
