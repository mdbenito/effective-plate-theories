<TeXmacs|1.99.5>

<style|generic>

<\body>
  <\hide-preamble>
    \;

    <assign|quotation|<\macro|body>
      <\padded>
        <\indent-both|<value|quote-left-indentation>|<value|quote-right-indentation>>
          <surround|<yes-indent>||<em|<arg|body>>>
        </indent-both>
      </padded>
    </macro>>
  </hide-preamble>

  <section*|Outline>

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

    Euler-Bernoulli, Kirchhoff, von Kármán (biography somewhere)
  </enumerate>

  <strong|Don't forget>

  <\itemize>
    <item><hlink|Notas para la defensa|Notas para la defensa.tm>.
  </itemize>

  <chapter|Lower dimensional models in elasticity>

  <section|Elasticity 101>

  <todo|Very quick intro to fix notation and nomenclature on elasticity.
  Continuum mechanics, hyperelastic materials, linear and nonlinear
  constitutive relations, variational approach.>

  <subsection|Some remarks on the conditions on the energy density>

  The simplest family of non linear hyperelastic models are the so-called
  <strong|Green - St-Venant> materials. In this model the strain law is not
  linearized, so that one uses Green - St-Venant's tensor
  <math|E<around*|(|\<nabla\>y|)>=<frac|1|2>*<around*|(|\<nabla\><rsup|\<top\>>y*\<nabla\>y-I|)>>,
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
  one of satisfying natural (from the technical point of view)
  <dfn|<math|p>-growth conditions>:

  <\eqnarray*>
    <tformat|<table|<row|<cell|W<around*|(|F|)>>|<cell|\<geqslant\>>|<cell|\<alpha\>*<around*|\||F|\|><rsup|p>-\<beta\>>>|<row|<cell|W<around*|(|F|)>>|<cell|\<leqslant\>>|<cell|C*<around*|(|1+<around*|\||F|\|><rsup|p>|)>.>>>>
  </eqnarray*>

  These provide (pre-)compactness of minimizing sequences and are essential
  in many proofs of existence so they have been assumed throughout the
  literature. However they fail to be satisfied in other very important
  cases. For instance <cite-detail|ciarlet_mathematical_1997|p. 349>
  coercivity is <em|not> satisfied by the energy density of a linearly
  elastic material

  <\equation*>
    W<around*|(|F|)>=c<rsub|1>*<around*|\||sym
    F|\|><rsup|2>+c<rsub|2>*<around*|(|tr F|)><rsup|2>
  </equation*>

  (although it does satisfy the growth condition from above for <math|p=2>).
  It was therefore of interest to relax conditions <inactive|<eqref|>> in
  some way, as was done in e.g. <cite|dal_maso_linearized_2002>.\ 

  <todo|what about mine>

  Note that frame indifference implies (<inactive|<cite-detail|ciarlet_elast|Ex
  3.7 and Thm 4.8-1>>) that <math|W> cannot be convex, so that the problem of
  minimising the funtionals <math|I<rsub|h>> under, say, Dirichlet boundary
  conditions, may have no solution. The fact that this is not relevant for
  <math|\<Gamma\>>-convergence, because it is only required that we have a
  \Pdiagonally infimizing sequence\Q is, <todo|as already mentioned> one of
  the key advantages of this method.

  <section|Dimension reduction in elasticity>

  Three-dimensional, non-linear elastic bodies under particular boundary
  conditions can be governed by very complicated, high order equations with
  no analytic solutions and unknown properties. It is true however that many
  physical applications exhibit a particularly simple structure, where one or
  two of the dimensions of the domain are relatively much larger than the
  other, or where loads are mainly exherted along some principal axis or
  plane. Here we focus on a particular class of them:<\footnote>
    The following paragraphs follow Ÿ20.2 of the plates course <todo|by...>
  </footnote>

  A <dfn|plate> is a three-dimensional elastic body with two special
  geometric features: <dfn|flatness> (the middle layer of the body is a
  plane) and <dfn|thinness> (one of its dimensions is \Pmuch smaller\Q than
  the other two).<\footnote>
    But not too much: extremely thin materials, like fabrics, are not
    modelled by the thin plate models.
  </footnote> It is of great practical interest to learn how these bodies
  (present e.g. in roofs, ship decks and bridges) behave under different
  types of loads and conditions.<\footnote>
    \ In this work we focus on the elastic regime for multilayered plates,
    leaving aside plastic, viscoelastic or any other effects.
  </footnote>

  If external loads act on the same plane as the midplane, one talks of
  <dfn|plane stress>: the stresses and strains remain planar and are
  uniformly distributed. When the strain / stress relation remains linear
  under the loads considered, so called <dfn|membrane models> are applicable.
  If however, loads are transversal to the midplane, in particular normal,
  the strains and stresses cease to be uniform across the midplane and so
  called <dfn|bending phenomena> become relevant. The resulting bending can
  occur without extension, i.e. no stretching or contraction of the midplane
  (<dfn|pure bending>) or with it (<dfn|membrane bending> or <dfn|shell-like>
  behaviour). An inmediate step further is to consider both in-plane and
  out-of-plane loads, leading to mixed membrane and bending behaviour,
  present e.g. in von Kármán models, which will build the focus of our
  attention in <todo|sections ...>

  These properties present the opportunity to pursue the development of lower
  dimensional models capturing all the relevant behaviour (e.g. stress
  distributions along a representative section of the body).

  In other words, given a true (physical, three dimensional) problem
  <math|P<rsub|r>>, the goal is to design a model, or <dfn|approximate
  problem> <math|P<rsub|a>> in a one- or two-dimensional setting, which
  within some parameter range and given accuracy approximates
  <math|P<rsub|r>>, in the sense that any solution <math|u<rsub|a>> retains
  the characteristics of solutions <math|u<rsub|r>> of <math|P<rsub|r>> which
  are relevant to the application.

  This reduced complexity provides both ease of <em|interpretation> and
  <em|computation>. Often, applications require not exact models, but
  <em|effective> ones, in the sense that they allow one to roughly predict
  how materials and structures behave under load, with as little computation
  as possible and with a reasonable understanding of what failure modes can
  be and why. For centuries this meant that analytically simple models were
  required, for which analytic (approximate) solutions could be computed.
  Nowadays, even with vast computing resources available (by today's
  standards anyway), many problems remain technically unmanageable if their
  dimension is not reduced.<\footnote>
    Think e.g. of fully three dimensional multiscale problems in CFD or
    electromagnetics which are tackled with sophisticated wavelet
    multiresolution / multigrid methods.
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

  There are of course drawbacks to lower dimensional models. Crucially they
  provide only approximations to the real problems and there are generally no
  rigorous estimates of the error made, nor rigorous procedures to assess
  their validity in specific applications. Also numerical methods, which in
  principle greatly benefit from the reduced number of degrees of freedom,
  need to be adapted to avoid issues like <em|locking>. <todo|see section on
  locking>

  <paragraph|Fundamental questions for low-dimensional models>

  From the standpoint of applications, the first question to address is that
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
    validity of linear elastic approximations (as opposed to nonlinear or
    elastoplastic). For just one example of this in the context of linearly
    elastic plate theories, see <inactive|<cite|arnold_>>.
  </footnote>

  At the core of both classical and current engineering approaches for the
  derivation of lower dimensional models it the technique of making
  principled a priori assumptions that the admissible displacement or stress
  fields are of some particular form. By this means theories like e.g.
  Bernoulli and Timoshenko beams, (linear / nonlinear) Kirchhoff-Love,
  Reissner and Midlin and von Kármán plate theories have been obtained.

  From a mathematician's point of view and starting from the classical
  equations of continuum mechanics at least two classical approaches for the
  derivation of lower dimensional theories for plates exist
  <cite|ciarlet_mathematical_1997>:

  <\itemize-dot>
    <item>Direct estimation of the difference between 3D solutions and some
    given 2D solution by means of embeddings or restrictions. This was done
    in the context of linear elasticity around the 1950-1970s.

    <item>Formal asymptotic method: starting from a weak formulation of the
    equations, in a (formal) series expansion of 3D displacements in terms of
    the (dimensionless) thickness of the plate <math|h>, higher order terms
    are discarded and <math|h> is sent to <math|0>. Then convergence of the
    \Pleading term of the expansion\Q <math|u<rsub|h>\<rightarrow\>u> is
    proved.
  </itemize-dot>

  An obvious mathematical question is that of rigorous justification of
  models obtained in such ways from first principles. Typically this means
  starting with the most general variational principle possible (minimization
  of the stored energy density of a general hyperelastic material under
  physically realistic conditions) and arriving at the lower dimensional
  theories by some notion of variational convergence.<\footnote>
    Note that this considers the classical equations of continuum mechanics
    as \Pfirst principles\Q. Another, perhaps more \Pfundamental\Q, approach
    is to go down to atomic interactions and their structural arrangements
    under given potentials. From this discrete setting limits are computed
    which directly lead to many continuous theories. For a linear example see
    <cite|schmidt_derivation_2009>.
  </footnote> At a high level, the task can be expressed as follows:\ 

  <\named-algorithm|(big picture)>
    Given an approximate problem <math|P<rsub|a>> construct a sequence of
    problems <math|<around*|(|P<rsub|h>|)><rsub|h\<rightarrow\>0>>,
    converging to the lower dimensional limit problem
    <math|P<rsub|0>=P<rsub|a>>, such that the solutions <math|u<rsub|h>> of
    <math|P<rsub|h>> converge to the solution <math|u<rsub|0>> of
    <math|P<rsub|0>>.
  </named-algorithm>

  One must of course define in which sense these objects converge or are
  close to each other, and work around the difficulty that the problems
  <math|P<rsub|h>> may lack solutions.

  It is because of this broad scheme that the notion of
  <math|\<Gamma\>>-convergence is so useful. Roughly speaking, if
  <math|P<rsub|h>> and <math|P<rsub|0>> are rewritten as minimisation
  problems, <math|\<Gamma\>>-convergence of <math|P<rsub|h>> to
  <math|P<rsub|0>> implies convergence of (approximate) minimisers
  <math|u<rsub|h>> to the miminiser <math|u<rsub|0>>. Note however that this
  does not provide any fine estimates on the proximity of <math|u<rsub|0>> to
  <math|u<rsub|r>> (or of <math|P<rsub|0>> to <math|P<rsub|r>> for that
  matter).<\footnote>
    Other the following \Ptrivial\Q one: if the real problem <math|P<rsub|r>>
    is included in the sequence <math|<around*|(|P<rsub|h>|)><rsub|h\<rightarrow\>0>>,
    \ i.e. <math|r=h<rsup|<around*|(|r|)>>> for some
    <math|h<rsup|<around*|(|r|)>>\<ll\>1>, then
    <math|<around*|\<\|\|\>|u<rsub|r>-u<rsub|0>|\<\|\|\>>\<leqslant\><around*|\<\|\|\>|u<rsub|r>-u<rsub|h<rsup|<around*|(|r|)>>>|\<\|\|\>>+<around*|\<\|\|\>|u<rsub|h<rsup|<around*|(|r|)>>>-u<rsub|0>|\<\|\|\>>=<around*|\<\|\|\>|u<rsub|h<rsup|<around*|(|r|)>>>-u<rsub|0>|\<\|\|\>>\<less\>\<varepsilon\>>
    if <math|h<rsup|<around*|(|r|)>>> is small enough.
    <cite|paroni_variational_2015> suggest including doing this
    systematically for the design of non-standard sequences <math|P<rsub|h>>
    yielding both common and novel limit models. Note that their proposal
    highlights the fact that <math|\<Gamma\>>-convergence results are only
    mathematically rigorous ways of obtaining a particular set of equations
    from another, but this does not mean that neither of them are physically
    sound.
  </footnote>

  <subsection|A minimal setting>

  To fix ideas and notation, we will consider the following bare-bones setup:

  A domain <math|\<Omega\><rsub|h>=\<omega\>\<times\><around*|(|-h/2,h/2|)>\<subset\>\<bbb-R\><rsup|3>>,
  the \P<dfn|physical plate>\Q is identified with a hyperelastic body of
  height <math|h> \Pmuch smaller\Q than the lengths of the sides of
  <math|\<omega\>>.<\footnote>
    Typical values here are <math|h=10<rsup|-2>> or <math|h=10<rsup|-3>>,
    depending on applications.
  </footnote> The plane domain <math|\<omega\>\<times\><around*|{|0|}>\<subset\>\<bbb-R\><rsup|2>>
  constitutes the <dfn|mid-layer> of the plate. In order to avoid working on
  a varying domain later, a rescaling <math|x<rsub|3>=z<rsub|3>/h> is
  performed to obtain a fixed <math|\<Omega\><rsub|1>> and we consider
  instead of a deformation <math|y:\<Omega\><rsub|h>\<rightarrow\>\<bbb-R\><rsup|3>>,
  the <dfn|rescaled> ones <math|y<rsub|h>:\<Omega\><rsub|1>\<rightarrow\>\<bbb-R\><rsup|3>>.
  We assume that the body has a (possibly non-homogeneous) stored energy
  density <math|W> (precise conditions on <math|W> will be specified later)
  and total <dfn|energy per unit volume><\footnote>
    We will mostly not consider body forces for simplicity.
  </footnote>

  <\equation*>
    J<rsub|h><around*|(|y|)>=<frac|1|h>*<big|int><rsub|\<Omega\><rsub|1>>W<around*|(|x,\<nabla\><rsub|h>y|)>*\<mathd\>x,
  </equation*>

  where <math|\<nabla\><rsub|h>=<around*|(|\<partial\><rsub|1>,\<partial\><rsub|2>,\<partial\><rsub|3>/h|)>>
  is the gradient operator resulting after the change of coordinates. We are
  therefore interested in minimal energy deformations for <math|J<rsub|h>>
  and in their properties. By letting <math|h\<rightarrow\>0> it is hoped to
  recover a lower dimensional functional whose minimisers solve the equations
  of known or novel models <math|P<rsub|a>>.

  <subsection|Previous work>

  The literature on the derivation of effective theories via
  <math|\<Gamma\>>-convergence is vast, so we will focus on a few cornerstone
  papers, and briefly mention others.

  <subsubsection|Linear models>

  One of the first papers to apply <math|\<Gamma\>>-convergence to limit
  theories in linear elasticity was <cite|acerbi_thin_1988>, where the
  authors obtain theories for linearly elastic plates embedded in elastic
  bodies under a range of scalings of the plate's energy. However, because
  they assume convex stored energy densities (and therefore not frame
  indifferent) and consider energies particular to the embedding problem with
  an additional term for the surrounding body, they do not recover the
  classical Kirchhoff-Love limits nor strong convergence of solutions
  (<cite-detail|ciarlet_mathematical_1997|Ÿ1.11>).

  Some of those issues were addressed later in
  <cite|anzellotti_dimension_1994>. Jumping to more recent results in the
  linearly elastic field, we find e.g. justifications of Timoshenko's beam
  theory <cite|falach_justification_2015>, of Reissner-Mindling plates
  <cite|paroni_justification_2007> and of some polymer gel models
  <cite|paroni_linear_2017>.

  Finally, although not an example of lower dimensional theory,
  <cite|dal_maso_linearized_2002> is interesting for obtaining 3D linear
  elasticity from the non linear case, using the geometric rigidity result
  from <cite|friesecke_theorem_2002> (see below). This is done under a strong
  coercivity assumption (<math|p=2>) which is relaxed later in
  <cite|agostiniani_linear_2012> to a setting relevant in more applications
  (<math|p=2> close to <math|SO<around*|(|3|)>> and
  <math|1\<less\>p\<leqslant\>2> far from it).

  <subsubsection|Nonlinear models>

  Perhaps the first work to derive a non linearly elastic, lower dimensional
  theory with a solid analysis using variational convergence was
  <cite|acerbi_variational_1991> for the case of strings. In the context of
  nonlinear plates it is perhaps most ilustrative to analyze past
  developments at each scaling of the rescaled functionals (recall that we
  have rescaled the domain so we are considering energy per unit volume
  <math|J<rsub|h>=<frac|1|h>*J>)

  <\equation*>
    J<rsup|\<beta\>><rsub|h><around*|(|y|)>=<frac|1|h<rsup|\<beta\>+1>>*<big|int><rsub|\<Omega\><rsub|1>>W<around*|(|\<nabla\>y|)>
  </equation*>

  <paragraph|<math|\<beta\>=0>:><cite|le_dret_nonlinear_1995> is the first
  derivation of a nonlinear plate theory, inspired on the work in
  <cite|acerbi_variational_1991>: a <dfn|large deformation>,<\footnote>
    After de-scaling deformations are <math|\<cal-O\><around*|(|h|)>>.
  </footnote> <dfn|frame-indifferent>,<\footnote>
    Note that, as we do later, they define frame indifference
    <math|W<around*|(|R*F|)>=W<around*|(|F*R|)>> to hold not for all test
    matrices <math|R> with <math|det R\<gtr\>0>, but under the stronger
    condition that <math|R\<in\>SO<around*|(|3|)>>, the subgroup of real
    orthogonal matrices with positive determinant.
  </footnote> <dfn|non-linear membrane theory>, whose characteristic property
  is that \Pnonlinear membranes offer no resistance to crumpling\Q. This is
  proved by characterising a subset of deformations corresponding to
  crumpling in the kernel of the limit stored energy function.

  <paragraph|<math|\<beta\>\<in\><around*|(|0,1|)>>:><todo|(constrained
  membrane)>

  <paragraph|<math|\<beta\>\<in\><around*|[|1,2|)>>:><todo|hic sunt draconis,
  crumpling, the magic number 5/3 or whatever...>

  <paragraph|<math|\<beta\>=2>:><cite|friesecke_theorem_2002> prove a
  fundamental geometric rigidity estimate which carries Korn's inequality to
  the nonlinear setting and utilize it to obtain the non-linear Kirchhoff
  theory of pure bending under an isometry constraint. This estimate is at
  the core of most of the later developments in this area.

  The study of prestrained plates in this regime begins in
  <cite|schmidt_minimal_2007> using the techniques in
  <cite|friesecke_hierarchy_2006|pakzad_sobolev_2004>. The essential ansätze
  are that the stored energies are given either as
  <math|W<around*|(|x<rsub|3>;F|)>=W<rsub|0><around*|(|a<rsub|0><around*|(|x<rsub|3>|)><rsup|-1>*F|)>>
  or as <math|W<around*|(|x<rsub|3>;F|)>=W<rsub|0><around*|(|<around*|(|1+h*f<around*|(|x<rsub|3>/h|)>|)><rsup|-1>*F|)>>,
  which can be thought to model respectively thermal stress on a single
  material and stresses in multilayered films due to mismatching energy wells
  (for small <math|h> and at each <math|x<rsub|3>>, <math|W> vanishes for
  matrices <math|F> roughly in <math|<around*|(|1+h*f<around*|(|x<rsub|3>/h|)>|)>SO<around*|(|3|)>>).

  Note that here <math|W<rsub|0>> does not depend on the out-of-plane
  coordinate so that elastic parameters remain constant along this direction.
  As a natural continuation, <cite|schmidt_plate_2007> extends this work with
  stored energy densities depending on the out-of-plane coordinate
  <math|W<around*|(|x<rsub|3>;F|)>=W<around*|(|x<rsub|3>;F*<around*|(|I+h*B<rsup|h><around*|(|x<rsub|3>|)>|)>|)>>,
  thus enabling models of true multilayered materials.

  <paragraph|<math|\<beta\>\<in\><around*|[|2,\<infty\>|)>>:>In their seminal
  paper <cite|friesecke_hierarchy_2006>, the authors exploit the quantitative
  geometric rigidity estimate of <cite|friesecke_theorem_2002> in a
  systematic investigation of limits for the whole range of scalings
  <math|\<beta\>\<in\><around*|[|2,\<infty\>|)>>. They also provide a
  thorough (albeit succint) overview of the state of the art around 2006.

  <paragraph|<math|\<beta\>=4>:>Very closely related to our work in an
  interpolating theory (see <todo|Chapter...>), <cite|lewicka_foppl-von_2011>
  derive the von Kármán equations for prestressed plates. They assume the
  domains <math|\<Omega\><rsub|h>> to \Pundergo a growth process\Q, described
  by a smooth tensor <math|a<rsub|h>> with <math|det
  a<rsub|h><around*|(|x|)>\<gtr\>0>. This tensor is postulated to be one of
  the factors in a multiplicative decomposition of the deformation gradient:
  <math|\<nabla\>y=F*a<rsub|h>> and to have the decomposition
  <math|a<rsub|h><around*|(|x<rprime|'>,x<rsub|3>|)>=Id+h<rsup|2>*\<epsilon\><rsub|g><around*|(|x<rprime|'>|)>+h*x<rsub|3>*\<kappa\><rsub|g><around*|(|x<rprime|'>|)>>,
  with the scalings relevant for the von Kármán regime: <math|h<rsup|2>> for
  in-plane and <math|h> for out-of-plane displacements. The stored energy
  density <math|W<around*|(|\<cdot\>|)>> is then taken to depend only on
  <math|F=\<nabla\>y*<around*|(|a<rsub|h>|)><rsup|-1>>. Note that this
  generalizes our setting in the case <math|\<alpha\>=3,\<beta\>=4> since we
  take <math|F=\<nabla\>y*Z<rsup|h>>, with
  <math|Z<rsup|h>=I+h<rsup|\<alpha\>-1>*B<rsup|h><around*|(|x<rsub|3>|)>>,
  <math|<around*|\<\|\|\>|B<rsup|h>|\<\|\|\>><rsub|\<infty\>>\<leqslant\>C>
  and for <math|h> small enough there exists
  <math|a<rsub|h>\<assign\><around*|(|Z<rsup|h>|)><rsup|-1>>.

  <subsubsection|A remark on shell theories>

  Although we will always work with flat reference configurations, it is
  noteworthy that the prestressed reference state that we consider, which is
  due to an energy well for the stored energy density which shifts with the
  out-of-plane coordinate, can be considered in the framework of
  non-euclidean reference metrics or <dfn|shells>.

  Shell models have of course attracted much attention and as a matter of
  fact, much of the program described above has been carried through for them
  as well. A complete reference in the spirit of
  <cite|friesecke_hierarchy_2006>, is <cite|lewicka_infinite_2009>, which
  gathers known results for <math|\<beta\>\<geqslant\>2>. Closer to our
  interpolating theory, <cite|lewicka_models_2014> continue the work in
  <cite|lewicka_foppl-von_2011> that we mentioned above and obtain a family
  of theories for residually strained thin shells parametrized by an
  additional \Pshallowness parameter\Q also in the von Kármán regime.

  <subsection|About about about>

  The main contribution of this thesis is an extension of
  <cite|schmidt_plate_2007> to the whole hierarchy of models for
  <math|\<beta\>\<geqslant\>2>, \ built upon the core results in
  <cite|friesecke_hierarchy_2006>, see <todo|Chapter ...>.

  We also prove the existence of an intermediate von Kármán regime at
  <math|\<beta\>=4> parametrised by a scalar <math|\<theta\>\<geqslant\>0>
  interpolating the neighbouring ones <math|\<beta\>\<less\>4> (linearised
  Kirchhoff) and <math|\<beta\>\<gtr\>4> (linearised von Kármán). In the
  simplest case of <math|x<rsub|3>>-independent stored energy density and
  linear internal mismatch, the functional obtained is (see <todo|Notation>)

  <\equation*>
    \<cal-I\><rsup|\<theta\>><rsub|vK><around*|(|u,v|)>=<frac|\<theta\>|2>*<big|int><rsub|\<omega\>>Q<rsub|2><around|(|<grs>
    u+<tfrac|1|2>*\<nabla\>v\<otimes\>\<nabla\>v|)>*\<mathd\>x+<frac|1|24><big|int><rsub|\<omega\>>Q<rsub|2><around*|(|\<nabla\><rsup|2>v-I|)>*\<mathd\>x,
  </equation*>

  where <math|Q<rsub|2>> is the quadratic form of linear
  elasticity.<\footnote>
    For instance in an isotropic material this can be the Fröbenius norm for
    adequately chosen Lamé constants.
  </footnote> As can be seen, this incorporates both membrane and bending
  energy terms so that one expects the parameter <math|\<theta\>> to
  \Pswitch\Q between minimising configurations for one and the other at some
  critical value <math|\<theta\><rsub|c>\<gtr\>0>. In <todo|Section ...> we
  characterise minimisers for <math|\<beta\>\<less\>4> and
  <math|\<beta\>\<gtr\>4> and are able to prove uniqueness in the case
  <math|\<beta\>=4> under the assumption that we are \Pclose\Q
  (<math|\<theta\>\<ll\>1>) to the linearised regime <math|\<beta\>\<gtr\>4>.
  To provide some empirical evidence of this switching behaviour we conduct
  numerical experiments, detailed in <todo|Chapter >.

  <chapter|A hierarchy of multilayer plate models>

  Intro + setup. Hierarchy theorems. Proofs. Interpolating theory and
  convergence.

  <chapter|Properties and characterisation of minimisers>

  Section 5 of step3.tm.

  A conjecture on the structure of minimal energy configurations for
  <math|\<cal-I\><rsup|\<theta\>><rsub|vK>>.

  Existence, uniqueness and global properties for <math|\<theta\>\<ll\>1>.

  \;

  \;

  <\bibliography|bib|tm-alpha|thesis.bib>
    <\bib-list|20>
      <bibitem*|ABP88><label|bib-acerbi_thin_1988>E.<nbsp>Acerbi,
      G.<nbsp>Buttazzo<localize|, and >D.<nbsp>Percivale.<newblock> Thin
      inclusions in linear elasticity: a variational approach.<newblock>
      <with|font-shape|italic|Journal für die reine und angewandte
      Mathematik>, 386:99\U115, 1988.<newblock>

      <bibitem*|ABP91><label|bib-acerbi_variational_1991>Emilio Acerbi,
      Giuseppe Buttazzo<localize|, and >Danilo Percivale.<newblock> A
      variational definition of the strain energy for an elastic
      string.<newblock> <with|font-shape|italic|Journal of Elasticity>,
      25(2):137\U148, mar 1991.<newblock>

      <bibitem*|ABP94><label|bib-anzellotti_dimension_1994>G.<nbsp>Anzellotti,
      S.<nbsp>Baldo<localize|, and >D.<nbsp>Percivale.<newblock> Dimension
      reduction in variational problems, asymptotic development in
      <math|\<Gamma\>>-convergence and thin structures in
      elasticity.<newblock> <with|font-shape|italic|Asymptotic Analysis>,
      9(1):61\U100, jan 1994.<newblock>

      <bibitem*|ADD12><label|bib-agostiniani_linear_2012>Virginia
      Agostiniani, Gianni Dal Maso<localize|, and >Antonio
      Desimone.<newblock> Linear elasticity obtained from finite elasticity
      by <math|\<Gamma\>>-convergence under weak coerciveness
      conditions.<newblock> <with|font-shape|italic|Annales de l'Institut
      Henri Poincaré. Analyse non linéaire>, 29:715\U735, 2012.<newblock>

      <bibitem*|Cia97><label|bib-ciarlet_mathematical_1997>Philippe<nbsp>G.<nbsp>Ciarlet.<newblock>
      <with|font-shape|italic|Mathematical elasticity: theory of plates>,
      <localize|volume><nbsp>2<localize| of ><with|font-shape|italic|Studies
      in Mathematics and its Applications>.<newblock> North-Holland,
      1997.<newblock>

      <bibitem*|DNP02><label|bib-dal_maso_linearized_2002>G.<nbsp>Dal Maso,
      M.<nbsp>Negri<localize|, and >D.<nbsp>Percivale.<newblock> Linearized
      Elasticity as <math|\<Gamma\>>-Limit of Finite Elasticity.<newblock>
      <with|font-shape|italic|Set-Valued Analysis>, 10(2-3):165\U183,
      2002.<newblock>

      <bibitem*|FJM02><label|bib-friesecke_theorem_2002>Gero Friesecke,
      Richard<nbsp>D.<nbsp>James<localize|, and >Stefan Müller.<newblock> A
      theorem on geometric rigidity and the derivation of nonlinear plate
      theory from three-dimensional elasticity.<newblock>
      <with|font-shape|italic|Communications on Pure and Applied
      Mathematics>, 55(11):1461\U1506, 2002.<newblock>

      <bibitem*|FJM06><label|bib-friesecke_hierarchy_2006>Gero Friesecke,
      Richard<nbsp>D.<nbsp>James<localize|, and >Stefan Müller.<newblock> A
      hierarchy of plate models derived from nonlinear elasticity by
      $\\Gamma$-convergence.<newblock> <with|font-shape|italic|Archive for
      Rational Mechanics and Analysis>, 180(2):183\U236, may 2006.<newblock>

      <bibitem*|FPP15><label|bib-falach_justification_2015>Lior Falach,
      Roberto Paroni<localize|, and >Paolo Podio-Guidugli.<newblock> A
      justification of the Timoshenko beam model through
      \<gamma\>-convergence.<newblock> <with|font-shape|italic|Analysis and
      Applications>, 15(02):261\U277, aug 2015.<newblock>
      ArXiv:1502.01552.<newblock>

      <bibitem*|LMP11><label|bib-lewicka_foppl-von_2011>Marta Lewicka,
      L.<nbsp>Mahadevan<localize|, and >Mohammad<nbsp>Reza Pakzad.<newblock>
      The Föppl-von Kármán equations for plates with incompatible
      strains.<newblock> <with|font-shape|italic|Proceedings of the Royal
      Society of London. Series A. Mathematical, Physical and Engineering
      Sciences>, 467(2126):402\U426, 2011.<newblock>

      <bibitem*|LMP14><label|bib-lewicka_models_2014>Marta Lewicka,
      L.<nbsp>Mahadevan<localize|, and >Mohammad<nbsp>Reza Pakzad.<newblock>
      Models for elastic shells with incompatible strains.<newblock>
      <with|font-shape|italic|Proceedings of the Royal Society A:
      Mathematical, Physical and Engineering Science>, 470(2165):20130604,
      may 2014.<newblock>

      <bibitem*|LP09><label|bib-lewicka_infinite_2009>Marta Lewicka<localize|
      and >Reza Pakzad.<newblock> The infinite hierarchy of elastic shell
      models: some recent results and a conjecture.<newblock>
      <with|font-shape|italic|ArXiv:0907.1585 [math]>, jul 2009.<newblock>

      <bibitem*|LR95><label|bib-le_dret_nonlinear_1995>Hervé Le
      Dret<localize| and >Annie Raoult.<newblock> The nonlinear membrane
      model as variational limit of nonlinear three-dimensional
      elasticity.<newblock> <with|font-shape|italic|Journal de mathématiques
      pures et appliquées>, 74(6):549\U578, 1995.<newblock>

      <bibitem*|Pak04><label|bib-pakzad_sobolev_2004>Mohammad<nbsp>Reza
      Pakzad.<newblock> On the Sobolev space of isometric
      immersions.<newblock> <with|font-shape|italic|Journal of Differential
      Geometry>, 66(1):47\U69, jan 2004.<newblock> Mathematical Reviews
      number (MathSciNet) MR2128713, Zentralblatt MATH
      identifier1064.58009.<newblock>

      <bibitem*|PP15><label|bib-paroni_variational_2015>Roberto
      Paroni<localize| and >Paolo Podio-Guidugli.<newblock> On variational
      dimension reduction in structure mechanics.<newblock>
      <with|font-shape|italic|Journal of Elasticity>, 118(1):1\U13, jan
      2015.<newblock>

      <bibitem*|PPT07><label|bib-paroni_justification_2007>Roberto Paroni,
      Paolo Podio-Guidugli<localize|, and >Giuseppe Tomassetti.<newblock> A
      justification of the reissner\Umindlin plate theory through variational
      convergence.<newblock> <with|font-shape|italic|Analysis and
      Applications>, 05(02):165\U182, apr 2007.<newblock>

      <bibitem*|PT17><label|bib-paroni_linear_2017>Roberto Paroni<localize|
      and >Giuseppe Tomassetti.<newblock> Linear models for thin plates of
      polymer gels.<newblock> <with|font-shape|italic|Mathematics and
      Mechanics of Solids>, <localize|page >-1563840332, mar 2017.<newblock>
      ArXiv:1702.03795.<newblock>

      <bibitem*|Sch07a><label|bib-schmidt_minimal_2007>Bernd
      Schmidt.<newblock> Minimal energy configurations of strained
      multi-layers.<newblock> <with|font-shape|italic|Calculus of Variations
      and Partial Differential Equations>, 30(4):477\U497, dec
      2007.<newblock>

      <bibitem*|Sch07b><label|bib-schmidt_plate_2007>Bernd Schmidt.<newblock>
      Plate theory for stressed heterogeneous multilayers of finite bending
      energy.<newblock> <with|font-shape|italic|Journal de Mathématiques
      Pures et Appliquées>, 88(1):107\U122, jul 2007.<newblock>

      <bibitem*|Sch09><label|bib-schmidt_derivation_2009>Bernd
      Schmidt.<newblock> On the derivation of linear elasticity from
      atomistic models.<newblock> <with|font-shape|italic|Networks and
      heterogeneous media>, 4(4):789\U812, dec 2009.<newblock>
    </bib-list>
  </bibliography>

  \;
</body>

<\initial>
  <\collection>
    <associate|font|stix>
    <associate|font-base-size|11>
    <associate|info-flag|none>
    <associate|math-font|math-stix>
    <associate|page-medium|papyrus>
  </collection>
</initial>

<\attachments>
  <\collection>
    <\associate|bib-bibliography>
      <\db-entry|+YZWCVLlCXgEFF2|book|ciarlet_mathematical_1997>
        <db-field|contributor|miguel>

        <db-field|modus|imported>

        <db-field|date|1510058264>
      <|db-entry>
        <db-field|author|Philippe G. <name|Ciarlet>>

        <db-field|title|Mathematical elasticity: theory of plates>

        <db-field|publisher|North-Holland>

        <db-field|year|1997>

        <db-field|volume|2>

        <db-field|number|27>

        <db-field|series|Studies in Mathematics and its Applications>

        <db-field|isbn|978-0-444-82570-4>

        <db-field|shorttitle|Theory of plates>

        <db-field|url|<slink|http://www.sciencedirect.com/science/bookseries/01682024/27>>

        <db-field|abstract|The objective of Volume II is to show how
        asymptotic methods, with the thickness as the small parameter, indeed
        provide a powerful means of justifying two-dimensional plate
        theories. More specifically, without any recourse to any a priori
        assumptions of a geometrical or mechanical nature, it is shown that
        in the linear case, the three-dimensional displacements, once
        properly scaled, converge in H1 towards a limit that satisfies the
        well-known two-dimensional equations of the linear Kirchhoff-Love
        theory; the convergence of stress is also established.In the
        nonlinear case, again after ad hoc scalings have been performed, it
        is shown that the leading term of a formal asymptotic expansion of
        the three-dimensional solution satisfies well-known two-dimensional
        equations, such as those of the nonlinear Kirchhoff-Love theory, or
        the von Kármán equations. Special attention is also given to the
        first convergence result obtained in this case, which leads to
        two-dimensional large deformation, frame-indifferent, nonlinear
        membrane theories. It is also demonstrated that asymptotic methods
        can likewise be used for justifying other lower-dimensional equations
        of elastic shallow shells, and the coupled pluri-dimensional
        equations of elastic multi-structures, i.e., structures with
        junctions. In each case, the existence, uniqueness or multiplicity,
        and regularity of solutions to the limit equations obtained in this
        fashion are also studied.>

        <db-field|language|English>

        <db-field|urldate|2014-03-12>

        <db-field|file|Ciarlet - 1997 - Mathematical Elasticity Theory of
        Plates.pdf:/Users/miguel/Library/Application
        Support/Zotero/Profiles/1fz1fwch.default/zotero/storage/FW8VT5UW/Ciarlet
        - 1997 - Mathematical Elasticity Theory of
        Plates.pdf:application/pdf>
      </db-entry>

      <\db-entry|+YZWCVLlCXgEFFP|article|le_dret_modemembraine_1993>
        <db-field|contributor|miguel>

        <db-field|modus|imported>

        <db-field|date|1510058265>
      <|db-entry>
        <db-field|author|Hervé <name|Le Dret><name-sep>Annie <name|Raoult>>

        <db-field|title|Le modèle de membraine non linéaire comme limite
        variationnelle de l'élasticité non linéaire tridimensionelle>

        <db-field|journal|Comptes Rendus de l'Académie de Sciences de Paris>

        <db-field|year|1993>

        <db-field|volume|317>

        <db-field|pages|221\U226>

        <db-field|series|I>

        <db-field|url|<slink|http://gallica.bnf.fr/ark:/12148/bpt6k5808224h/f225.image>>

        <db-field|abstract|On considère un corps tridimensionnel cylindrique
        formé d'un matériau hyperélastique non linéaire dont on fait tendre
        l'épaisseur vers zéro. On montre, sous des hypothèses appropriées sur
        l'ordre de grandeur des forces appliquées, que les déformations qui
        minimisent l'énergie totale convergent vers des déformations qui
        minimisent une énergie de membrane non linéaire. La convergence a
        lieu au sens de la topologie faible d'un espace de Sobolev. L'énergie
        de membrane non linéaire est obtenue en calculant la T-limite des
        énergies tridimensionnelles.>

        <db-field|language|French>

        <db-field|file|Le Dret and Raoult - 1993 - Le modèle de membraine non
        linéaire comme limite v.pdf:/Users/miguel/Library/Application
        Support/Zotero/Profiles/1fz1fwch.default/zotero/storage/Q4EKB8MU/Le
        Dret and Raoult - 1993 - Le modèle de membraine non linéaire comme
        limite v.pdf:application/pdf>
      </db-entry>

      <\db-entry|+YZWCVLlCXgEFFM|article|lewicka_foppl-von_2011>
        <db-field|contributor|miguel>

        <db-field|modus|imported>

        <db-field|date|1510058265>
      <|db-entry>
        <db-field|author|Marta <name|Lewicka><name-sep>L.
        <name|Mahadevan><name-sep>Mohammad Reza <name|Pakzad>>

        <db-field|title|The Föppl-von Kármán equations for plates with
        incompatible strains>

        <db-field|journal|Proceedings of the Royal Society of London. Series
        A. Mathematical, Physical and Engineering Sciences>

        <db-field|year|2011>

        <db-field|volume|467>

        <db-field|number|2126>

        <db-field|pages|402\U426>

        <db-field|note|MSC2010: 74K20 = Plates (solid mechanics) MSC2010:
        74B20 = Nonlinear elasticity MSC2010: 74G65 = Energy minimization
        (equilibrium problems in solid mechanics) MSC2010: 35B27 =
        Homogenization; equations in media with periodic structure (PDE)
        MSC2010: 35Q74 = PDEs in connection with mechanics of deformable
        solids>

        <db-field|issn|1364-5021; 1471-2946/e>

        <db-field|url|<slink|http://zbmath.org/?q=an:1219.74027>>

        <db-field|doi|10.1098/rspa.2010.0138>

        <db-field|abstract|We provide a derivation of the Föppl-von Kármán
        equations for the shape of and stresses in an elastic plate with
        incompatible or residual strains. These might arise from a range of
        causes: inhomogeneous growth, plastic deformation, swelling or
        shrinkage driven by solvent absorption. Our analysis gives rigorous
        bounds on the convergence of the three-dimensional equations of
        elasticity to the low-dimensional description embodied in the
        plate-like description of laminae and thus justifies a recent
        formulation of the problem to the shape of growing leaves. It also
        formalizes a procedure that can be used to derive other
        low-dimensional descriptions of active materials with complex
        non-Euclidean geometries.>

        <db-field|language|English>

        <db-field|urldate|2014-03-10>

        <db-field|keywords|importante, readme>

        <db-field|file|Appendix<space|0.22em> The Föppl-von Kármán equations
        for plates with inc.pdf:/Users/miguel/Library/Application
        Support/Zotero/Profiles/1fz1fwch.default/zotero/storage/DNC2SMJ2/Appendix
        The Föppl-von Kármán equations for plates with
        inc.pdf:application/pdf;Lewicka et al. - 2011 - The Föppl-von Kármán
        equations for plates with inc.pdf:/Users/miguel/Library/Application
        Support/Zotero/Profiles/1fz1fwch.default/zotero/storage/TSDCJZ2S/Lewicka
        et al. - 2011 - The Föppl-von Kármán equations for plates with
        inc.pdf:application/pdf>
      </db-entry>

      <\db-entry|+YZWCVLlCXgEFFW|article|lewicka_models_2014>
        <db-field|contributor|miguel>

        <db-field|modus|imported>

        <db-field|date|1510058265>
      <|db-entry>
        <db-field|author|Marta <name|Lewicka><name-sep>L.
        <name|Mahadevan><name-sep>Mohammad Reza <name|Pakzad>>

        <db-field|title|Models for elastic shells with incompatible strains>

        <db-field|journal|Proceedings of the Royal Society A: Mathematical,
        Physical and Engineering Science>

        <db-field|year|2014>

        <db-field|volume|470>

        <db-field|number|2165>

        <db-field|pages|20130604>

        <db-field|month|may>

        <db-field|issn|1364-5021, 1471-2946>

        <db-field|url|<slink|http://rspa.royalsocietypublishing.org/content/470/2165/20130604>>

        <db-field|doi|10.1098/rspa.2013.0604>

        <db-field|abstract|The three-dimensional shapes of thin lamina, such
        as leaves, flowers, feathers, wings, etc., are driven by the
        differential strain induced by the relative growth. The growth takes
        place through variations in the Riemannian metric given on the thin
        sheet as a function of location in the central plane and also across
        its thickness. The shape is then a consequence of elastic energy
        minimization on the frustrated geometrical object. Here, we provide a
        rigorous derivation of the asymptotic theories for shapes of
        residually strained thin lamina with non-trivial curvatures, i.e.
        growing elastic shells in both the weakly and strongly curved
        regimes, generalizing earlier results for the growth of nominally
        flat plates. The different theories are distinguished by the scaling
        of the mid-surface curvature relative to the inverse thickness and
        growth strain, and also allow us to generalize the classical
        Föppl\Uvon Kármán energy to theories of prestrained shallow shells.>

        <db-field|language|en>

        <db-field|urldate|2014-06-18>

        <db-field|keywords|readme>

        <db-field|file|Lewicka et al. - 2014 - Preprint - Models for elastic
        shells with incomp.pdf:/Users/miguel/Library/Application
        Support/Zotero/Profiles/1fz1fwch.default/zotero/storage/3WEDXF5F/Lewicka
        et al. - 2014 - Preprint - Models for elastic shells with
        incomp.pdf:application/pdf>
      </db-entry>
    </associate>
  </collection>
</attachments>

<\references>
  <\collection>
    <associate|auto-1|<tuple|?|1>>
    <associate|auto-10|<tuple|2.2.2|6>>
    <associate|auto-11|<tuple|2.2.2.1|6>>
    <associate|auto-12|<tuple|2.2.2.2|6>>
    <associate|auto-13|<tuple|2.2.2.3|6>>
    <associate|auto-14|<tuple|2.2.2.4|6>>
    <associate|auto-15|<tuple|2.2.2.5|6>>
    <associate|auto-16|<tuple|2.2.2.6|7>>
    <associate|auto-17|<tuple|2.2.3|7>>
    <associate|auto-18|<tuple|2.3|7>>
    <associate|auto-19|<tuple|2|7>>
    <associate|auto-2|<tuple|1|2>>
    <associate|auto-20|<tuple|3|8>>
    <associate|auto-21|<tuple|3|8>>
    <associate|auto-3|<tuple|1|2>>
    <associate|auto-4|<tuple|1.1|2>>
    <associate|auto-5|<tuple|2|3>>
    <associate|auto-6|<tuple|1|4>>
    <associate|auto-7|<tuple|2.1|5>>
    <associate|auto-8|<tuple|2.2|5>>
    <associate|auto-9|<tuple|2.2.1|5>>
    <associate|bib-acerbi_thin_1988|<tuple|ABP88|8>>
    <associate|bib-acerbi_variational_1991|<tuple|ABP91|8>>
    <associate|bib-agostiniani_linear_2012|<tuple|ADD12|8>>
    <associate|bib-anzellotti_dimension_1994|<tuple|ABP94|8>>
    <associate|bib-ciarlet_mathematical_1997|<tuple|Cia97|8>>
    <associate|bib-dal_maso_linearized_2002|<tuple|DNP02|8>>
    <associate|bib-falach_justification_2015|<tuple|FPP15|8>>
    <associate|bib-friesecke_hierarchy_2006|<tuple|FJM06|8>>
    <associate|bib-friesecke_theorem_2002|<tuple|FJM02|8>>
    <associate|bib-le_dret_nonlinear_1995|<tuple|LR95|8>>
    <associate|bib-lewicka_foppl-von_2011|<tuple|LMP11|8>>
    <associate|bib-lewicka_infinite_2009|<tuple|LP09|8>>
    <associate|bib-lewicka_models_2014|<tuple|LMP14|8>>
    <associate|bib-pakzad_sobolev_2004|<tuple|Pak04|8>>
    <associate|bib-paroni_justification_2007|<tuple|PPT07|8>>
    <associate|bib-paroni_linear_2017|<tuple|PT17|8>>
    <associate|bib-paroni_variational_2015|<tuple|PP15|8>>
    <associate|bib-schmidt_derivation_2009|<tuple|Sch09|8>>
    <associate|bib-schmidt_minimal_2007|<tuple|Sch07a|8>>
    <associate|bib-schmidt_plate_2007|<tuple|Sch07b|8>>
    <associate|footnote-1|<tuple|1|1>>
    <associate|footnote-10|<tuple|10|4>>
    <associate|footnote-11|<tuple|11|5>>
    <associate|footnote-12|<tuple|12|5>>
    <associate|footnote-13|<tuple|13|5>>
    <associate|footnote-14|<tuple|14|6>>
    <associate|footnote-15|<tuple|15|6>>
    <associate|footnote-16|<tuple|16|7>>
    <associate|footnote-2|<tuple|2|1>>
    <associate|footnote-3|<tuple|3|1>>
    <associate|footnote-4|<tuple|4|1>>
    <associate|footnote-5|<tuple|5|3>>
    <associate|footnote-6|<tuple|6|3>>
    <associate|footnote-7|<tuple|7|3>>
    <associate|footnote-8|<tuple|8|3>>
    <associate|footnote-9|<tuple|9|4>>
    <associate|footnr-1|<tuple|1|1>>
    <associate|footnr-10|<tuple|10|4>>
    <associate|footnr-11|<tuple|11|5>>
    <associate|footnr-12|<tuple|12|5>>
    <associate|footnr-13|<tuple|13|5>>
    <associate|footnr-14|<tuple|14|6>>
    <associate|footnr-15|<tuple|15|6>>
    <associate|footnr-16|<tuple|16|7>>
    <associate|footnr-2|<tuple|2|1>>
    <associate|footnr-3|<tuple|3|1>>
    <associate|footnr-4|<tuple|4|1>>
    <associate|footnr-5|<tuple|5|3>>
    <associate|footnr-6|<tuple|6|3>>
    <associate|footnr-7|<tuple|7|3>>
    <associate|footnr-8|<tuple|8|3>>
    <associate|footnr-9|<tuple|9|4>>
  </collection>
</references>

<\auxiliary>
  <\collection>
    <\associate|bib>
      ciarlet_mathematical_1997

      dal_maso_linearized_2002

      ciarlet_mathematical_1997

      schmidt_derivation_2009

      paroni_variational_2015

      acerbi_thin_1988

      ciarlet_mathematical_1997

      anzellotti_dimension_1994

      falach_justification_2015

      paroni_justification_2007

      paroni_linear_2017

      dal_maso_linearized_2002

      friesecke_theorem_2002

      agostiniani_linear_2012

      acerbi_variational_1991

      le_dret_nonlinear_1995

      acerbi_variational_1991

      friesecke_theorem_2002

      schmidt_minimal_2007

      friesecke_hierarchy_2006

      pakzad_sobolev_2004

      schmidt_plate_2007

      friesecke_hierarchy_2006

      friesecke_theorem_2002

      lewicka_foppl-von_2011

      friesecke_hierarchy_2006

      lewicka_infinite_2009

      lewicka_models_2014

      lewicka_foppl-von_2011

      schmidt_plate_2007

      friesecke_hierarchy_2006
    </associate>
    <\associate|toc>
      <vspace*|1fn><with|font-series|<quote|bold>|math-font-series|<quote|bold>|Outline>
      <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-1><vspace|0.5fn>

      <vspace*|2fn><with|font-series|<quote|bold>|math-font-series|<quote|bold>|font-size|<quote|1.19>|1<space|2spc>Lower
      dimensional models in elasticity> <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-2><vspace|1fn>

      <vspace*|1fn><with|font-series|<quote|bold>|math-font-series|<quote|bold>|1<space|2spc>Elasticity
      101> <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-3><vspace|0.5fn>

      <with|par-left|<quote|1tab>|1.1<space|2spc>Some remarks on the
      conditions on the energy density <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-4>>

      <vspace*|1fn><with|font-series|<quote|bold>|math-font-series|<quote|bold>|2<space|2spc>Dimension
      reduction in elasticity> <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-5><vspace|0.5fn>

      <with|par-left|<quote|4tab>|Fundamental questions for low-dimensional
      models <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-6><vspace|0.15fn>>

      <with|par-left|<quote|1tab>|2.1<space|2spc>A minimal setting
      <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-7>>

      <with|par-left|<quote|1tab>|2.2<space|2spc>Previous work
      <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-8>>

      <with|par-left|<quote|2tab>|2.2.1<space|2spc>Linear models
      <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-9>>

      <with|par-left|<quote|2tab>|2.2.2<space|2spc>Nonlinear models
      <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-10>>

      <with|par-left|<quote|4tab>|<with|mode|<quote|math>|\<beta\>=0>:
      <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-11><vspace|0.15fn>>

      <with|par-left|<quote|4tab>|<with|mode|<quote|math>|\<beta\>\<in\><around*|(|0,1|)>>:
      <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-12><vspace|0.15fn>>

      <with|par-left|<quote|4tab>|<with|mode|<quote|math>|\<beta\>\<in\><around*|[|1,2|)>>:
      <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-13><vspace|0.15fn>>

      <with|par-left|<quote|4tab>|<with|mode|<quote|math>|\<beta\>=2>:
      <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-14><vspace|0.15fn>>

      <with|par-left|<quote|4tab>|<with|mode|<quote|math>|\<beta\>\<in\><around*|[|2,\<infty\>|)>>:
      <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-15><vspace|0.15fn>>

      <with|par-left|<quote|4tab>|<with|mode|<quote|math>|\<beta\>=4>:
      <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-16><vspace|0.15fn>>

      <with|par-left|<quote|2tab>|2.2.3<space|2spc>A remark on shell theories
      <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-17>>

      <with|par-left|<quote|1tab>|2.3<space|2spc>About about about
      <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-18>>

      <vspace*|2fn><with|font-series|<quote|bold>|math-font-series|<quote|bold>|font-size|<quote|1.19>|2<space|2spc>Hierarchy
      of multilayer plate models> <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-19><vspace|1fn>

      <vspace*|1fn><with|font-series|<quote|bold>|math-font-series|<quote|bold>|1<space|2spc>Main
      results> <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-20><vspace|0.5fn>

      <vspace*|1fn><with|font-series|<quote|bold>|math-font-series|<quote|bold>|Bibliography>
      <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-21><vspace|0.5fn>
    </associate>
  </collection>
</auxiliary>