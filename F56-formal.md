# F56 Lean record

Verified on the Sprites machine bsd-f27-lean-check in /home/sprite/bsd-f56/F56/formal with Lean 4.37.1. The project pins the library revision in lake-manifest.json. In the extracted formal directory, check the inputs with `sha256sum -c sources.sha256`. With the pinned dependencies and Mathlib cache available, use `bash run.sh` on a copy. The command regenerates the logs. Check its exit status.

* Threshold.lean contains ten results on finite sums, a cardinality criterion with a stated growth dichotomy, propagation, and numerical inequalities. The dichotomy, the Selmer interpretation, duality and the parity theorem require separate proofs.
* Orders.lean checks weighted summation given the fiber identities, the triangle estimate, an exhaustion argument with a uniform upper bound and a separation hypothesis, and a scalar identity for the two-level estimator. The separation for the full set is an input. This file does not prove analytic rigidity.
* Moments.lean provides definitions. RowsA56 through RowsC56 prove two facts for each of twelve primes. They evaluate moments of supplied modular vectors and check the supplied determinant congruences. They do not identify a vector with an analytic integral or prove descent.

Combined.lean asks for all dependencies. tools/isolate.py independently applies every named result to its recorded expected type in a new Lean invocation with warnings as errors. The two main expected statements were written separately. Other types transcribed from the declarations are regression checks. See separate.jsonl for results and total.log for the combined output. All 38 passed. The 24 row checks have empty axiom lists. The permitted foundations for the rest are propext, Classical.choice and Quot.sound. A first isolated run flagged unused proof binder names. Prefixing those binders with underscores in expected types removed the warnings without changing propositions. The recorded rerun passed.

This is selective formal verification. There is no formal theorem of full BSD in this project. The limiting arguments in Steps 11–15, the determinant construction itself and the prime transform in Steps 18–19 are on paper.
