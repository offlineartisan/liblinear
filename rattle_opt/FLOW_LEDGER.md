# PCG direction update

The BSD-3-Clause project license covers newton.cpp. No separate license, contribution guide, PR template, AI or issue-first rule found. The wheel workflow is unchanged. Open PR titles showed no competing PCG change. Target master, bundled BLAS. The PCG solver allocates separate d and z arrays. Consumers linking other BLAS libraries or enabling FMA contraction may see different rounding. No cross-platform equivalence claim.

Run scripts/check.sh from the proof branch after fetching perf/pcg-direction and setting RATTLE_DSP. Compare with the same source tree minus rattle_opt. The independent Rattle function uses separate input and output buffers. It proves the lane expression only. The bench uses a diagonal quadratic with entries cycling from 1 to 31 and a unit preconditioner. Make, ASan and UBSan, three heart_scale models and predictions, and the diagonal objective checks passed on Linux x86-64 with GCC 16.2.1 and the default bundled BLAS.
