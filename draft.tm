<TeXmacs|1.99.5>

<style|generic>

<\body>
  <section*|Outline>

  <strong|Main>

  <\enumerate>
    <item><strong|Introduction>

    Dimension reduction in elasticity. Engineering considerations. Recent
    developments. Further domains of interest (homogenization, etc.).
    <strong|Q:> inclusion of thermal stresses?

    <item><strong|Hierarchy of multilayer plate models>

    Previous work (plates, shells, Bernd...). Previous conditions, growth,
    etc. My setting. Theorems. Use <tt|Step3.tm>.

    <item><strong|Characterisations of minimisers>

    Results for the extremal regimes. Conjectured behaviour for the
    interpolating vk theory. \ Expand last section of <tt|Step3.tm>.

    <item><strong|Numerical method>

    Discussion on conforming/non-conforming methods. Discretisation à la
    Bartels 2016. Gamma convergence? Can locking be an issue?<\footnote>
      A. Quaglino, \P<em|Membrane locking in discrete shell theories>\Q,
      Doctoral dissertation, Georg-August-Universität Göttingen, Göttingen,
      2012.
    </footnote> Proof that it isn't?

    <item><strong|Explorations around the critical parameter> (?)

    Uniqueness of minimisers in certain regimes, etc. Use <tt|Step2.tm>.
    Include numerical explorations (\PCritical points are global for
    <math|\<theta\>\<ll\>1>\Q)
  </enumerate>

  <strong|Appendices>

  <\enumerate>
    <item><strong|General results>

    Generalities about matrices and quadratic forms. Gamma convergence and
    \Pstandard\Q procedure in the calculus of variations. Collect stuff from
    <tt|vk-log.tm>.

    <item><strong|Review of the FEM and its implementation> (?)

    Reuse hermite.tm. Read FEM-implent.pdf (Vit Dolejsi), Brenner, Bartels
    2015. See \PMembrane locking in discrete shell theories\Q In particular
    the \P1D warmup\Q and <em|the discussion on DKT in p.47>. Methods for von
    Kármán equations other than energy minimisation.<\footnote>
      \P<em|A Nonconforming Finite Element Approximation for the von Karman
      Equations>\Q, Mallik and Nataraj: Using non-conforming Morley elements.
      See Intro for references, in particular, \PF. Brezzi, Finite element
      approximations of the von Kármán equations\Q
    </footnote>,<\footnote>
      See also: \P<em|Conforming finite element methods for the von Kármán
      equations>\Q, G. Mallik and N. Nataraj. <math|L<rsup|2>> and
      <math|H<rsup|1>> bounds, Bogner-Fox-Schmit <math|Q<rsup|1>> element,
      with detais of implementation, etc.
    </footnote>

    <item><strong|Implementation of plate models in <name|FEniCS>>

    Implementing Hermite and DKT elements in <name|FIAT> and <name|FFC>. The
    Euler-Bernoulli model. Poisson's and biharmonic equations. Discrete
    gradients. Linear-Kirchhoff model and the biharmonic equation. Non-linear
    Kirchhoff model with isometry constraint and discrete gradient
    flow.<\footnote>
      Follow Bartels 2015, but see also: 1) \P<em|Discretization error for
      the Discrete Kirchhoff plate finite element approximation>\Q:
      engineering approach, hard to follow, comparison of different elements,
      <strong|in particular conforming Argyris>. 2) \P<em|A priori and a
      posteriori error analysis of finite element methods for plate
      models>\Q: <strong|only the introduction> seems interesting.
    </footnote> Reissner-Midlin (?), Föppl-von Kármán, von Kármán with
    misfit, ...

    <item><strong|Historical remarks> (?)

    Euler-Bernoulli, Kirchhoff, von Kármán (biography somewhere)
  </enumerate>

  <strong|Don't forget>

  <\itemize>
    <item><hlink|Notas para la defensa|Notas para la defensa.tm>.
  </itemize>

  <section|Lower dimensional models in elasticity>

  <subsection|Elasticity 101>

  <todo|Very quick intro to fix notation and nomenclature on elasticity.>

  <subsection|Dimension reduction in elasticity>

  It is clear that three dimensional elasticity can lead to very complicated,
  high order equations, with no analytic solutions and unknown properties.
  The realization that many physical applications exhibit a particular,
  simpler structure, where one or two of the dimensions of the domain are
  relatively much larger than the other, spurs the pursuit of lower
  dimensional models capturing all the relevant behaviour for the
  applications.

  Perhaps the immediate (and historic) motives to prefer 1D or 2D models to
  3D ones are ease of interpretation and computation. Applications require
  not exact models, but <em|effective> ones, in the sense that they allow one
  to predict how materials and structures behave under load, with as little
  computation as possible and with a reasonable understanding of what failure
  modes can be and why. For centuries this meant that analytically simple
  models were required, for which analytic (approximate) solutions could be
  computed.<\footnote>
    Nowadays, even with enormous (by today's standards anyway) computing
    power available, many problems remain technically unmanageable if their
    dimension is not reduced. Think e.g. of fully three dimensional
    multiscale problems in CFD or electromagnetics which are tackled with
    sophisticated wavelet multiresolution / multigrid methods.
  </footnote>

  An important mathematical feature of dimension reduction is that questions
  like existence and regularity, or characterisations of minimal energy
  configurations are often possible in situations in which the three
  dimensional counterparts have proven to be intractable. Take for instance
  nonlinearly elastic, clamped, St-Venant - Kirchhoff materials: because of
  the lack of convexity, minimisers are not known to exist in the general
  case, whereas in the 2D limit of e.g. elastic membranes, existence is
  guaranteed <todo|\Pfor free\Q thanks to <math|\<Gamma\>>-convergence and
  infimizing sequences>. A related difficulty is the derivation of sufficient
  conditions for minimisers to fulfill the Euler-Lagrange equations, again
  often easier in 2D than in 3D. One plausible reason behind these general
  facts is that lower dimensional models typically exhibit non-linearities in
  lower order terms (they are <em|semi-linear>), whereas 3D models do in
  higher order ones (<em|quasi-linear>).

  There are of course drawbacks to lower dimensional models:

  <\itemize-dot>
    <item>In the end, they provide only approximations and there are
    generally no rigorous estimates of the error made.

    <item>Numerical methods, which in principle greatly benefit from the
    reduced number of degrees of freedom, need to be adapted to avoid issues
    like <em|locking>. <todo|see section on locking>
  </itemize-dot>

  To fix ideas, we will consider the following standard setting:

  A domain <math|\<Omega\>=\<omega\>\<times\><around*|(|-h<rsub|*r>/2,h<rsub|*r>/2|)>\<subset\>\<bbb-R\><rsup|3>>
  identified with a hyperelastic body of height <math|h<rsub|r>> \Pmuch
  smaller\Q than the sides of <math|\<omega\>> . The plane domain
  <math|\<omega\>\<subset\>\<bbb-R\><rsup|2>> constitutes the middle layer of
  the plate. The body has stored energy density <math|W> (precise conditions
  on <math|W> will be specified later) and for any given deformation
  <math|y:\<Omega\>\<rightarrow\>\<bbb-R\><rsup|3>>, energy

  <\equation*>
    J<rsub|r><around*|(|y|)>=<frac|1|2>*<big|int><rsub|\<Omega\><rsub|h<rsub|r>>>W<around*|(|x,\<nabla\>y|)>*\<mathd\>x.
  </equation*>

  We are interested therefore in minimal energy deformations for
  <math|J<rsub|r>>.

  <subsection|Fundamental questions for low-dimensional models>

  From the standpoint of applications, the first question to adress is that
  of designing the right model for any given problem, i.e. of choosing the
  right set of equations and boundary conditions for some set of loadings on
  a given elastic object. This is of course a problem pervasive to all of
  mathematical modeling, but it is certainly acute for plate theories, where
  choices abound and application domains have to be determined with
  heuristics: <em|how thin is this plate>, <em|what kinds of loads is it
  subjected to>, <em|what are the maximal deformations expected>, <em|can we
  assume that the strain-stress law is linear>, etc.<\footnote>
    Furthermore, even when the models are assumed given and one must only
    choose, many of the same questions arise, for instance if determining the
    validity of linear elastic approximations (as opposed to plasto-elastic)
    with <todo|<em|yield criteria>>.
  </footnote>

  Starting from the classical equations of continuum mechanics,
  <inactive|<cite-detail|ciarlet_plates|...>> lists the following approaches
  for the derivation of lower dimensional theories for plates <todo|we don't
  consider shells here, make note at the beginning>

  <\itemize-dot>
    <item>Direct estimation of the difference between 3D solutions and some
    given 2D solution by means of embeddings or restrictions. This was done
    in the context of linear elasticity around the 1950-1970s.

    <item>A priori assumptions that the admissible displacement fields are of
    some particular form. This forms the core of many classical engineering
    approaches to the derivation of lower dimensional models, e.g. Bernoulli
    and Timoshenko beams, Kifchhoff-Love, Reissner and Midlin and von Kármán
    plate theories.

    <item>Formal asymptotic method: starting from a weak formulation of the
    equations, in a (formal) series expansion of 3D displacements in terms of
    the (dimensionless) thickness of the plate <math|h>, higher order terms
    are discarded and <math|h> is sent to <math|0>. Then convergence of the
    \Pleading term of the expansion\Q <math|u<rsub|h>\<rightarrow\>u> is
    proved.
  </itemize-dot>

  An obvious mathematical question is that of rigorous justification of
  models obtained in such ways from first principles. In the case of plate
  models this can mean starting with the most general variational principle
  possible (minimization of the stored energy density of a general
  hyperelastic material under physically realistic conditions) and arriving
  at the lower dimensional theories by a mathematically sound
  process.<\footnote>
    Note that this considers the classical equations of continuum mechanics
    as \Pfirst principles\Q. A more modern approach is to descend to atomic
    interactions and their arrangements in lattices under given potentials.
    From this discrete setting limits are computed which directly lead to
    many continuous theories.
  </footnote>

  A very fruitful approach in this context has been that of
  <math|\<Gamma\>>-convergence, with seminal works by
  <inactive|<cite|anzellotti_...1988>>, <inactive|<cite|anzellotti_...1994>>,
  <inactive|<cite|theng_...1990>>, <inactive|<cite|ledret_...1995>>, ...

  At a high level, the task can be expressed as follows: given some real
  problem <math|P<rsub|r>> (three dimensional, physically meaningful),
  construct a sequence of problems <math|<around*|(|P<rsub|h>|)><rsub|h\<rightarrow\>0>>,
  converging to a lower dimensional limit problem <math|P<rsub|0>>, such that
  the solutions <math|u<rsub|h>> of <math|P<rsub|h>> converge to the solution
  <math|u<rsub|0>> of <math|P<rsub|0>> and <math|u<rsub|0>> is somehow close
  to <math|u<rsub|r>>. One must of course define in which sense these objects
  converge or are close, and work around the difficulty that the problems
  <math|P<rsub|h>> may lack solutions.

  It is because of this scheme, that the notion of
  <math|\<Gamma\>>-convergence is so useful. Writing <math|P<rsub|h>> and
  <math|P<rsub|0>> as minimization problems, <math|\<Gamma\>>-convergence of
  <math|P<rsub|h>> to <math|P<rsub|0>> implies convergence of (approximate)
  minimisers <math|u<rsub|h>> to the miminiser <math|u<rsub|0>>. Note however
  that this does not provide any fine estimates on the proximity of
  <math|u<rsub|0>> to <math|u<rsub|r>> (or of <math|P<rsub|0>> to
  <math|P<rsub|r>> for that matter) other the following \Ptrivial\Q one: if
  the real problem <math|P<rsub|r>> is included in the sequence
  <math|<around*|(|P<rsub|h>|)><rsub|h\<rightarrow\>0>>, \ i.e.
  <math|r=h<rsup|<around*|(|r|)>>> for some
  <math|h<rsup|<around*|(|r|)>>\<ll\>1>, then
  <math|<around*|\<\|\|\>|u<rsub|r>-u<rsub|0>|\<\|\|\>>\<leqslant\><around*|\<\|\|\>|u<rsub|r>-u<rsub|h<rsup|<around*|(|r|)>>>|\<\|\|\>>+<around*|\<\|\|\>|u<rsub|h<rsup|<around*|(|r|)>>>-u<rsub|0>|\<\|\|\>>=<around*|\<\|\|\>|u<rsub|h<rsup|<around*|(|r|)>>>-u<rsub|0>|\<\|\|\>>\<less\>\<varepsilon\>>
  if <math|h<rsup|<around*|(|r|)>>> is small enough.<\footnote>
    <inactive|<cite|paroni_variational_2013>> suggest including doing this
    systematically for the design of non-standard sequences <math|P<rsub|h>>
    yielding both common and novel limit models.
  </footnote>

  <subsection|Introduction to plates>

  This section comes from Ÿ20.2 of the plates course by...

  A plate is a three-dimensional elastic body with special geometric
  features, in particular: <dfn|flatness> (the middle layer of the body is a
  plane) and <dfn|thinness> (one of its dimensions is \Pmuch smaller\Q than
  the other two).<\footnote>
    But not too much: extremely thin materials, like fabrics, are not
    modelled by the thin plate models.
  </footnote>

  It is of great practical interest to learn how these bodies (present e.g.
  in roofs, ship decks and bridges) behave under different types of loads and
  conditions. In this work we will focus on the elastic regime for
  multilayered plates, leaving aside plastic, viscoelastic or any other
  effects.

  If external loads act on the same plane as the midplane, one talks of
  <dfn|plane stress>: the stresses and strains remain planar and are
  uniformly distributed. When the strain / stress relation remains linear
  under the loads considered, so called <dfn|membrane models> are applicable.

  If however, loads are transversal, in particular normal, to the midplane,
  the strains and stresses cease to be uniform across the midplane and so
  called <dfn|bending phenomena> become relevant. The resulting bending can
  occur without extension, i.e. no stretching or contraction of the midplane
  (<dfn|pure bending>) or with it (<dfn|membrane bending> or <dfn|shell-like>
  behaviour).

  An inmediate step further is to consider both in-plane and out-of-plane
  loads, leading to mixed membrane and bending behaviour, present in von
  Kármán models.

  <section|Conditions on the energy density>

  The simplest family of non linear hyperelastic models are the so-called
  <strong|Green - St-Venant> materials. In this model the strain law is not
  linearized as in linear elasticity, so that one uses Green - St-Venant's
  tensor <math|E<around*|(|\<nabla\>y|)>=<frac|1|2>*<around*|(|\<nabla\><rsup|\<top\>>y*\<nabla\>y-I|)>>,
  a measure of how much the metric in the deformed manifold differs from the
  flat one. In terms of displacements this is
  <math|E<around*|(|\<nabla\>u|)>=<frac|1|2>*<around*|(|\<nabla\><rsup|\<top\>>u+\<nabla\>u+\<nabla\><rsup|\<top\>>u*\<nabla\>u|)>>.
  The stress-strain relations are instead kept linear, e.g.
  <math|\<sigma\><rsub|i\<nocomma\>j>=a<rsub|i\<nocomma\>j\<nocomma\>k\<nocomma\>l>*E<rsub|k\<nocomma\>l><around*|(|u|)>>.
  In particular, for the isotropic case, this means a stored energy density
  of

  <\equation*>
    W<around*|(|\<nabla\>u|)>=<frac|\<lambda\>|2>*<around*|[|tr<rsup|2>
    E*<around*|(|\<nabla\>u|)>|]>+2*\<mu\>*tr
    E<around*|(|\<nabla\>u|)><rsup|2>.
  </equation*>

  This particular choice of <math|W> has the ugly property of violating
  non-interpenetration (since it does not hold that
  <math|W<around*|(|F|)>\<rightarrow\>\<infty\>> as
  <math|<around*|\||F|\|>\<rightarrow\>\<infty\>>) but has instead the good
  property of satisfying natural (from the technical point of view)
  <math|p>-growth conditions:

  <\eqnarray*>
    <tformat|<table|<row|<cell|W<around*|(|F|)>>|<cell|\<geqslant\>>|<cell|\<alpha\>*<around*|\||F|\|><rsup|p>-\<beta\>>>|<row|<cell|W<around*|(|F|)>>|<cell|\<leqslant\>>|<cell|C*<around*|(|1+<around*|\||F|\|><rsup|p>|)>.>>>>
  </eqnarray*>

  These provide (pre-)compactness of minimizing sequences and are essential
  in proofs of existence. However they fail to be satisfied in other very
  important cases. For instance <inactive|<cite-detail|ciarlet_plates_...|p.
  349>> coercivity is not satisfied by the energy density of a linearly
  elastic material

  <\equation*>
    W<around*|(|F|)>=c<rsub|1>*<around*|\||sym
    F|\|><rsup|2>+c<rsub|2>*<around*|(|tr F|)><rsup|2>
  </equation*>

  (although it does satisfy the growth condition from above for <math|p=2>).
  It was therefore of interest to relax conditions <inactive|<eqref|>> in
  some way, as was done in e.g. <todo|derivation of linear elasticity with
  <math|\<Gamma\>>-convergence, check>\ 

  <todo|what about mine>

  Note that frame indifference implies (<inactive|<cite-detail|ciarlet_elast|Ex
  3.7 and Thm 4.8-1>>) that <math|W> cannot be convex, so that the problem of
  minimising the funtionals <math|I<rsub|h>> under, say, Dirichlet boundary
  conditions, may have no solution. The fact that this is not relevant for
  <math|\<Gamma\>>-convergence, because it is only required that we have a
  \Pdiagonally infimizing sequence\Q is, <todo|as already mentioned> one of
  the key advantages of this method.

  <subsection|Previous work in rigorous derivation of plate theories>

  <inactive|<cite|ledret_>> derive a <dfn|large deformation> (after
  de-scaling, deformations are <math|\<cal-O\><around*|(|h|)>>),
  <dfn|frame-indifferent>,<\footnote>
    Note that, as we do later, they define frame indifference
    <math|W<around*|(|R*F|)>=W<around*|(|F*R|)>> to hold not for all test
    matrices <math|R> with <math|det R\<gtr\>0>, but under the stronger
    condition that <math|R\<in\>SO<around*|(|3|)>>, the subgroup of real
    orthogonal matrices with positive determinant.
  </footnote> <dfn|non-linear membrane theory> by means of
  <math|\<Gamma\>>-convergence with no scaling on the displacements other
  than the one deriving from the coordinate transformation.

  <inactive|<cite|anzellotti_...1988>>,

  <inactive|<cite|anzellotti_...1994>>,

  <inactive|<cite|theng_...1990>>, ?? (mentioned in ciarlet's section on
  <math|\<Gamma\>>-conv)

  <inactive|<cite|ledret_...1995>>, ...
</body>

<\initial>
  <\collection>
    <associate|font|stix>
    <associate|font-base-size|11>
    <associate|info-flag|none>
    <associate|math-font|math-stix>
    <associate|page-medium|paper>
  </collection>
</initial>

<\references>
  <\collection>
    <associate|auto-1|<tuple|?|1>>
    <associate|auto-2|<tuple|1|2>>
    <associate|auto-3|<tuple|1.1|2>>
    <associate|auto-4|<tuple|1.2|2>>
    <associate|auto-5|<tuple|1.3|3>>
    <associate|auto-6|<tuple|1.4|4>>
    <associate|auto-7|<tuple|2|4>>
    <associate|auto-8|<tuple|2.1|5>>
    <associate|footnote-1|<tuple|1|1>>
    <associate|footnote-10|<tuple|10|5>>
    <associate|footnote-2|<tuple|2|1>>
    <associate|footnote-3|<tuple|3|1>>
    <associate|footnote-4|<tuple|4|1>>
    <associate|footnote-5|<tuple|5|2>>
    <associate|footnote-6|<tuple|6|3>>
    <associate|footnote-7|<tuple|7|3>>
    <associate|footnote-8|<tuple|8|4>>
    <associate|footnote-9|<tuple|9|4>>
    <associate|footnr-1|<tuple|1|1>>
    <associate|footnr-10|<tuple|10|5>>
    <associate|footnr-2|<tuple|2|1>>
    <associate|footnr-3|<tuple|3|1>>
    <associate|footnr-4|<tuple|4|1>>
    <associate|footnr-5|<tuple|5|2>>
    <associate|footnr-6|<tuple|6|3>>
    <associate|footnr-7|<tuple|7|3>>
    <associate|footnr-8|<tuple|8|4>>
    <associate|footnr-9|<tuple|9|4>>
  </collection>
</references>

<\auxiliary>
  <\collection>
    <\associate|toc>
      <vspace*|1fn><with|font-series|<quote|bold>|math-font-series|<quote|bold>|Outline>
      <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-1><vspace|0.5fn>

      <vspace*|1fn><with|font-series|<quote|bold>|math-font-series|<quote|bold>|1<space|2spc>Lower
      dimensional models in elasticity> <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-2><vspace|0.5fn>

      <with|par-left|<quote|1tab>|1.1<space|2spc>Elasticity 101
      <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-3>>

      <with|par-left|<quote|1tab>|1.2<space|2spc>Dimension reduction in
      elasticity <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-4>>

      <with|par-left|<quote|1tab>|1.3<space|2spc>Fundamental questions for
      low-dimensional models <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-5>>

      <with|par-left|<quote|1tab>|1.4<space|2spc>Introduction to plates
      <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-6>>

      <vspace*|1fn><with|font-series|<quote|bold>|math-font-series|<quote|bold>|2<space|2spc>Conditions
      on the energy density> <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-7><vspace|0.5fn>

      <with|par-left|<quote|1tab>|2.1<space|2spc>Previous work in rigorous
      derivation of plate theories <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-8>>
    </associate>
  </collection>
</auxiliary>