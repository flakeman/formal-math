use std::collections::HashSet;
use std::time::Instant;

fn beam_search_n5(name: &str, target: u32, beam_width: usize, max_steps: usize) {
    let t0 = Instant::now();
    let mut pool: Vec<(u32, usize, usize)> = Vec::new(); // (tt, gates, nots)
    let mut seen: HashSet<u32> = HashSet::new();

    for var in 0..5 {
        let mut tt: u32 = 0;
        for i in 0..32 {
            if (i >> var) & 1 == 1 { tt |= 1 << i; }
        }
        pool.push((tt, 0, 0));
        seen.insert(tt);
    }
    pool.push((0, 0, 0));
    pool.push((u32::MAX, 0, 0));
    seen.insert(0);
    seen.insert(u32::MAX);

    for step in 1..=max_steps {
        let mut candidates: Vec<(u32, usize, usize)> = Vec::new();
        for &(tt, g, n) in &pool {
            let ntt = !tt;
            if ntt == target {
                println!("[n=5] {:10} FOUND at step {}: min_gates={}, min_nots={} ({:.2?})",
                    name, step, g + 1, n + 1, t0.elapsed());
                return;
            }
            if seen.insert(ntt) {
                candidates.push((ntt, g + 1, n + 1));
            }
        }
        let len = pool.len();
        for i in 0..len {
            let (t1, g1, n1) = pool[i];
            for j in i..len {
                let (t2, g2, n2) = pool[j];
                let g = g1.max(g2) + 1;
                let n = n1 + n2;
                for out in [t1 & t2, t1 | t2] {
                    if out == target {
                        println!("[n=5] {:10} FOUND at step {}: min_gates={}, min_nots={} ({:.2?})",
                            name, step, g, n, t0.elapsed());
                        return;
                    }
                    if seen.insert(out) {
                        candidates.push((out, g, n));
                    }
                }
            }
        }
        // Keep top `beam_width` closest to target by Hamming distance
        // Structural scoring: balance (|popcount - 32|) + Hamming distance + gate depth
        candidates.sort_by_key(|&(tt, g, _)| {
            let bal = (tt.count_ones() as i32 - 32).abs() as u32;
            let dist = (tt ^ target).count_ones();
            bal * 2 + dist + (g as u32)
        });
        candidates.truncate(beam_width);
        pool.extend(candidates);
        if pool.len() > beam_width * 2 {
            pool.sort_by_key(|&(tt, g, _)| {
                let bal = (tt.count_ones() as i32 - 32).abs() as u32;
                let dist = (tt ^ target).count_ones();
                bal * 2 + dist + (g as u32)
            });
            pool.truncate(beam_width);
        }
    }
    let best_dist = pool.iter().map(|&(tt, _, _)| (tt ^ target).count_ones()).min().unwrap_or(32);
    println!("[n=5] {:10} NOT FOUND in {} steps (closest Hamming dist = {}/32, {:.2?})",
        name, max_steps, best_dist, t0.elapsed());
}

fn beam_search_n6(name: &str, target: u64, beam_width: usize, max_steps: usize) {
    let t0 = Instant::now();
    let mut pool: Vec<(u64, usize, usize)> = Vec::new();
    let mut seen: HashSet<u64> = HashSet::new();

    for var in 0..6 {
        let mut tt: u64 = 0;
        for i in 0..64 {
            if (i >> var) & 1 == 1 { tt |= 1 << i; }
        }
        pool.push((tt, 0, 0));
        seen.insert(tt);
    }
    pool.push((0, 0, 0));
    pool.push((u64::MAX, 0, 0));
    seen.insert(0);
    seen.insert(u64::MAX);

    for step in 1..=max_steps {
        let mut candidates: Vec<(u64, usize, usize)> = Vec::new();
        for &(tt, g, n) in &pool {
            let ntt = !tt;
            if ntt == target {
                println!("[n=6] {:10} FOUND at step {}: min_gates={}, min_nots={} ({:.2?})",
                    name, step, g + 1, n + 1, t0.elapsed());
                return;
            }
            if seen.insert(ntt) {
                candidates.push((ntt, g + 1, n + 1));
            }
        }
        let len = pool.len();
        for i in 0..len {
            let (t1, g1, n1) = pool[i];
            for j in i..len {
                let (t2, g2, n2) = pool[j];
                let g = g1.max(g2) + 1;
                let n = n1 + n2;
                for out in [t1 & t2, t1 | t2] {
                    if out == target {
                        println!("[n=6] {:10} FOUND at step {}: min_gates={}, min_nots={} ({:.2?})",
                            name, step, g, n, t0.elapsed());
                        return;
                    }
                    if seen.insert(out) {
                        candidates.push((out, g, n));
                    }
                }
            }
        }
        // Structural scoring: balance (|popcount - 32|) + Hamming distance + gate depth
        candidates.sort_by_key(|&(tt, g, _)| {
            let bal = (tt.count_ones() as i32 - 32).abs() as u32;
            let dist = (tt ^ target).count_ones();
            bal * 2 + dist + (g as u32)
        });
        candidates.truncate(beam_width);
        pool.extend(candidates);
        if pool.len() > beam_width * 2 {
            pool.sort_by_key(|&(tt, g, _)| {
                let bal = (tt.count_ones() as i32 - 32).abs() as u32;
                let dist = (tt ^ target).count_ones();
                bal * 2 + dist + (g as u32)
            });
            pool.truncate(beam_width);
        }
    }
    let best_dist = pool.iter().map(|&(tt, _, _)| (tt ^ target).count_ones()).min().unwrap_or(64);
    println!("[n=6] {:10} NOT FOUND in {} steps (closest Hamming dist = {}/64, {:.2?})",
        name, max_steps, best_dist, t0.elapsed());
}

fn main() {
    let mut parity_5: u32 = 0;
    let mut maj_5: u32 = 0;
    for i in 0..32u32 {
        let pop = i.count_ones();
        if pop % 2 == 1 { parity_5 |= 1 << i; }
        if pop >= 3 { maj_5 |= 1 << i; }
    }

    let mut parity_6: u64 = 0;
    let mut maj_6: u64 = 0;
    for i in 0..64u64 {
        let pop = i.count_ones();
        if pop % 2 == 1 { parity_6 |= 1 << i; }
        if pop >= 4 { maj_6 |= 1 << i; }
    }

    println!("=== BEAM SEARCH + SYMMETRY (width=2500, <15 MB RAM) ===");
    beam_search_n5("MAJ_5", maj_5, 2500, 10);
    beam_search_n5("PARITY_5", parity_5, 2500, 10);
    beam_search_n6("MAJ_6", maj_6, 2500, 10);
    beam_search_n6("PARITY_6", parity_6, 2500, 14);
}
