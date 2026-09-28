# Annotated bibliography: one-sided approximation, Egyptian fraction algorithms, digital lines, and the neighbouring applications

Companion to [README.md](README.md). Grouped by what each source settles for us. Entries marked
**(bib)** were absent from `docs/papers/references.bib` on 2026-09-28; Bleicher 1972, Beck–Bleicher–Crowe,
Bleicher–Erdős 1976, Hančl–Turek, Richards, Debled-Rennesson–Reveillès and de Vieilleville–Lachaud were added
the same day (without DOIs or page numbers that could not be confirmed).

## 1. Semiconvergents and best one-sided approximation

- **Khinchin, *Continued Fractions*, §6, Thm. 15** (in bib). Every best approximation of the first
  kind is a convergent or an intermediate fraction.
- **Hančl, Turek, "One-sided Diophantine approximations", J. Phys. A 52 (2019) 045205**,
  [arXiv 1809.01013](https://arxiv.org/abs/1809.01013). **(bib)** Thm. 4.1: every best lower /
  upper approximation is a convergent or semiconvergent; the best approximations from below are
  exactly the semiconvergents below $\alpha$. The cleanest citation for R1.
- **Richards, "Continued Fractions Without Tears", Math. Magazine 54 (1981) 163–172**,
  [PDF](https://www.microsoft.com/en-us/research/wp-content/uploads/2016/10/cont-frac-wihtout-tears-richards-1.pdf).
  **(bib)** The slow Farey (mediant) algorithm enumerates all best left and right approximations;
  the fast CF algorithm the convergents. R2's interleaved pair is this algorithm.
- **Reutenauer, "On the Stern–Brocot expansion of real numbers", J. Théor. Nombres Bordeaux (2019)**,
  [PDF](https://jtnb.centre-mersenne.org/item/10.5802/jtnb.1104.pdf). Periodic left–right paths.
- **Graham, Knuth, Patashnik, *Concrete Mathematics* §4.5** (in bib). Stern–Brocot tree.
- **"Diversity and Semiconvergents in Pythagorean Tuning", Axioms 14 (2025) 471**,
  [DOI](https://doi.org/10.3390/axioms14060471). Works explicitly with semiconvergents as best
  one-sided approximations; a recent applied source for the terminology.

## 2. Egyptian fraction algorithms and bounds

- **Beck, Bleicher, Crowe, *Excursions into Mathematics* (1968)** and
  **Bleicher, "A new algorithm for the expansion of Egyptian fractions", J. Number Theory 4 (1972) 342–382.**
  **(bib)** The Farey-series method (unit fractions as gaps between Farey neighbours) and a grouped
  CF method. Direct ancestor of the telescoping tuples. Note: MathWorld and Eppstein's notebook
  mis-title the paper "…expansion of Continued Fractions".
- **Bleicher, Erdős, "Denominators of Egyptian fractions", J. Number Theory 8 (1976) 157–168**,
  [PDF](https://renyi.hu/~p_erdos/1976-09.pdf); **part II, Illinois J. Math. 20 (1976) 598–613.**
  **(bib)** Records the bounds: Farey method $k<a$ terms, $n_k<b(b-1)$; CF method
  $k<\min\{a,\,2(\ln b)^2/\ln\ln b\}$; $D(b)<Kb(\ln b)^3$.
- **Vose, "Egyptian fractions", Bull. LMS 17 (1985) 21–24**,
  [DOI](https://doi.org/10.1112/blms/17.1.21). **(bib)** $O(\sqrt{\log b})$ terms.
- **Tenenbaum, Yokota, "Length and denominators of Egyptian fractions III", J. Number Theory 35 (1990) 150–156**,
  [PDF](http://tenenb.perso.math.cnrs.fr/PPP/Egyptian.pdf). **(bib)** $(1+o(1))\log N/\log\log N$
  terms with denominators $\le 4N\log^2N\log\log N$, essentially optimal.
- **Eppstein, "Ten algorithms for Egyptian fractions" (1995)**,
  [page](https://ics.uci.edu/~eppstein/numth/egypt/) (in bib). The comparison table of methods.
- **Bloom, Elsholtz, "Egyptian fractions", Nieuw Archief (2022)**,
  [PDF](https://www.math.tugraz.at/~elsholtz/WWW/papers/bloom-elsholtz-naw5-2022-23-4-237.pdf). **(bib)**
  Current survey. **Graham, "Paul Erdős and Egyptian fractions" (2013)**,
  [PDF](https://mathweb.ucsd.edu/~ronspubs/13_03_Egyptian.pdf).

## 3. Best underapproximation (the nearest active thread)

- **Nathanson, "Underapproximation by Egyptian fractions", J. Number Theory 242 (2023) 208–234**,
  [arXiv 2202.00191](https://arxiv.org/pdf/2202.00191). Poses the Erdős–Graham eventually-greedy
  problem in modern form.
- **Chu, Indag. Math. 35 (2024) 350–375** (two-term threshold).
- **Kovač, "On eventually greedy best underapproximations by Egyptian fractions", J. Number Theory 268 (2025) 39–48**,
  [arXiv 2406.07218](https://arxiv.org/abs/2406.07218). The eventually-greedy property fails for
  almost every real.
- **Kovač, Tang, "Eventually greedy best Egyptian underapproximations of rational numbers via optimal control" (2026)**,
  [arXiv 2607.28387](https://arxiv.org/abs/2607.28387). Every rational is eventually greedy, with
  or without distinct denominators. [Erdős Problem 206](https://www.erdosproblems.com/latex/206).
- Distinction from R1: these optimise over all $k$-term sums below $x$; the walk enumerates best
  single fractions below $x$.

## 4. Irrationality of unit-fraction series

- **Erdős, Straus, "On the irrationality of certain Ahmes series", J. Indian Math. Soc. 27 (1964)**;
  **Pacific J. Math. 55 (1974) 85–92.**
- **Badea, "A theorem on irrationality of infinite series and applications", Acta Arith. 63 (1993) 313–323**,
  [EuDML](https://eudml.org/doc/206523). Criterion $a_{n+1}\ge a_n^2-a_n+1$.
- **Hančl, Tijdeman, "On the irrationality of Cantor and Ahmes series", Publ. Math. Debrecen 65 (2004)**,
  [RG](https://www.researchgate.net/publication/299160260_On_the_irrationality_of_Cantor_and_Ahmes_series).
- **Erdős, Rényi, Szüsz, "On Engel's and Sylvester's series" (1958).**
- All require at least doubly-exponential growth; the unrolled walk (denominators $q_{2k-2}q_{2k}$
  scale) is outside their scope.

## 5. Digital straight lines (the strong application, R3)

- **Debled-Rennesson, Reveillès, "A linear algorithm for segmentation of digital curves", IJPRAI 9(6) (1995).**
  **(bib)** Incremental DSS recognition through upper/lower leaning points; the algorithm in
  `leaning-vs-ballot.py`.
- **de Vieilleville, Lachaud, "Revisiting digital straight segment recognition", DGCI 2006**,
  [arXiv 0906.2351](https://arxiv.org/abs/0906.2351). **(bib)** Slope evolution of the recogniser
  = moves in the Stern–Brocot tree.
- **Said, Lachaud, "Two efficient algorithms for computing the characteristics of a subsegment of a digital straight line", DAM (2012)**,
  [link](https://www.sciencedirect.com/science/article/pii/S0166218X12003381); **Sivignon et al., DAM (2014)**,
  [link](https://www.sciencedirect.com/science/article/pii/S0166218X14001905) (Farey fan, logarithmic time).
  Relevant to the open item on $q_\mp(\alpha,\varepsilon)$.
- **Bruckstein, "Self-similarity properties of digitized straight lines", Contemp. Math. 119 (1991).**
- **Uscka-Wehlou, *Digital lines, Sturmian words, and continued fractions* (thesis)**,
  [PDF](https://www.wehlou.com/hania/files/uu/THESIS_DEFINITIVE.pdf).
- **Berstel, Lauve, Reutenauer, Saliola, *Combinatorics on Words: Christoffel Words and Repetitions in Words*, CRM (2008).**
  Christoffel tree = Stern–Brocot tree. (Lothaire 2002 is in bib and already cited by the
  Beatty-ballot paper for mechanical words.)
- **DGtal** [ArithmeticalDSS module](https://www.dgtal.org/doc/stable/moduleArithDSSReco.html): reference implementation.

## 6. Bresenham, calendars, tuning

- **Harris, Reingold, "Line drawing, leap years, and Euclid", ACM Computing Surveys 36 (2004)**,
  [DOI](https://dl.acm.org/doi/abs/10.1145/1013208.1013211). Leap-year patterns generalise
  Bresenham; both are Euclid.
- **Shallit, "Pierce expansions and rules for the determination of leap years" (1994)**; **Troesch, "Droites discrètes et calendriers" (1998)**; **Rasof, "Continued fractions and 'leap' years", Math. Teacher 63 (1970).**
- **Grabovsky, "Modern calendar and continued fractions"**,
  [PDF](https://faculty.cst.temple.edu/~yury/calendar/calendar.pdf): $97/400$ is a semiconvergent
  chosen for a round cycle, not a convergent; **Cook, "Calendars and continued fractions"**,
  [post](https://www.johndcook.com/blog/2018/05/30/calendars-and-continued-fractions/): the
  Metonic $7/19$.
- **Bresenham, IBM Systems J. 4 (1965) 25–30.**

## 7. Scheduling (weak fit)

- **Holte, Mok, Rosier, Tulchinsky, Varvel, "The pinwheel: a real-time scheduling problem", HICSS 1989.**
- **Chan, Chin (1993)**, the $5/6$ conjecture; **Fishburn, Lagarias, "Pinwheel scheduling: achievable densities", Algorithmica (2002).**
- **Kawamura, "Proof of the density threshold conjecture for pinwheel scheduling", STOC 2024; PNAS 123 (2026)**,
  [arXiv 2606.27104](https://arxiv.org/abs/2606.27104).
- **Bar-Noy, Ladner, "Windows scheduling problems for broadcast systems", SIAM J. Comput. 32 (2003) 1091–1113**;
  **Bar-Noy, Ladner, Tamir, "Windows scheduling as a restricted version of bin packing", ACM TALG 3 (2007)**,
  [PDF](https://cs.idc.ac.il/~tami/Papers/WSasBP_TALG.pdf) — "unit-fractions bin packing".

## BibTeX for the entries most likely to be cited

```bibtex
@article{Bleicher1972,
  author  = {Bleicher, Michael N.},
  title   = {A new algorithm for the expansion of {E}gyptian fractions},
  journal = {Journal of Number Theory},
  volume  = {4},
  pages   = {342--382},
  year    = {1972}
}
@article{BleicherErdos1976,
  author  = {Bleicher, Michael N. and Erd{\H o}s, Paul},
  title   = {Denominators of {E}gyptian fractions},
  journal = {Journal of Number Theory},
  volume  = {8},
  pages   = {157--168},
  year    = {1976}
}
@article{Vose1985,
  author  = {Vose, Michael D.},
  title   = {Egyptian fractions},
  journal = {Bulletin of the London Mathematical Society},
  volume  = {17},
  pages   = {21--24},
  year    = {1985},
  doi     = {10.1112/blms/17.1.21}
}
@article{TenenbaumYokota1990,
  author  = {Tenenbaum, G{\'e}rald and Yokota, Hisashi},
  title   = {Length and denominators of {E}gyptian fractions, {III}},
  journal = {Journal of Number Theory},
  volume  = {35},
  pages   = {150--156},
  year    = {1990}
}
@article{HanclTurek2019,
  author  = {Han{\v c}l, Jaroslav and Turek, Ond{\v r}ej},
  title   = {One-sided {D}iophantine approximations},
  journal = {Journal of Physics A: Mathematical and Theoretical},
  volume  = {52},
  pages   = {045205},
  year    = {2019}
}
@article{Richards1981,
  author  = {Richards, Ian},
  title   = {Continued fractions without tears},
  journal = {Mathematics Magazine},
  volume  = {54},
  number  = {4},
  pages   = {163--172},
  year    = {1981}
}
@article{DebledReveilles1995,
  author  = {Debled-Rennesson, Isabelle and Reveill{\`e}s, Jean-Pierre},
  title   = {A linear algorithm for segmentation of digital curves},
  journal = {International Journal of Pattern Recognition and Artificial Intelligence},
  volume  = {9},
  number  = {6},
  year    = {1995}
}
@inproceedings{deVieillevilleLachaud2006,
  author    = {de Vieilleville, Fran{\c c}ois and Lachaud, Jacques-Olivier},
  title     = {Revisiting digital straight segment recognition},
  booktitle = {Discrete Geometry for Computer Imagery (DGCI 2006)},
  series    = {LNCS},
  volume    = {4245},
  year      = {2006}
}
@article{HarrisReingold2004,
  author  = {Harris, Mitchell A. and Reingold, Edward M.},
  title   = {Line drawing, leap years, and {E}uclid},
  journal = {ACM Computing Surveys},
  volume  = {36},
  number  = {1},
  year    = {2004}
}
@article{Nathanson2023,
  author  = {Nathanson, Melvyn B.},
  title   = {Underapproximation by {E}gyptian fractions},
  journal = {Journal of Number Theory},
  volume  = {242},
  pages   = {208--234},
  year    = {2023}
}
```
