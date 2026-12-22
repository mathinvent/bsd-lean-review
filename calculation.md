# Calculation audit

1. For p = 5 the direct orbit has 8,294,400 points. For p = 37 and 41 there are 33,177,600 each. The combined count is 74,649,600. The independent raw scripts are ar5_direct.py and ar3741_direct.cpp. The shortened paths ar5.py and ar3741.py evaluate the abscissa orbit. Bad.lean recomputes the direct products, verifies the lines, modular powers, order and comparison. The direct comparison uses the seventh division polynomial and avoids using an abscissa residue alone as the norm witness.
2. For the eight good split primes the total count is 4,147,200 times 424, or 1,758,412,800 representative pairs. Python builds ray labels and bases. C++ recomputes the weighted ratio. Good.lean independently constructs labels, checks the order and eigenline data and computes these products with natural numbers. This implementation shares the mathematical orbit reduction. It does not independently establish the CM dictionary.
3. Wolfram.log records the independent Wolfram Language prime and order computations on the reported residues and expansion of the determinant identity. This checks the supplied numbers only.
4. In the formal record each certificate proves primality of the modulus and p, congruences and final order tests about explicit numerals. The order conclusion uses p prime and a nonidentity with p-th power one. The prime certificates do not quantify over the large product computations. No evaluator output has been turned into a Lean axiom. The standalone programs, including the tests of Teichmuller lifts and grouping, are computational evidence.
5. See checks/runs for the individual outputs, status and error streams. The record inspection also compares the remote hashes with the source files. Recompute using the commands in README.md. Published bounds, the imported arithmetic rank, canonical height asymptotics and enclosure validity remain external to those commands.

## Sprites commands

Use a directory with the pinned lean-toolchain in scope. Both source files were compiled from the copies whose hashes are recorded in remote-hashes.txt. The original runs used parallel processes and separate standard error, exit status and output files. An equivalent sequential replay is below.

```bash
lean -c Bad.c Bad.lean
leanc -O3 -DNDEBUG -o bad Bad.c
lean -c Good.c Good.lean
leanc -O3 -DNDEBUG -o good Good.c
for p in 5 37 41; do ./bad "$p"; done
for p in 13 17 29 53 61 73 89 97; do ./good "$p"; done
```

The separate proof check runs bash PaperAudit.sh from formal. The recorded clean project had no preexisting local module builds. It reused dependency packages. The archive includes a new-environment driver formal/rebuild.py and a stored-result audit formal/inspect.py.

All eleven standalone Sprites processes finished with exit status zero and empty error streams. Their logged outputs match the local calculations. The run at 97 returned modulus 35938229639822067601 and residue 21233492956300605683, with 97th power one. The clean aggregate returned 25 accepted statements. The 39 remote file hashes cover the input inventory, the three aggregate output files, both program sources and 33 process files.
