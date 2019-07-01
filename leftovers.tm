<TeXmacs|1.99.10>

<style|<tuple|generic|extra-math>>

<\body>
  <\table-of-contents|toc>
    <vspace*|1fn><with|font-series|bold|math-font-series|bold|1<space|2spc>Draft
    outline> <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
    <no-break><pageref|auto-1><vspace|0.5fn>

    <vspace*|1fn><with|font-series|bold|math-font-series|bold|2<space|2spc>Properties
    of matrices> <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
    <no-break><pageref|auto-2><vspace|0.5fn>

    <vspace*|1fn><with|font-series|bold|math-font-series|bold|3<space|2spc>Old
    density result> <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
    <no-break><pageref|auto-3><vspace|0.5fn>

    <vspace*|1fn><with|font-series|bold|math-font-series|bold|4<space|2spc>Projection
    theorem and some lemmas> <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
    <no-break><pageref|auto-5><vspace|0.5fn>

    <vspace*|1fn><with|font-series|bold|math-font-series|bold|5<space|2spc>Computing
    derivatives> <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
    <no-break><pageref|auto-6><vspace|0.5fn>

    <vspace*|1fn><with|font-series|bold|math-font-series|bold|6<space|2spc>Common
    issues with finite element methods for plates>
    <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
    <no-break><pageref|auto-8><vspace|0.5fn>

    <with|par-left|1tab|6.1<space|2spc>Consequences for our discretisation
    <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
    <no-break><pageref|auto-10>>

    <vspace*|1fn><with|font-series|bold|math-font-series|bold|Bibliography>
    <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
    <no-break><pageref|auto-11><vspace|0.5fn>
  </table-of-contents>

  <section|Draft outline>

  <strong|Main>

  <\enumerate>
    <item><strong|Introduction>

    Dimension reduction in elasticity. Engineering considerations. Recent
    developments. Further domains of interest (homogenization, etc.).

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
    <tt|vk-log.tm>. Geometric rigidity and Korn's inequality!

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

    Euler-Bernoulli, Kirchhoff, von Kármán (biography somewhere, also see
    Antman's chapter on him)
  </enumerate>

  <strong|Don't forget>

  <\itemize>
    <item><hlink|Notas para la defensa|Notas para la defensa.tm>.
  </itemize>

  <hrule>

  <section|Properties of matrices>

  <\lemma>
    <label|lem:some-properties-frobenius-norm>(Some properties of the
    Frobenius norm). Let <math|A,B\<in\>\<bbb-R\><rsup|n\<times\>n>>:

    <\enumerate>
      <item><math|<around*|\||A|\|>=<around*|\||A<rsup|\<top\>>|\|>>.

      <item>It is invariant under orthogonal transformations. In particular
      it is invariant under rotations: <math|<around*|\||A|\|>=<around*|\||A*U|\|>=<around*|\||U*A|\|>>
      for any orthogonal matrix <math|U>.

      <item>It is <dfn|absolute>: <math|<around*|\||A|\|>=<around*|\||<around*|[|A|]>|\|>>.

      <item>It is <dfn|monotone>: if <math|A\<leqslant\>B> then
      <math|<around*|\||A|\|>\<leqslant\><around*|\||B|\|>>.

      <item><math|<around*|\||A|\|>=<around*|(|<big|sum><rsub|i=1><rsup|n>\<mu\><rsub|i><rsup|2>|)><rsup|1/2>>,
      where <math|\<mu\><rsub|i>> are the singular values of the matrix
      <math|A>.

      <item>If <math|A=A<rsup|\<top\>>>, then
      <math|<around*|\||A|\|>=<around*|(|<big|sum><rsub|i=1><rsup|n>\<lambda\><rsub|i><rsup|2>|)><rsup|1/2>>,
      where <math|\<lambda\><rsub|i>> are the eigenvalues of <math|A>.

      <item>If <math|A> is orthogonal (<math|A<rsup|\<top\>>*A=I>), then
      <math|<around*|\||A|\|>=<sqrt|n>>.
    </enumerate>
  </lemma>

  <\proof>
    <with|font-shape|italic|1. ><math|<around*|\||A|\|><rsup|2>=tr<around*|(|A<rsup|\<top\>>*A|)>=tr<around*|(|<around*|(|A<rsup|\<top\>>*A|)><rsup|\<top\>>|)>=tr<around*|(|A*A<rsup|\<top\>>|)>=<around*|\||A<rsup|\<top\>>|\|><rsup|2>>.

    <no-indent><with|font-shape|italic|2. >Let
    <math|U\<in\>\<bbb-R\><rsup|n\<times\>n>> be orthogonal. Then we have

    <\equation*>
      <around*|\||U*A|\|><rsup|2>=tr <around*|[|<around*|(|U*A|)><rsup|\<top\>>*<around*|(|U*A|)>|]>=tr
      <around*|(|A<rsup|\<top\>>*U<rsup|\<top\>>*U*A|)>=tr
      <around*|(|A<rsup|\<top\>>*A|)>=<around*|\||A|\|><rsup|2>.
    </equation*>

    Furthermore:

    <\equation*>
      <around*|\||U<rsup|\<top\>>*A*U|\|>=<around*|\||A*U|\|>=<around*|\||U<rsup|\<top\>>*A<rsup|\<top\>>|\|>=<around*|\||A<rsup|\<top\>>|\|>=<around*|\||A|\|>.
    </equation*>

    <with|font-shape|italic|<no-indent>3. >Let <math|A=U*D*V<rsup|\<top\>>>
    be the singular value decomposition of <math|A> (Proposition
    <reference|pro:singular-value-decomposition>). The matrices <math|U,V>
    are orthogonal and <math|D> is diagonal with entries
    <math|d<rsub|i\<nocomma\>i>=\<mu\><rsub|i>\<geqslant\>0>. Then
    <math|<around*|\||A|\|><rsup|2>=tr <around*|(|A<rsup|\<top\>>*A|)>=tr
    <around*|[|<around*|(|U*D*V<rsup|\<top\>>|)><rsup|\<top\>>*<around*|(|U*D*V<rsup|\<top\>>|)>|]>=tr
    <around*|(|V*D<rsup|\<top\>>*U<rsup|\<top\>>*U*D*V<rsup|\<top\>>|)>=tr
    <around*|(|V*D<rsup|\<top\>>*D*V<rsup|\<top\>>|)>=tr<around*|(|V<rsup|\<top\>>*V*D<rsup|\<top\>>*D|)>=tr
    <around*|(|D<rsup|\<top\>>*D|)>=<big|sum><rsub|i=1><rsup|n>d<rsub|i\<nocomma\>i><rsup|2>>.

    <no-indent><with|font-shape|italic|4. >Because <math|<around*|[|A|]>> is
    symmetric,

    <\equation*>
      <around*|\||A|\|><rsup|2>=tr <around*|(|A<rsup|\<top\>>*A|)>=tr
      <around*|(|<around*|[|A|]><rsup|2>|)>=tr
      <around*|(|<around*|[|A|]><rsup|\<top\>>*<around*|[|A|]>|)>=<around*|\<\|\|\>|<around*|[|A|]>|\<\|\|\>><rsup|2>.
    </equation*>

    <no-indent><todo|<with|font-shape|italic|5. >>

    <no-indent><with|font-shape|italic|6. >Let <math|U> be an orthogonal
    matrix such that <math|A=U<rsup|\<top\>>*D*U> and
    <math|D=diag<around*|(|\<lambda\><rsub|1>,\<ldots\>,\<lambda\><rsub|n>|)>>.
    Then, by the first property <math|<around*|\||A|\|><rsup|2>=<around*|\||U<rsup|\<top\>>*D*U|\|><rsup|2>=<around*|\||D|\|><rsup|2>=<big|sum><rsub|i=1><rsup|n>\<lambda\><rsub|i><rsup|2>>.

    <no-indent><em|7. ><math|<around*|\||A|\|><rsup|2>=tr<around*|(|A<rsup|\<top\>>*A|)>=tr<around*|(|I|)>=n>.
  </proof>

  <\proposition>
    Some useful inequalities:

    <\enumerate>
      <item><label|trace positive for positive matrix><math|tr
      A\<geqslant\>0> for every positive semidefinite matrix <math|A>.

      <item><label|trace of the square root><math|<around*|\||tr
      A|\|>\<leqslant\>tr <around*|\<llbracket\>|A|\<rrbracket\>>>.

      <item><label|trace of product inequality><math|tr
      <around*|(|A<rsup|\<top\>>*B|)>\<leqslant\><frac|1|2><around*|(|<around*|\||A|\|><rsup|2>+<around*|\||B|\|><rsup|2>|)>>.
    </enumerate>
  </proposition>

  <\proof>
    1. If <math|A> is positive semidefinite, then
    <math|\<lambda\><rsub|i>\<geqslant\>0> for every eigenvalue
    <math|\<lambda\><rsub|i>>. Because <math|A> is diagonalizable and the
    trace is invariant under conjugation, <math|tr
    A=<big|sum>\<lambda\><rsub|i>\<geqslant\>0>.

    <with|font-shape|italic|<reference|trace of the square root>. >The matrix
    <math|<around*|[|A|]>> is symmetric, therefore diagonalizable and its
    eigenvalues are <math|\<mu\><rsub|i>=<sqrt|\<lambda\><rsub|i>>> where the
    <math|\<lambda\><rsub|i>> are the eigenvalues of
    <math|A<rsup|\<top\>>*A>. We have then <math|tr
    <around*|(|<around*|[|A|]>|)>=<big|sum><rsub|i=1><rsup|n>\<mu\><rsub|i>>.
    Now let <math|A=<big|sum><rsub|i=1><rsup|n>\<mu\><rsub|i>*<around*|\<langle\>|u<rsup|i>,\<cdot\>|\<rangle\>>*v<rsup|i>>
    be the singular value decomposition of <math|A>, where the
    <math|<around*|{|u<rsup|i>|}>> are an orthonormal basis of eigenvectors
    of <math|A<rsup|\<top\>>*A> and <math|<around*|{|v<rsup|i>|}>> another
    orthonormal basis. Define the matrices
    <math|E<rsup|i>=<around*|\<langle\>|u<rsup|i>,\<cdot\>|\<rangle\>>*v<rsup|i>>,
    with <math|<around*|\||tr <around*|(|E<rsup|i>|)>|\|>=<around*|\||v<rsup|i><rsub|i>|\|>\<leqslant\>1>
    because <math|<around*|\||v<rsup|i>|\|>=1>. Then

    <\equation*>
      <around*|\||tr <around*|(|A|)>|\|>=<big|sum><rsub|i=1><rsup|n>\<mu\><rsub|i>*<around*|\||tr
      <around*|(|E<rsup|i>|)>|\|>\<leqslant\><big|sum><rsub|i=1><rsup|n>\<mu\><rsub|i>=tr
      <around*|(|<around*|[|A|]>|)>
    </equation*>

    as desired.

    <with|font-shape|italic|<reference|trace of product inequality>. >Using
    the definition of the Frobenius norm (or property <reference|trace
    positive for positive matrix> directly) we compute:
    <math|0\<leqslant\><around*|\||A-B|\|><rsup|2>=tr
    <around*|[|<around*|(|A-B|)><rsup|T>*<around*|(|A-B|)>|]>=tr
    <around*|(|A<rsup|\<top\>>*A|)>+tr <around*|(|B<rsup|\<top\>>*B|)>-tr
    <around*|(|A<rsup|\<top\>>*B|)>-tr <around*|(|B<rsup|\<top\>>*A|)>=<around*|\||A|\|><rsup|2>+<around*|\||B|\|><rsup|2>-2*tr
    <around*|(|B<rsup|\<top\>>*A|)>>.
  </proof>

  <hrule>

  <section|Old density result>

  the set

  <\equation*>
    \<cal-A\><rsub|0>\<assign\><around*|{|y\<in\>C<rsup|\<infty\>><around*|(|<wide|\<omega\>|\<wide-bar\>>;\<bbb-R\><rsup|3>
    |\<nobracket\>>:y<text| is an isometry finitely partitioning
    >\<omega\>|}>,
  </equation*>

  is dense in the <math|W<rsup|2,2>>-isometries. We show that <todo|this set
  is now unnecessary!>

  <\equation*>
    \<cal-A\><rsub|1>\<assign\><around*|{|y\<in\>\<cal-A\><rsub|0>:n<rsub|3>\<neq\>0<text|
    a.e. with >n=y<rsub|,1>\<wedge\>y<rsub|,2>|}>
  </equation*>

  is dense in <math|\<cal-A\><rsub|0>>, then (<text-dots>)

  <\lemma>
    <label|lem:A1-dense-in-A0>Let <math|\<omega\>\<subset\>\<bbb-R\><rsup|2>>
    be a bounded, convex, Lipschitz domain. Then the set
    <math|\<cal-A\><rsub|1>> is <math|W<rsup|2,2>>-dense in
    <math|\<cal-A\><rsub|0>>.
  </lemma>

  <\proof>
    Fix some <math|y\<in\>\<cal-A\><rsub|0>> and
    <math|\<varepsilon\><rsub|0>\<gtr\>0>. We construct a rotation
    <math|R<rsub|\<varepsilon\>>> such that
    <math|y<rsub|\<varepsilon\>>\<assign\>R<rsub|\<varepsilon\>>*y\<in\>\<cal-A\><rsub|1>>
    and <math|<around*|\<\|\|\>|y<rsub|\<varepsilon\>>-y|\<\|\|\>><rsub|2,2>=<around*|\<\|\|\>|<around*|(|R<rsub|\<varepsilon\>>-I|)>*y|\<\|\|\>><rsub|2,2>\<less\>\<varepsilon\><rsub|0>>.

    If we denote the normal to <math|y<rsub|\<varepsilon\>><around*|(|\<omega\>|)>>
    as <math|n<rsub|\<varepsilon\>>=R<rsub|\<varepsilon\>>*n>, then we need
    <math|n<rsub|\<varepsilon\>>> to fulfil
    <math|0=<around*|\||<around*|{|x<rprime|'>\<in\>\<omega\>:<around*|(|n<rsub|\<varepsilon\>>|)><rsub|3><around*|(|x<rprime|'>|)>=0|}>|\|>>.
    The idea is to consider the set of all possible values of <math|n> where
    <math|n<rsub|3>=0>, i.e. the circle <math|\<bbb-R\><rsup|2>\<times\><around*|{|0|}>\<cap\>S<rsup|2>>
    (note that <math|n<around*|(|\<omega\>|)>\<subset\>S<rsup|2>>), then pick
    one direction in this set around which to rotate <math|y>, such that no
    \Pfat\Q regions with <math|n<rsub|3>=0> are preserved. Thinking about the
    surface <math|y<around*|(|\<omega\>|)>>, these bad regions are flat with
    normal lying in <math|\<bbb-R\><rsup|2>\<times\><around*|{|0|}>> (e.g.
    the flanks of a U-shaped cylinder). If we picked an axis perpendicular to
    those, after the rotation they would still have a normal with
    <math|n<rsub|3>=0>, which is what we want to avoid.

    <\big-figure|<with|gr-mode|<tuple|edit|spline>|gr-frame|<tuple|scale|1cm|<tuple|0.490001gw|0.480003gh>>|gr-geometry|<tuple|geometry|0.847575par|0.422181par|center>|gr-grid|<tuple|empty>|gr-grid-old|<tuple|cartesian|<point|0|0>|1>|gr-edit-grid-aspect|<tuple|<tuple|axes|none>|<tuple|1|none>|<tuple|10|none>>|gr-edit-grid|<tuple|empty>|gr-edit-grid-old|<tuple|cartesian|<point|0|0>|1>|gr-point-size|1ln|gr-line-width|0.5ln|gr-snap|<tuple|control
    point|curve-grid intersection|curve point|text border point|text
    border>|gr-dash-style|10|<graphics||<carc|<point|-2|0>|<point|0.0|-2.0>|<point|2.0|0.0>>|<with|point-size|2ln|point-style|cross|<point|0.87209436410118|0.747509454943868>>|<with|line-width|0.5ln|<line|<point|-2.1|-1.75291641363647>|<point|0.0|0.0>|<point|1.4|1.2>>>|<with|point-size|2ln|point-style|cross|<point|-0.9|-0.751249891558487>>|<with|line-width|0.5ln|<arc|<point|-3.3|-0.246575>|<point|-3.43683026855404|-0.4924923931737>|<point|-3.4|-0.76216443312607>>>|<math-at|\<varepsilon\>|<point|-3.64493|-0.539787>>|<math-at|p|<point|-1.14777|-0.407362>>|<math-at|q|<point|0.715637|1.1912>>|<math-at|S<rsup|2>|<point|-0.996428|2.14655>>|<math-at|\<bbb-R\><rsup|2>\<times\><around*|{|0|}>|<point|3.43035|0.964182>>|<math-at|g|<point|-2.42868|-1.92517>>|<math-at|R<rsub|\<varepsilon\>><rsup|-1>*<around*|(|\<bbb-R\><rsup|2>\<times\><around*|{|0|}>|)>|<point|2.38591711866649|-1.89343712422278>>|<with|dash-style|10|line-width|0.5ln|color|dark
    green|<csmooth|<point|-2|0>|<point|0.0|-0.8>|<point|2.0|0.0>|<point|0.0|0.8>>>|<with|dash-style|10|line-width|0.5ln|color|brown|<cline|<point|-4.5|0.0>|<point|2.8|-1.5>|<point|4.4|0.1>|<point|-2.1|1.3>>>|<with|dash-style|10|line-width|0.5ln|color|dark
    green|<cline|<point|-4.37975315385633|-0.76216443312607>|<point|-2.42472549279005|0.765544384177801>|<point|4.30056885831459|0.746626537901839>|<point|2.62024684614367|-0.76216443312607>>>|<with|dash-style|10|line-width|0.5ln|color|brown|<csmooth|<point|-1.96241610761069|0.385905455507039>|<point|-0.9|-0.751249891558487>|<point|1.84095118401905|-0.508747850244741>|<point|0.87209436410118|0.747509454943868>>>>>>
      The proof of Lemma <reference|lem:A1-dense-in-A0>
    </big-figure>

    Note first that

    <\equation*>
      <around*|{|x<rprime|'>:<around*|(|n<rsub|\<varepsilon\>>|)><rsub|3>=0|}>=<around*|{|x<rprime|'>:n<rsub|\<varepsilon\>>\<in\>\<bbb-R\><rsup|2>\<times\><around*|{|0|}>|}>=<around*|{|x<rprime|'>:n\<in\>R<rsub|\<varepsilon\>><rsup|-1>*<around*|(|\<bbb-R\><rsup|2>\<times\><around*|{|0|}>|)>|}>.
    </equation*>

    We now claim that it is possible to find a line
    <math|g\<subset\>\<bbb-R\><rsup|2>\<times\><around*|{|0|}>> such that
    <math|<around*|\||<around*|{|x<rprime|'>:n<around*|(|x<rprime|'>|)>\<in\>g|}>|\|>=0>.
    Indeed, since there are uncountably many points in the circle
    <math|\<bbb-R\><rsup|2>\<times\><around*|{|0|}>\<cap\>S<rsup|2>>, if this
    were not the case, then <math|n> would not be measurable or
    <math|<around*|\||\<omega\>|\|>\<gtr\>\<infty\>>, both contradictions.
    Letting <math|<around*|{|p,q|}>=g\<cap\>S<rsup|2>> we have two \Pslim\Q
    regions <math|n<rsup|-1><around*|(|p|)>,n<rsup|-1><around*|(|q|)>> in
    <math|\<omega\>> (i.e. with zero measure) where <math|n<rsub|3>=0>.

    Let now <math|\<delta\>\<gtr\>0> and consider the rotations around
    <math|g> of angle <math|0\<less\>\<varepsilon\>\<less\>\<delta\>>. These
    generate an uncountable family of sets
    <math|\<Pi\><rsub|\<varepsilon\>>=R<rsub|\<varepsilon\>>*<around*|(|\<bbb-R\><rsup|2>\<times\><around*|{|0|}>|)>\<cap\>S<rsup|2>>
    disjoint except at the points <math|p,q>. Again there must exist some
    <math|\<varepsilon\>> such that <math|<around*|\||n<rsup|-1><around*|(|\<Pi\><rsub|\<varepsilon\>>|)>|\|>=0>.

    Since <math|<around*|\||R<rsub|\<varepsilon\>>-I|\|><rsup|2>=\<cal-O\><around*|(|\<varepsilon\><rsup|2>|)>>,
    it is possible to pick <math|\<delta\>> such that
    <math|<around*|\||R<rsub|\<varepsilon\>>-I|\|>\<less\>\<varepsilon\><rsub|0>/<around*|\<\|\|\>|y|\<\|\|\>><rsub|2,2>>
    and the proof is complete.
  </proof>

  <hrule><hrule>

  <section|Projection theorem and some lemmas>

  <\lemma>
    <label|lem:proj-q2-symgrad>Let <math|\<pi\>:L<rsup|2><around*|(|\<omega\>;\<bbb-R\><rsup|2\<times\>2><rsub|sym>|)>\<rightarrow\>L<rsup|2><around*|(|\<omega\>;\<bbb-R\><rsup|2\<times\>2><rsub|sym>|)>>
    be defined as

    <\equation*>
      \<pi\><around*|(|B|)>=<below|argmin|A\<in\>SG<rsub|u>>
      <big|int><rsub|\<omega\>>Q<rsub|2><around*|(|B-A|)>=<below|argmin|A\<in\>SG<rsub|u>>
      <around*|\<langle\>|B-A|\<rangle\>><rsub|Q<rsub|2>>,
    </equation*>

    where <math|SG<rsub|u>\<assign\><around*|{|<grs>u:u\<in\>X<rsub|u>|}>>.
    Then:

    <\enumerate>
      <item><math|SG<rsub|u>> is a closed subspace of
      <math|L<rsup|2><around*|(|\<omega\>;\<bbb-R\><rsup|2\<times\>2><rsub|sym>|)>>.

      <item><math|\<pi\>> is a continuous projection onto <math|SG<rsub|u>>
      and is orthogonal wrt. the scalar product
      <math|<around*|\<langle\>|\<cdot\>,\<cdot\>|\<rangle\>><rsub|Q<rsub|2>>.>
    </enumerate>

    In particular

    <\equation*>
      <around*|\<langle\>|B-\<pi\><around*|(|B|)>,<grs>
      \<varphi\>|\<rangle\>>=0<text| for every >\<varphi\>\<in\>X<rsub|u>.
    </equation*>
  </lemma>

  <\proof>
    As above, we write <math|<around*|\<langle\>|A|\<rangle\>>=<around*|\<langle\>|A|\<rangle\>><rsub|Q<rsub|2>>=<around*|\<langle\>|A,A|\<rangle\>><rsub|Q<rsub|2>>=<big|int><rsub|\<omega\>>Q<rsub|2><around*|[|A,A|]>>.

    <no-indent><em|1.> The linear map <math|<value|grs>:X<rsub|u>\<rightarrow\>L<rsup|2><around*|(|\<omega\>;\<bbb-R\><rsup|2\<times\>2><rsub|sym>|)>>
    is bounded below by Corollary <reference|cor:korn-poincare>. Therefore it
    has an inverse over its range, <math|<value|grs><rsup|-1>:SG<rsub|u>\<rightarrow\>L<rsup|2><around*|(|\<omega\>;\<bbb-R\><rsup|2\<times\>2><rsub|sym>|)>>,
    which is bounded because <math|<around*|\<\|\|\>|<grs>
    u|\<\|\|\>><rsub|0,2>\<geqslant\>c<rsub|0>*<around*|\<\|\|\>|u|\<\|\|\>><rsub|1,2>=c<rsub|0>*<around*|\<\|\|\>|<value|grs><rsup|-1>
    <value|grs> u|\<\|\|\>><rsub|1,2>> for every <math|u\<in\>X<rsub|u>> and
    then <math|<around*|\<\|\|\>|<value|grs><rsup|-1>\<cdot\>|\<\|\|\>><rsub|\<cal-L\><around*|(|L<rsup|2><around*|(|\<omega\>|)>,X<rsub|u>|)>>\<leqslant\>c<rsub|0><rsup|-1>>.
    Let now <math|<value|grs> u<rsub|n>\<in\>SG<rsub|u>> converge to some
    <math|v> in <math|L<rsup|2>>. We have
    <math|u<rsub|n>=<value|grs><rsup|-1> <value|grs>
    u<rsub|n>\<rightarrow\><value|grs><rsup|-1> v=:u> by the continuity of
    <math|<value|grs><rsup|-1>>, hence <math|v=<value|grs>
    u\<in\>SG<rsub|u>>.

    <no-indent><em|2.> Clearly <math|\<pi\><around*|(|B|)>\<in\>SG<rsub|u>>
    for all <math|B\<in\>L<rsup|2>> and <math|\<pi\><around*|(|A|)>=A> for
    all <math|A\<in\>SG<rsub|u>>, by the positivity of
    <math|<around*|\<langle\>|\<cdot\>|\<rangle\>>>, so its range
    <math|R<around*|(|\<pi\>|)>=SG<rsub|u>>. Then we immediately have

    <\equation*>
      \<pi\><rsup|2><around*|(|B|)>=<below|argmin|A\<in\>SG<rsub|u>>
      <around*|\<langle\>|\<pi\><around*|(|B|)>-A|\<rangle\>>=\<pi\><around*|(|B|)>.
    </equation*>

    Furthermore

    <\equation*>
      ker<around*|(|\<pi\>|)>\<perp\>R<around*|(|\<pi\>|)>.
    </equation*>

    To see this recall first that for any projection <math|\<pi\>>, the range
    <math|R<around*|(|I-\<pi\>|)>=ker<around*|(|\<pi\>|)>>. Now let
    <math|B\<in\>L<rsup|2>> and <math|A\<in\>SG<rsub|u>> be arbitrary and let
    <math|E=B-\<pi\><around*|(|B|)>\<in\>R<around*|(|I-\<pi\>|)>>. Then

    <\equation*>
      <around|\<langle\>|B-<wide*|<around*|(|\<pi\><around*|(|B|)>+<frac|<around*|\<langle\>|E,A|\<rangle\>>|<around*|\<langle\>|A|\<rangle\>>>*A|)>|\<wide-squnderbrace\>><rsub|=:
      D>|\<rangle\>>=<around|\<langle\>|E-<frac|<around*|\<langle\>|E,A|\<rangle\>>|<around*|\<langle\>|A|\<rangle\>>>*A|\<rangle\>>=<around*|\<langle\>|E|\<rangle\>>-<frac|<around*|\<langle\>|E,A|\<rangle\>><rsup|2>|<around*|\<langle\>|A|\<rangle\>>>\<leqslant\><around*|\<langle\>|E|\<rangle\>>,
    </equation*>

    with equality only if <math|<around*|\<langle\>|E,A|\<rangle\>>=0>. But
    <math|D\<in\>SG<rsub|u>> and <math|\<pi\><around*|(|B|)>> is the
    minimiser of <math|<around*|\<langle\>|B-A|\<rangle\>>> over
    <math|SG<rsub|u>>, meaning that we must indeed have

    <equation-lab|<label|eq:lem:proj-q2-symgrad-1><around*|\<langle\>|E,A|\<rangle\>>=<around*|\<langle\>|B-\<pi\><around*|(|B|)>,A|\<rangle\>>=0<text|
    for every >A\<in\>SG<rsub|u>,|\<maltese\>>

    so we have <math|ker<around*|(|\<pi\>|)>\<subseteq\>R<around*|(|\<pi\>|)><rsup|\<perp\>>>.
    Reciprocally, if <math|B\<in\>SG<rsub|u><rsup|\<perp\>>>, then
    <math|<around*|\<langle\>|B-A|\<rangle\>>=<around*|\<langle\>|B|\<rangle\>>+<around*|\<langle\>|A|\<rangle\>>>
    for all <math|A\<in\>SG<rsub|u>> and

    <\equation*>
      \<pi\><around*|(|B|)>=<below|argmin|A\<in\>SG<rsub|u>>
      <around*|{|<around*|\<langle\>|B|\<rangle\>>+<around*|\<langle\>|A|\<rangle\>>|}>=0,
    </equation*>

    hence <math|ker<around*|(|\<pi\>|)>=R<around*|(|\<pi\>|)><rsup|\<perp\>>>,
    a closed subspace, and <math|L<rsup|2>=ker<around*|(|\<pi\>|)>\<oplus\>R<around*|(|\<pi\>|)>>.
    If <math|\<pi\>> is linear, then by the closed graph theorem it is
    continuous, hence an orthogonal projection onto <math|SG<rsub|u>>.
    Indeed, letting <math|B<rsub|n>\<rightarrow\>B> and
    <math|\<pi\><around*|(|B<rsub|n>|)>\<rightarrow\>E> in <math|L<rsup|2>>,
    we see on the one hand that <math|B<rsub|n>-\<pi\><around*|(|B<rsub|n>|)>=<around*|(|I-\<pi\>|)><around*|(|B<rsub|n>|)>\<rightarrow\>B-E\<in\>R<around*|(|I-\<pi\>|)>=ker<around*|(|\<pi\>|)>>
    by the closedness of <math|ker <around*|(|\<pi\>|)>>. But on the other
    hand <math|E\<in\>R<around*|(|\<pi\>|)>> by the closedness of
    <math|R<around*|(|\<pi\>|)>>, hence we may apply <math|\<pi\>> to
    <math|B-E> to obtain <math|0=\<pi\><around*|(|B-E|)>=\<pi\><around*|(|B|)>-\<pi\><around*|(|E|)>>,
    for which reason <math|graph<around*|(|\<pi\>|)>> is closed and
    <math|\<pi\>> continuous.

    Finally, to check that <math|\<pi\>> is linear, take
    <math|A\<in\>SG<rsub|u>,B,D\<in\>L<rsup|2>> and use
    <eqref|eq:lem:proj-q2-symgrad-1> repeatedly to obtain
    <math|<around*|\<langle\>|B+D-\<pi\><around*|(|B+D|)>,A|\<rangle\>>=0>,
    <math|<around*|\<langle\>|B-\<pi\><around*|(|B|)>,A|\<rangle\>>=0> and
    <math|<around*|\<langle\>|D-\<pi\><around*|(|D|)>,A|\<rangle\>>=0>.
    Subtracting the last two expressions from the first we obtain
    <math|<around*|\<langle\>|\<pi\><around*|(|B|)>+\<pi\><around*|(|D|)>-\<pi\><around*|(|B+D|)>,A|\<rangle\>>=0>,
    in particular for <math|A=\<pi\><around*|(|B|)>+\<pi\><around*|(|D|)>-\<pi\><around*|(|B+D|)>\<in\>SG<rsub|u>>.
    But then:

    <\equation*>
      \<pi\><around*|(|B|)>+\<pi\><around*|(|D|)>=\<pi\><around*|(|B+D|)>.
    </equation*>

    For the multiplication by scalars let <math|a\<in\>\<bbb-R\>> and use
    <math|<around*|\<langle\>|B-\<pi\><around*|(|B|)>,A|\<rangle\>>=0>,
    <math|<around*|\<langle\>|a*B-\<pi\><around*|(|a*B|)>,A|\<rangle\>>=0>
    and <math|<around*|\<langle\>|<around*|(|1-a|)>*B-<around*|(|1-a|)>*\<pi\><around*|(|B|)>,A|\<rangle\>>=0>.
    Adding the first two equations and subtracting the third yields
    <math|<around*|\<langle\>|\<pi\><around*|(|a*B|)>-a*\<pi\><around*|(|B|)>,A|\<rangle\>>=0>
    for every <math|A> and the proof is finished.
  </proof>

  <\lemma>
    <label|lem:vanishing-strain-isometry>Let
    <math|<around*|(|u<rsub|\<theta\>>,v<rsub|\<theta\>>|)><rsub|\<theta\>\<gtr\>0>>
    be a sequence of three times differentiable functions over
    <math|\<omega\>> such that

    <\equation*>
      <grs> u<rsub|\<theta\>>+<tfrac|1|2>*\<nabla\>v<rsub|\<theta\>>\<otimes\>\<nabla\>v<rsub|\<theta\>>
      <below|\<longrightarrow\>|\<theta\>\<uparrow\>\<infty\>> 0<text| in
      >L<rsup|2><around*|(|\<omega\>|)>.
    </equation*>

    Then

    <\equation*>
      det \<nabla\><rsup|2> v<rsub|\<theta\>>
      <below|\<longrightarrow\>|\<theta\>\<uparrow\>\<infty\>> 0<text| in
      >H<rsup|-2><around*|(|\<omega\>|)>
    </equation*>

    and therefore in the sense of distributions too.
  </lemma>

  <\proof>
    We have for the components:

    <\equation*>
      u<rsub|\<theta\>1,1>+<tfrac|1|2>*v<rsup|2><rsub|\<theta\>,1>
      <above|\<longrightarrow\>|L<rsup|2>>
      0,<application-space|1em>u<rsub|\<theta\>2,2>+<tfrac|1|2>*v<rsup|2><rsub|\<theta\>,2>
      <above|\<longrightarrow\>|L<rsup|2>> 0,
    </equation*>

    <\equation*>
      <tfrac|1|2>*<around*|(|u<rsub|\<theta\>1,2>+u<rsub|\<theta\>2,1>|)>+<tfrac|1|2>*v<rsub|\<theta\>,1>*v<rsub|\<theta\>,2>
      <above|\<longrightarrow\>|L<rsup|2>> 0,
    </equation*>

    Taking two distributional derivatives

    <\equation*>
      u<rsub|\<theta\>1,122>+<tfrac|1|2>*<around*|(|v<rsup|2><rsub|\<theta\>,1>|)><rsub|,22>
      <above|\<longrightarrow\>|H<rsup|-2>>
      0,<application-space|1em>u<rsub|\<theta\>2,211>+<tfrac|1|2>*<around*|(|v<rsup|2><rsub|\<theta\>,2>|)><rsub|,11>
      <above|\<longrightarrow\>|H<rsup|-2>> 0,
    </equation*>

    <\equation*>
      -<around*|(|u<rsub|\<theta\>1,2>+u<rsub|\<theta\>2,1>|)><rsub|,12>-<around*|(|v<rsub|\<theta\>,1>*v<rsub|\<theta\>,2>|)><rsub|,12>
      <above|\<longrightarrow\>|H<rsup|-2>> 0.
    </equation*>

    Adding the left hand side of these expressions together yields
    <math|u<rsub|\<theta\>1,122>+u<rsub|\<theta\>2,211>-u<rsub|\<theta\>1,212>-u<rsub|\<theta\>2,112>+<around*|(|v<rsub|\<theta\>,1>*v<rsub|\<theta\>,12>|)><rsub|,2>+<around*|(|v<rsub|\<theta\>,2>*v<rsub|\<theta\>,21>|)><rsub|,1>-<around*|(|v<rsub|\<theta\>,11>*v<rsub|\<theta\>,2>+v<rsub|\<theta\>,1>*v<rsub|\<theta\>,21>|)><rsub|,2>=v<rsub|\<theta\>,21><rsup|2>-v<rsub|\<theta\>,11>*v<rsub|\<theta\>,22>=-det
    \<nabla\><rsup|2> v<rsub|\<theta\>>>, and the proof is concluded.
  </proof>

  <\lemma>
    <label|lem:convergence-in-distribution-of-det>If
    <math|\<nabla\>f<rsub|n>\<rightharpoonup\>\<nabla\>f> in
    <math|W<rsup|1,2><around*|(|\<omega\>;\<bbb-R\><rsup|2>|)>>, then
    <math|det \<nabla\><rsup|2> f<rsub|n>\<rightarrow\>det
    \<nabla\><rsup|2>f> in the sense of distributions.
  </lemma>

  <\proof>
    See <cite-detail|dacorogna_direct_2007|Theorem 8.20, p. 395>.
  </proof>

  <hrule>

  <section|Computing derivatives>

  <with-toc|hide-from-toc|<paragraph*|Second variation>With
  <math|w=<around*|(|u,v|)>,\<eta\>=<around*|(|\<varphi\>,\<psi\>|)>> and
  <math|A,B,C> as above we compute>

  <\eqnarray*>
    <tformat|<twith|table-hyphen|n>|<table|<row|<cell|\<delta\><rsup|2>
    I<around*|(|w;\<eta\>|)>>|<cell|=>|<cell|<frac|\<mathd\><rsup|2>|\<mathd\>\<varepsilon\><rsup|2>><move|\|<rsub|\<varepsilon\>=0>||-1.4spc>
    I<around*|(|w+\<varepsilon\>*\<eta\>|)>>>|<row|<cell|>|<cell|=>|<cell|<frac|\<theta\>|2>*<big|int><rsub|\<omega\>><frac|\<mathd\><rsup|2>|\<mathd\>\<varepsilon\><rsup|2>><move|\|<rsub|\<varepsilon\>=0>||-1.4spc>
    Q<rsub|2><around*|(|A+\<varepsilon\>*B+\<varepsilon\><rsup|2>*C|)>>>|<row|<cell|>|<cell|>|<cell|<space|1em>+<frac|1|24>*<big|int><rsub|\<omega\>><frac|\<mathd\><rsup|2>|\<mathd\>\<varepsilon\><rsup|2>><move|\|<rsub|\<varepsilon\>=0>||-1.4spc>
    Q<rsub|2><around*|(|\<nabla\><rsup|2>
    v-I+\<varepsilon\>*\<nabla\><rsup|2>\<psi\>|)>>>|<row|<cell|>|<cell|=>|<cell|\<theta\>*<big|int><rsub|\<omega\>><around*|[|2*Q<rsub|2><around*|[|A,C|]>+Q<rsub|2><around*|(|B|)>|]>+<frac|1|12>*<big|int><rsub|\<omega\>>Q<rsub|2><around*|(|\<nabla\><rsup|2>\<psi\>|)>>>|<row|<cell|>|<cell|=>|<cell|\<theta\>*<big|int><rsub|\<omega\>>Q<rsub|2><around*|[|<value|grs>
    u+<tfrac|1|2>*\<nabla\>v\<otimes\>\<nabla\>v,\<nabla\>\<psi\>\<otimes\>\<nabla\>\<psi\>|]>>>|<row|<cell|>|<cell|>|<cell|+\<theta\>*<big|int><rsub|\<omega\>>Q<rsub|2><around*|(|<grs>
    \<varphi\>+<around*|(|\<nabla\>v\<otimes\>\<nabla\>\<psi\>|)><rsub|sym>|)>+<frac|1|12>*<big|int><rsub|\<omega\>>Q<rsub|2><around*|(|\<nabla\><rsup|2>\<psi\>|)>.<eq-number><label|eq:second-variation-limit-energy>>>>>
  </eqnarray*>

  <hrule>

  <section|Common issues with finite element methods for
  plates><label|sec:fem-common-issues>

  Discretizations for lower dimensional theories can face complications due
  to the infamous <em|locking phenomena>. In a nutshell, these mean that as
  some parameter goes to zero, discrete solutions \Plock\Q to stiff states of
  lower, or even vanishing, bending or shearing than the analytic ones.

  A first rigorous definition of locking was proposed by
  <cite|babuska_locking_1992>, which can be (sloppily) rephrased as follows.
  Consider a continuous problem <math|inf<rsub|w\<in\>W>
  J<rsup|t><around*|(|w|)>> where <math|t\<rightarrow\>0> is a parameter like
  thickness or some other physical quantity. For suitable conforming discrete
  spaces <math|W<rsub|\<varepsilon\>>>, with
  <math|\<varepsilon\>\<rightarrow\>0> being the mesh size, employ the
  discretisation <math|inf<rsub|w<rsub|\<varepsilon\>>\<in\>W<rsub|\<varepsilon\>>>
  J<rsup|t><rsub|\<varepsilon\>><around*|(|w<rsub|\<varepsilon\>>|)>>. This
  discretisation is said to be <dfn|robust> when the solutions
  <math|<around*|\<\|\|\>|w<rsub|\<varepsilon\>><rsup|t>-w<rsup|t>|\<\|\|\>><rsub|W>\<rightarrow\>0>
  as <math|\<varepsilon\>\<rightarrow\>0>, <em|uniformly> in <math|t>. Non
  robust discretisations exhibit locking: for fixed <math|\<varepsilon\>>, as
  <math|t\<rightarrow\>0> the error increases.<\footnote>
    Of course, if <math|t> is fixed <math|\<varepsilon\>> is further
    decreased, the error will decrease again, and the asymptotic rate will be
    recovered, albeit with a \Plag\Q.
  </footnote>

  A relevant note for our discretisation is made in the same paper: typically
  models which allow for pure bending are affected by locking, while those
  which are \Pgeometrically rigid\Q (in the sense that no deformation of the
  midplane without it simultaneously stretching is possible) are not. Because
  our parameter <math|\<theta\>> moves us into a constrained pure bending
  regime as it increases, locking may be an issue.

  Historically, locking in lower dimensional models was first encountered as
  <math|C<rsup|0>> discretizations became popular in the 70s for
  Kirchhoff-Love plates. We will discuss instead Timoshenko beams
  <cite|prathap_finite_2001> as they are easier to explain from a modelling
  point of view in this context.<\footnote>
    <cite|babuska_locking_1992> use the heat equation for an orthotropic
    material with very different conductivity values (<math|1> and
    <math|1/t>) in two perpendicular directions. For decreasing mesh size
    <math|h> and constant polynomial degree <math|p> in a <math|H<rsup|1>>
    conforming discretisation the error increases unexpectedly as
    <math|t\<rightarrow\>0>. However, increasing <math|p> and fixing
    <math|h>, while again <math|t\<rightarrow\>0> solves the issue. This
    motivates us to work in <math|\<cal-S\><rsup|2>>, although it is known
    that this does not always solve the problem for plates
    <cite|prathap_finite_2001>.
  </footnote> To this end, let us study the energy for a <dfn|Timoshenko
  beam>:

  <\equation>
    <label|eq:timoshenko-beam>\<Pi\>=<big|int><rsub|0><rsup|L><around*|[|<tfrac|1|2>*b*\<theta\><rsub|,x><rsup|2>+<tfrac|1|2>*\<alpha\>*<around*|(|\<theta\>-w<rsub|,x>|)><rsup|2>-q*w|]>*\<mathd\>x,
  </equation>

  where <math|w=w<around*|(|x|)>> is the <dfn|transverse deflection> and
  <math|\<theta\>=\<theta\><around*|(|x|)>> is the <dfn|face rotation>
  (rotation of the normal) of the <dfn|neutral axis> (so
  <math|\<kappa\>=\<theta\><rsub|,x>> is its curvature), and
  <math|b<around|(|x|)>=E<around|(|x|)>*I<around|(|x|)>> is the product of
  <dfn|Young's modulus> <math|E> and the <dfn|area moment of inertia>
  <math|I> of the beam. Timoshenko beams allow for <dfn|shear>, i.e.
  rotations <math|\<theta\>> of the normal to the midplane not equal to
  <math|w<rsub|,x>>, which makes them suitable for the modelling of thick
  beams. The deviation <math|\<gamma\>=\<theta\>-w<rsub|,x>> (<dfn|shear
  strain>) is penalized by the <dfn|shear rigidity> <math|\<alpha\>>.

  <big-figure|<with|gr-mode|<tuple|group-edit|move>|gr-frame|<tuple|scale|1.00011cm|<tuple|0.512164gw|133352tmpt>>|gr-geometry|<tuple|geometry|0.550276par|0.40649par|center>|gr-grid|<tuple|empty>|gr-grid-old|<tuple|cartesian|<point|0|0>|1>|gr-edit-grid-aspect|<tuple|<tuple|axes|none>|<tuple|1|none>|<tuple|10|none>>|gr-edit-grid|<tuple|empty>|gr-edit-grid-old|<tuple|cartesian|<point|0|0>|1>|gr-line-width|0.5ln|gr-snap|<tuple>|gr-snap-distance|5px|<graphics||<with|magnify|1.70020163478609|line-width|0.5ln|<arc|<point|-0.230916931567843|1.60596120034801>|<point|-0.148544523091675|1.66862678369866>|<point|-0.0716667791258666|1.65538684153523>>>|<with|magnify|1.70020163478609|line-width|1.5ln|<line|<point|0.00972948200027172|-0.443145877184576>|<point|-0.160290681478337|0.406954940208467>>>|<with|magnify|1.70020163478609|line-width|0.5ln|<line|<point|-0.0148530081934062|-0.417772174625187>|<point|-0.253389126082989|1.78386755565662>>>|<with|magnify|1.70020163478609|line-width|1.5ln|<line|<point|-0.0644042840617977|-1.9653633395692>|<point|-0.0644042840617977|-0.945242358697551>>>|<with|magnify|1.70020163478609|line-width|0.5ln|<line|<point|-0.460940414233255|1.86426099999522>|<point|0.0218782806715506|-0.500243159750351>>>|<with|magnify|1.70020163478609|line-width|0.5ln|<arc|<point|-0.417624574091877|1.62792780546945>|<point|-0.258373813521362|1.78168865892043>|<point|-0.0606840123967198|1.787180042285>>>|<with|magnify|1.70020163478609|<arc|<point|-4.82496886146284|0.0748786221741004>|<point|1.63579735072429|0.584939112609927>|<point|5.03620062029646|1.43503993000297>>>|<with|magnify|1.70020163478609|<line|<point|-5.16500918842006|-1.11526252217616>|<point|5.03620062029646|-1.11526252217616>>>|<with|magnify|1.70020163478609|<arc|<point|-4.82496886146284|-0.605202031740334>|<point|1.63579735072429|-0.0951415413045082>|<point|5.03620062029646|0.754959276088535>>>|<with|magnify|1.70020163478609|dash-style|10|<arc|<point|-4.82496886146284|-0.265161704783117>|<point|1.63579735072429|0.244898785652709>|<point|5.03620062029646|1.09499960304575>>>|<with|magnify|1.70020163478609|line-width|0.5ln|<line|<point|-0.0644042840617977|-2.13538350304781>|<point|-0.0644042840617977|1.9451004204388>>>|<with|magnify|1.70020163478609|dash-style|10|<line|<point|-5.16500918842006|-1.45530284913338>|<point|5.03620062029646|-1.45530284913338>>>|<with|magnify|1.70020163478609|<line|<point|-5.16500918842006|-1.79534317609059>|<point|5.03620062029646|-1.79534317609059>>>|<math-at|w<rsub|,x>|<point|-0.9228453618972|2.20511019304381>>|<math-at|\<theta\>|<point|0.109082928586192|1.13926790256041>>|<with|line-width|0.5ln|<line|<point|-0.538448|2.07136>|<point|-0.228386947427598|1.8485081475235>>>|<with|line-width|0.5ln|<line|<point|0.0671396|1.36888>|<point|-0.131493009912614|1.57720512248154>>>>>|Deflection
  of a Timoshenko beam as depicted in <cite|quaglino_membrane_2012>. Shear
  strain is given as the difference between the midplane's rotation and its
  normal.>

  The functional <eqref|eq:timoshenko-beam> will recover the elementary
  Euler-Bernoulli beam theory as the shear rigidity
  <math|\<alpha\>\<rightarrow\>\<infty\>>, which happens as the beam becomes
  thinner, while also enforcing the pure bending Kirchhoff constraint that
  <math|\<gamma\>=0> at every point of the beam. In our previous notation,
  <math|t=\<alpha\><rsup|-1>>. Some computations substituting linear and
  quadratic polynomial approximations <math|<wide|\<theta\>|^>> and
  <math|<wide|w|^>> tell us the following (see
  <cite-detail|prathap_finite_2001|Ch. 5, 6> for the details):

  <\itemize-dot>
    <item>If one uses linear elements for these quantities, then, as
    <math|\<alpha\>\<rightarrow\>\<infty\>>, both predict values several
    orders of magnitude below the analytic solution. As a matter of fact, an
    inverse dependence on the number of elements is observed.

    <item>If quadratic elements are used instead, then a spurious constraint
    on the bending strain <math|<wide|\<kappa\>|^>> appears which locks it to
    a constant value and induces oscillations in the shear
    <math|<wide|\<gamma\>|^>>.

    <item>If instead <math|<wide|\<theta\>|^>> is assumed linear and
    <math|<wide|w|^>> quadratic (with some compatibility constraints), the
    shear strain <math|<wide|\<gamma\>|^>> is linear and not artificially
    constrained anymore, so that no locking happens.
  </itemize-dot>

  This simple example shows that finite element discretizations must pay
  special attention to the choice of function spaces for each of the unknown
  and any hidden (compatibility) constraints that may linger because of them.
  Naively increasing the number of dofs is not sufficient since unexpected
  effects can appear, like stress oscillations (point 2 above).

  The investigation of all the incarnations and ramifications of this and
  related phenomena can (and does) fill volumes, and we do not pretend to
  advance it here. As an introduction to the topic, the thesis
  <cite|quaglino_membrane_2012> provides a thorough and detailed analysis of
  locking in this and many other models.

  Another instance of unexpected behaviour is known as the Babu²ka paradox
  <cite|babuska_plate_1990>, again a failure to converge as expected, which
  can happen in e.g. the Kirchhoff model when both vertical and tangential
  displacements are fixed at the boundaries of a polygonal domain: these
  so-called \Phard\Q support constraints<\footnote>
    Cf. Section <inactive|<reference|sec:beams-blah-blah>> for the analogous
    definition for boundary conditions in beam models.
  </footnote> are not enforced in the same manner as in the continuous model
  because of the approximated domain.

  <subsection|Consequences for our discretisation>

  <todo|Doubtful: Our particular discretisation is safe because we don't
  solve for displacements and their derivatives simultaneously>. We try to
  alleviate any possible locking by using quadratic elements <todo|does this
  even make any sense?>. <todo|What about Lagrange multiplier stuff, see the
  fenics shells project>.

  Note however that our simulations cannot suffer from Babu²ka's paradox
  since we do not prescribe boundary conditions.

  <section|Random comments>

  \PThe spontaneous curvature of solid films gives rise to nontrivial effects
  such as the transition from spherical to elliptical deformation modes,
  which are characterized by the bifurcation of the spontaneous curvature
  when the internal bending moment <with|font-series|bold|or film plate size>
  reaches a critical value\Q <todo|check in numerics> <todo|Check triangle
  plates too!>

  \;

  \PLarge pre-strains in very thin layers tend to cause cylindrical shapes
  whereas smaller pre-strains in thicker layers lead to spherical caps, [26,
  32, 14, 15, 22, 13]. To explain this observation one argues that locally
  the energy is best released if a spherical shape is assumed. If, however,
  the aspect ratio is very small, i.e., the lateral dimensions are very large
  compared to the thickness, then this leads to geometric incompatibilities:
  non-zero Gauÿ curvature introduces a change of the metric which by far has
  too high elastic energy. In contrast, cylindrical shapes do not lead to
  such incompatibilities.\Q

  \;

  \PSince \<gamma\> \<gtr\> \<alpha\> \<minus\> 2, the in-plane components
  are indeed much smaller than the out-of-plane component. In his sense, the
  shape is to leading order described by v only\Q

  <\bibliography|bib|tm-alpha|thesis.bib>
    <\bib-list|5>
      <bibitem*|BP90><label|bib-babuska_plate_1990>I.<nbsp>Babu²ka<localize|
      and >J.<nbsp>Pitkäranta. <newblock>The plate paradox for hard and soft
      simple support. <newblock><with|font-shape|italic|SIAM Journal on
      Mathematical Analysis>, 21(3):551\U576, may 1990.<newblock>

      <bibitem*|BS92><label|bib-babuska_locking_1992>Ivo Babu²ka<localize|
      and >Manil Suri. <newblock>On Locking and Robustness in the Finite
      Element Method. <newblock><with|font-shape|italic|SIAM Journal on
      Numerical Analysis>, 29(5):1261\U1293, 1992.<newblock>

      <bibitem*|Dac07><label|bib-dacorogna_direct_2007>Bernard Dacorogna.
      <newblock><with|font-shape|italic|Direct Methods in the Calculus of
      Variations>. <newblock><localize|Number><nbsp>78<localize| in >Applied
      Mathematical Sciences. Springer, 2nd<localize| edition>, jan
      2007.<newblock>

      <bibitem*|Pra01><label|bib-prathap_finite_2001>Gangan Prathap.
      <newblock>Finite element analysis as computation.
      <newblock>2001.<newblock>

      <bibitem*|Qua12><label|bib-quaglino_membrane_2012>Alessio Quaglino.
      <newblock><with|font-shape|italic|Membrane Locking in Discrete Shell
      Theories>. <newblock>Doctoral dissertation, Georg-August-Universität
      Göttingen, Göttingen, may 2012.<newblock>
    </bib-list>
  </bibliography>
</body>

<\initial>
  <\collection>
    <associate|page-medium|paper>
    <associate|prog-scripts|python>
  </collection>
</initial>

<\references>
  <\collection>
    <associate|auto-1|<tuple|1|1>>
    <associate|auto-10|<tuple|6.1|8>>
    <associate|auto-11|<tuple|7|8>>
    <associate|auto-12|<tuple|7|?>>
    <associate|auto-2|<tuple|2|2>>
    <associate|auto-3|<tuple|3|3>>
    <associate|auto-4|<tuple|1|4>>
    <associate|auto-5|<tuple|4|4>>
    <associate|auto-6|<tuple|5|6>>
    <associate|auto-7|<tuple|5|6>>
    <associate|auto-8|<tuple|6|6>>
    <associate|auto-9|<tuple|2|7>>
    <associate|bib-babuska_locking_1992|<tuple|BS92|8>>
    <associate|bib-babuska_plate_1990|<tuple|BP90|8>>
    <associate|bib-dacorogna_direct_2007|<tuple|Dac07|8>>
    <associate|bib-prathap_finite_2001|<tuple|Pra01|8>>
    <associate|bib-quaglino_membrane_2012|<tuple|Qua12|8>>
    <associate|eq:lem:proj-q2-symgrad-1|<tuple|\<maltese\>|5>>
    <associate|eq:second-variation-limit-energy|<tuple|1|6>>
    <associate|eq:timoshenko-beam|<tuple|2|7>>
    <associate|footnote-1|<tuple|1|1>>
    <associate|footnote-2|<tuple|2|1>>
    <associate|footnote-3|<tuple|3|1>>
    <associate|footnote-4|<tuple|4|2>>
    <associate|footnote-5|<tuple|5|6>>
    <associate|footnote-6|<tuple|6|7>>
    <associate|footnote-7|<tuple|7|8>>
    <associate|footnr-1|<tuple|1|1>>
    <associate|footnr-2|<tuple|2|1>>
    <associate|footnr-3|<tuple|3|1>>
    <associate|footnr-4|<tuple|4|2>>
    <associate|footnr-5|<tuple|5|6>>
    <associate|footnr-6|<tuple|6|7>>
    <associate|footnr-7|<tuple|7|8>>
    <associate|lem:A1-dense-in-A0|<tuple|3|3>>
    <associate|lem:convergence-in-distribution-of-det|<tuple|6|6>>
    <associate|lem:proj-q2-symgrad|<tuple|4|4>>
    <associate|lem:some-properties-frobenius-norm|<tuple|1|2>>
    <associate|lem:vanishing-strain-isometry|<tuple|5|5>>
    <associate|sec:fem-common-issues|<tuple|6|6>>
    <associate|trace of product inequality|<tuple|3|3>>
    <associate|trace of the square root|<tuple|2|3>>
    <associate|trace positive for positive matrix|<tuple|1|3>>
  </collection>
</references>

<\auxiliary>
  <\collection>
    <\associate|bib>
      dacorogna_direct_2007

      babuska_locking_1992

      prathap_finite_2001

      babuska_locking_1992

      prathap_finite_2001

      quaglino_membrane_2012

      prathap_finite_2001

      quaglino_membrane_2012

      babuska_plate_1990
    </associate>
    <\associate|figure>
      <tuple|normal|<\surround|<hidden-binding|<tuple>|1>|>
        The proof of Lemma <reference|lem:A1-dense-in-A0>
      </surround>|<pageref|auto-4>>

      <tuple|normal|<surround|<hidden-binding|<tuple>|2>||Deflection of a
      Timoshenko beam as depicted in [<write|bib|quaglino_membrane_2012><reference|bib-quaglino_membrane_2012>].
      Shear strain is given as the difference between the midplane's rotation
      and its normal.>|<pageref|auto-9>>
    </associate>
    <\associate|hide-from-toc>
      <with|par-left|<quote|4tab>|Second variation
      <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-7><vspace|0.15fn>>
    </associate>
    <\associate|toc>
      <vspace*|1fn><with|font-series|<quote|bold>|math-font-series|<quote|bold>|1<space|2spc>Draft
      outline> <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-1><vspace|0.5fn>

      <vspace*|1fn><with|font-series|<quote|bold>|math-font-series|<quote|bold>|2<space|2spc>Properties
      of matrices> <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-2><vspace|0.5fn>

      <vspace*|1fn><with|font-series|<quote|bold>|math-font-series|<quote|bold>|3<space|2spc>Old
      density result> <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-3><vspace|0.5fn>

      <vspace*|1fn><with|font-series|<quote|bold>|math-font-series|<quote|bold>|4<space|2spc>Projection
      theorem and some lemmas> <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-5><vspace|0.5fn>

      <vspace*|1fn><with|font-series|<quote|bold>|math-font-series|<quote|bold>|5<space|2spc>Computing
      derivatives> <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-6><vspace|0.5fn>

      <vspace*|1fn><with|font-series|<quote|bold>|math-font-series|<quote|bold>|6<space|2spc>Common
      issues with finite element methods for plates>
      <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-8><vspace|0.5fn>

      <with|par-left|<quote|1tab>|6.1<space|2spc>Consequences for our
      discretisation <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-10>>

      <vspace*|1fn><with|font-series|<quote|bold>|math-font-series|<quote|bold>|Bibliography>
      <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-11><vspace|0.5fn>
    </associate>
  </collection>
</auxiliary>