<TeXmacs|1.99.5>

<style|<tuple|svmono|extra-math|claims>>

<\body>
  <chapter|Discretisation of the interpolating theory>

  Our goal in this chapter is to study the qualitative behaviour of
  minimisers in the interpolating regime (see <todo|Section
  <inactive|<reference|sec:>>>) for an isotropic energy density which is
  homogeneous along the out-of-plane component (see Section
  <inactive|<reference|sec:limit-for-isotropic-energy>>), and experimentally
  evaluate the conjectured existence of a critical value
  <math|\<theta\><rsub|c>\<gtr\>0> for which the symmetry of minimisers is
  \Pstrongly\Q broken. We will not develop a full theoretical analysis, but
  instead provide some empirical evidence supporting our qualitative claims
  about the structure of minimisers.

  As can only be expected from a topic originating in structural mechanics,
  numerical methods for plate models are a vast field with and as such a
  comprehensive review falls well beyond the scope of this thesis. However,
  it can be said that a significant swathe of finite element approaches focus
  on the Euler-Lagrange equations in their equivalent form in terms of the
  <em|Airy stress function> <cite-detail|howell_applied_2008|Ÿ2.6.2>. The
  resulting system is of fourth order and can be solved with conforming
  <math|C<rsup|1>> elements like Argyris or specifically taylored ones. To
  avoid the higher number of degrees of freedom, non-conforming methods can
  be used,<\footnote>
    See <cite|mallik_conforming_2016|mallik_nonconforming_2016> for
    particular instances of a conforming and a non-conforming method
    respectively, as well as recent literature reviews.
  </footnote> but a poor choice of finite elements can suffer from
  <em|locking>, as briefly described in Section
  <reference|sec:fem-common-issues>. Some classical successful methods employ
  <math|C<rsup|0>>, Discrete Kirchhoff triangles (DKT), which we describe and
  apply to simpler models in Section <todo|<inactive|<reference|sec:classical-beam-plate-theories>>>,
  but it is also possible to employ standard Lagrange elements with penalty
  methods <cite|brenner_interior_2017>.

  A recent line of work, upon which we heavily build in this chapter, is that
  of <cite|bartels_approximation_2013|bartels_numerical_2016>. Here the
  author develops discrete gradient flows for the direct computation of
  (local) minimisers of non-linear Kirchhoff and von Kármán models.
  <math|\<Gamma\>>-convergence and compactness results are also proved
  showing the convergence of the discrete energies to the continuous ones, as
  well as their respective minimisers.<\footnote>
    Crucially, these papers use DKTs for the discretisation of the
    out-of-plane displacements <math|v> (something we do not do in this
    chapter). These allow for a representation of derivatives at nodes in the
    mesh which is decoupled from function values, enabling e.g. the
    imposition of an isometry constraint for the non-linear Kirchhoff model,
    but also the computation of a discrete gradient
    <math|\<nabla\><rsub|\<varepsilon\>>> projecting the true gradient
    <math|\<nabla\>v<rsub|\<varepsilon\>>> into a standard piecewise
    <math|P<rsub|2>> space. This operator has good interpolation properties
    circumventing the lack of <math|C<rsup|1>> smoothness of DKTs which would
    otherwise make them unsuitable to approximate solutions in
    <math|H<rsup|2>>. In Appendix <inactive|<reference|app:>> we describe our
    implementation of a linear Kirchhof model and the required Hermite and
    DKT elements in <name|FEniCS>. <todo|Maybe
    \ <cite|bartels_approximation_2013> too if time allows.>
  </footnote> We refer to the book <cite|bartels_numerical_2015> for a
  systematic and mostly self-contained introduction to these methods.

  <section|Discretisation>

  We wish to investigate minimal energy configurations of the following
  energy functional:

  <\equation*>
    \<cal-I\><rsup|\<theta\>><rsub|vK><around*|(|u,v|)>=<frac|\<theta\>|2><big|int><rsub|\<omega\>>Q<rsub|2><around*|(|<grs>u+<tfrac|1|2>*\<nabla\>v\<otimes\>\<nabla\>v|)>*\<mathd\>x+<frac|1|24>*<big|int><rsub|\<omega\>>Q<rsub|2><around*|(|\<nabla\><rsup|2>v-B|)>*\<mathd\>x,
  </equation*>

  where <math|<around*|(|u,v|)>\<in\>W<rsup|1,2><around*|(|\<omega\>;\<bbb-R\><rsup|2>|)>\<times\>W<rsup|2,2><around*|(|\<omega\>;\<bbb-R\><rsup|2>|)>>
  and <math|B\<in\>\<bbb-R\><rsup|2\<times\>2><rsub|sym>> is constant. We
  implement gradient descent in a non-conforming method using
  <math|C<rsup|0>> quadratic Lagrange elements.<\footnote>
    Alas, despite significant advances in the integration of DKT elements
    into <name|FEniCS>' framework (cf. Section <inactive|<reference|sec:>>
    and our code repositories <inactive|<cite|>>), we were not able to
    implement a functioning version of <cite|bartels_numerical_2016> for
    <math|\<cal-I\><rsup|\<theta\>><rsub|vK>>.
  </footnote> The first step is to transform the problem into a constrained
  minimisation one:

  <\problem>
    Find minimisers of

    <\equation>
      <label|eq:vk-curl-energy>J<rsup|\<theta\>><around*|(|u,z|)>=<frac|\<theta\>|2><big|int><rsub|\<omega\>>Q<rsub|2><around*|(|<grs>u+<tfrac|1|2>*z\<otimes\>z|)>*\<mathd\>x+<frac|1|24>*<big|int><rsub|\<omega\>>Q<rsub|2><around*|(|\<nabla\>z-B|)>*\<mathd\>x,
    </equation>

    with <math|u\<in\>W<rsup|1,2><around*|(|\<omega\>;\<bbb-R\><rsup|2>|)>>
    and

    <\equation*>
      z\<in\>Z\<assign\><around*|{|\<zeta\>\<in\>W<rsup|1,2><around*|(|\<omega\>;\<bbb-R\><rsup|2>|)>:curl
      \<zeta\>=0|}>.
    </equation*>

    If <math|z\<nin\>Z>, then <math|J<rsup|\<theta\>><around*|(|u,z|)>=+\<infty\>>.
  </problem>

  We can now use <math|H<rsup|1>>-conforming elements but, for simplicity of
  implementation, instead of adding the constraint into the discrete spaces
  thus obtaining a truly conforming discretisation, we add a penalty term
  <math|\<mu\><rsub|\<varepsilon\>>*<around*|\<\|\|\>|curl
  z<rsub|\<varepsilon\>>|\<\|\|\>><rsup|2>> to ensure that the solutions
  <math|z<rsub|\<varepsilon\>>> are close to gradients.

  Assume from now on that <math|\<omega\>> is a polygonal domain. For fixed
  <math|\<varepsilon\>\<gtr\>0>, introduce a <dfn|shape-regular>
  triangulation <math|\<cal-T\><rsub|\<varepsilon\>>> of <math|\<omega\>>
  with triangles <math|T> of uniformly bounded diameter
  <math|\<varepsilon\><rsub|T>\<leqslant\>c*\<varepsilon\>>. We assume
  additionally that the mesh <math|\<cal-T\><rsub|\<varepsilon\>>> is
  <dfn|quasi-uniform>: there exists <math|c\<gtr\>0> such that
  <math|c<rsup|-1>*\<varepsilon\>\<leqslant\>\<varepsilon\><rsub|T>\<leqslant\>c*\<varepsilon\>>
  for all <math|\<varepsilon\>\<gtr\>0> and all
  <math|T\<in\>\<cal-T\><rsub|\<varepsilon\>>>.<\footnote>
    \ Note that this does not allow for arbitrary local refinements or
    grading (a different scaling of simplices as
    <math|\<varepsilon\>\<rightarrow\>0> along different directions). However
    the fact that this is suboptimal is not our concern here.
  </footnote> The goal is to solve

  <\problem>
    <label|prob:discrete-vk>Compute minimisers for the discrete energy

    <\eqnarray*>
      <tformat|<table|<row|<cell|J<rsup|\<theta\>><rsub|\<varepsilon\>><around*|(|u<rsub|\<varepsilon\>>,z<rsub|\<varepsilon\>>|)>>|<cell|=>|<cell|<frac|\<theta\>|2><big|int><rsub|\<omega\>>Q<rsup|\<varepsilon\>><rsub|2><around*|(|<grs>u<rsub|\<varepsilon\>>+<tfrac|1|2>*z<rsub|\<varepsilon\>>\<otimes\>z<rsub|\<varepsilon\>>|)>*\<mathd\>x+<frac|1|24>*<big|int><rsub|\<omega\>>Q<rsub|2><around*|(|\<nabla\>z<rsub|\<varepsilon\>>-B|)>*\<mathd\>x>>|<row|<cell|>|<cell|>|<cell|<application-space|1em>+\<mu\><rsub|\<varepsilon\>>*<big|int><rsub|\<omega\>><around*|\||curl
      z<rsub|\<varepsilon\>>|\|><rsup|2>*\<mathd\>x,<eq-number><label|eq:discrete-vk-curl-energy>>>>>
    </eqnarray*>

    with <math|u<rsub|\<varepsilon\>>,z<rsub|\<varepsilon\>>\<in\>V<rsub|\<varepsilon\>>\<times\>V<rsub|\<varepsilon\>>>
    and

    <\equation*>
      V<rsub|\<varepsilon\>>\<assign\><around*|{|v<rsub|\<varepsilon\>>\<in\>C<around*|(|<wide|\<omega\>|\<wide-bar\>>;\<bbb-R\><rsup|2>|)>:v<rsub|\<varepsilon\>\|T>\<in\>P<rsub|2><around*|(|T|)><rsup|2><text|
      for all >T\<in\>\<cal-T\><rsub|\<varepsilon\>>|}>.
    </equation*>
  </problem>

  Notice that <math|V<rsub|\<varepsilon\>>> is the standard Lagrange
  <math|P<rsub|2>> finite element space <math|\<cal-S\><rsup|2><around*|(|\<cal-T\><rsub|\<varepsilon\>>|)>>.
  Quadrature rules will be chosen to be exact for this polynomial degree.
  Because functions in this space are Lipschitz over each compact triangle,
  they are globally Lipschitz and <math|V<rsub|\<varepsilon\>>\<subset\>W<rsup|1,2><around*|(|\<omega\>;\<bbb-R\><rsup|2>|)>>.
  However <math|V<rsub|\<varepsilon\>>\<nsubset\>Z> since we do not impose
  any constraints, so the method is not conforming. Notice also the presence
  of the <dfn|interpolated quadratic forms>

  <\equation*>
    Q<rsup|\<varepsilon\>><rsub|2><around*|(|F|)>=<wide|I|^><rsub|\<varepsilon\>><around*|(|Q<rsub|2><around*|(|F|)>|)>,
  </equation*>

  where <math|<wide|I|^><rsub|\<varepsilon\>>:C<around*|(|<wide|\<omega\>|\<wide-bar\>>;\<bbb-R\><rsup|2>|)>\<rightarrow\>V<rsub|\<varepsilon\>>>
  is the <dfn|nodal interpolant>

  <\equation>
    <label|eq:nodal-interpolant><wide|I|^><rsub|\<varepsilon\>><around*|(|v|)>=<big|sum><rsub|q\<in\>\<cal-N\><rsub|\<varepsilon\>>>v<around*|(|q|)>*\<varphi\><rsub|q>.
  </equation>

  This interpolation is required for the numerical integration of
  <math|Q<rsub|2><around*|(|F|)>> when <math|F> is not a linear function: in
  that case <math|Q<rsub|2><around*|(|F|)>> is no longer a quadratic
  polynomial and the quadrature rules used in our implementation are no
  longer exact. In order to control the error incurred, one uses the
  following standard estimates:

  <\lemma>
    <dueto|Interpolation estimate><label|lem:interpolation-estimate>Let
    <math|v\<in\>W<rsup|k,p><around*|(|<wide|\<omega\>|\<wide-bar\>>;\<bbb-R\><rsup|2>|)>,1\<leqslant\>p\<leqslant\>\<infty\>>
    and let <math|\<cal-T\><rsub|\<varepsilon\>>> be a shape-regular
    triangulation of the polygonal domain
    <math|<wide|\<omega\>|\<wide-bar\>>>. Let
    <math|<wide|I|^><rsub|\<varepsilon\>>> be the nodal interpolation
    operator onto <math|P<rsub|k-1>>. Then there exists some <math|C\<gtr\>0>
    independent of <math|\<varepsilon\>> such that for every
    <math|0\<leqslant\>r\<leqslant\>k>:

    <\equation*>
      <around*|\<\|\|\>|<wide|I|^><rsub|\<varepsilon\>><around*|(|v|)>-v|\<\|\|\>><rsub|r,p>\<leqslant\>C*\<varepsilon\><rsup|k-r>*<around*|\<\|\|\>|D<rsup|k>v|\<\|\|\>><rsub|r,p>.
    </equation*>
  </lemma>

  <\proof>
    This follows from a standard application of the Bramble - Hilbert lemma
    <cite-detail|grossmann_numerical_2007|Lemma 4.25> to each triangle
    <math|T\<in\>\<cal-T\><rsub|\<varepsilon\>>> after an affine
    transformation to the reference triangle <math|<wide|T|^>>. Thanks to the
    assumption that <math|\<cal-T\><rsub|\<varepsilon\>>> is shape-regular,
    all geometric quantities are uniformly bounded and summation over the
    whole triangulation yields the desired estimate.
  </proof>

  The following fact is also classical. For a proof see e.g.
  <cite|ciarlet_finite_1990> in a more general setting and
  <cite|bartels_numerical_2015> for the case <math|m=1>.<\footnote>
    For even more general results, allowing for highly anisotropic, power- or
    geometrically graded meshes see <cite|georgoulis_inversetype_2008>. This
    can be of interest in full 3D models of thin bodies, precisely to account
    for the different scalings of in-plane and out-of-plane deformations.
  </footnote>

  <\lemma>
    <label|lem:inverse-estimates><dueto|Inverse estimates>Let
    <math|v<rsub|\<varepsilon\>>\<in\>\<cal-S\><rsup|m><around*|(|\<cal-T\><rsub|\<varepsilon\>>|)>>
    with <math|\<cal-T\><rsub|\<varepsilon\>>> quasi-uniform and
    <math|1\<leqslant\>r,p\<leqslant\>\<infty\>>. Then <todo|fix this: result
    for general <math|m,p> unclear, find reference>

    <\eqnarray*>
      <tformat|<table|<row|<cell|<around*|\<\|\|\>|\<nabla\>v<rsub|\<varepsilon\>>|\<\|\|\>><rsub|0,p,\<omega\>>>|<cell|\<lesssim\>>|<cell|h<rsup|-1>*<around*|\<\|\|\>|v<rsub|\<varepsilon\>>|\<\|\|\>><rsub|0,p,\<omega\>>,>>|<row|<cell|<around*|\<\|\|\>|v<rsub|\<varepsilon\>>|\<\|\|\>><rsub|0,p,\<omega\>>>|<cell|\<lesssim\>>|<cell|h<rsup|min<around*|{|0,2*<around*|(|r-p|)>/<around*|(|p*r|)>|}>>*<around*|\<\|\|\>|v<rsub|\<varepsilon\>>|\<\|\|\>><rsub|0,r,\<omega\>>,>>|<row|<cell|<around*|\<\|\|\>|v<rsub|\<varepsilon\>>|\<\|\|\>><rsub|\<infty\>,\<omega\>>>|<cell|\<lesssim\>>|<cell|log
      h<rsup|-1>*<around*|\<\|\|\>|v<rsub|\<varepsilon\>>|\<\|\|\>><rsub|1,2,\<omega\>>.>>>>
    </eqnarray*>
  </lemma>

  <\remark>
    <dueto|Scaling of the penalty>The penalty
    <math|\<mu\><rsub|\<varepsilon\>>=\<mu\><around*|(|\<varepsilon\>|)>>
    needs to explode as <math|\<varepsilon\>\<rightarrow\>0> in order for the
    functionals to <math|\<Gamma\>>-converge (Theorem
    <reference|thm:discrete-vk-gamma-convergence>). However, large penalties
    often affect negatively the condition number of the system, so that an
    adequate choice for <math|\<mu\><rsub|\<varepsilon\>>> dependent on the
    mesh size <math|\<varepsilon\>> is required
    <cite-detail|grossmann_numerical_2007|p.416>. We have not explictly
    investigated how this requirement interacts with the
    <math|\<Gamma\>>-convergence of the functionals, but in our proof we
    require only that <math|\<mu\><rsub|\<varepsilon\>>\<rightarrow\>\<infty\>>
    not faster than <math|\<varepsilon\><rsup|-2>>.<\footnote>
      Additionally, it is known that the condition number of elliptic
      problems grows as <math|\<varepsilon\><rsup|-2>>. <todo|how is this
      relevant?>
    </footnote>
  </remark>

  <\remark>
    <dueto|Scaling of <math|\<theta\>>>We have seen in the experiments that
    large values of <math|\<theta\>> have a detrimental effect on
    convergence. This can be an instance of lack of <em|robustness> of the
    method, as defined below in Section <reference|sec:fem-common-issues>,
    expressed as a worse condition number of the system.

    It is also not clear what represents a \Plarge\Q value of
    <math|\<theta\>> for the purposes of the investigation. <todo|However, a
    heuristic analysis of the order of magnitude of the energy can provide
    some insight>:
  </remark>

  <\remark>
    <dueto|Scaling of the Lamé constants>In order to avoid additionally
    deteriorating the conditioning of the system, one has to correctly scale
    the elastic constants. <todo|In particular, ...>
  </remark>

  <\remark>
    Experiments seemed to indicate that under some circumstances, in
    particular not too unfavorauble initialisations, one can set
    <math|\<mu\>=0> and still obtain minimisers with vanishing <math|curl>.
    However, when <math|\<theta\>> is increased and approaches the
    (conjectured) critical value, long energy plateaus are traversed after
    which large, markedly non physical deformations take place. Because the
    constraint is part of the discretisation, we did not further investigate
    this phenomenon.
  </remark>

  <section|<math|\<Gamma\>>-convergence of the discrete energies>

  The first step in the proof that <math|J<rsup|\<theta\>><rsub|\<varepsilon\>><above|\<rightarrow\>|\<Gamma\>>J<rsup|\<theta\>>>
  is dispensing with the interpolation operators for numerical integration:
  due to the good properties of <math|<wide|I|^><rsub|\<varepsilon\>>>, we
  can assume that we work with the true integrals <math|<big|int>Q<rsub|2>>
  instead of <math|<big|int>Q<rsub|2><rsup|\<varepsilon\>>>.

  <\lemma>
    <label|lem:numerical-integration><dueto|Numerical integration>Let
    <math|A<rsub|\<varepsilon\>>\<in\>W<rsup|1,2><around*|(|\<omega\>;\<bbb-R\><rsup|2\<times\>2>|)>>
    be a bounded sequence and let <math|Q<rsub|2><rsup|\<varepsilon\>>,Q<rsub|2>>
    as above. Then:

    <\equation*>
      <around*|\<\|\|\>|Q<rsub|2><rsup|\<varepsilon\>><around*|(|A<rsub|\<varepsilon\>>|)>-Q<rsub|2><around*|(|A<rsub|\<varepsilon\>>|)>|\<\|\|\>><rsub|0,1,\<omega\>>=o<around*|(|\<varepsilon\>|)>.
    </equation*>
  </lemma>

  <\proof>
    This follows from Lemma <reference|lem:interpolation-estimate>, Cauchy's
    inequality for <math|Q<rsub|2>> and the inverse estimate in Lemma
    <reference|lem:inverse-estimates>:

    <\eqnarray*>
      <tformat|<table|<row|<cell|<around*|\<\|\|\>|Q<rsub|2><rsup|\<varepsilon\>><around*|(|A<rsub|\<varepsilon\>>|)>-Q<rsub|2><around*|(|A<rsub|\<varepsilon\>>|)>|\<\|\|\>><rsub|0,1>>|<cell|\<lesssim\>>|<cell|\<varepsilon\><rsup|2>*<around*|\<\|\|\>|D
      Q<rsub|2><around*|(|A<rsub|\<varepsilon\>>|)>|\<\|\|\>><rsub|0,1>>>|<row|<cell|>|<cell|\<lesssim\>>|<cell|\<varepsilon\><rsup|2>*<around*|\<\|\|\>|Q<rsub|2><around*|[|A<rsub|\<varepsilon\>>,D
      A<rsub|\<varepsilon\>>|]>|\<\|\|\>><rsub|0,1>>>|<row|<cell|>|<cell|\<lesssim\>>|<cell|\<varepsilon\><rsup|3>*<around*|\<\|\|\>|D
      A<rsub|\<varepsilon\>>|\<\|\|\>><rsub|0,2>+<around*|(|\<varepsilon\>/4|)>*<around*|\<\|\|\>|A<rsub|\<varepsilon\>>|\<\|\|\>><rsub|0,2>>>>>
    </eqnarray*>

    Because <math|A<rsub|\<varepsilon\>>> is bounded in <math|W<rsup|1,2>>,
    the proof is complete.
  </proof>

  The second step is, as usual, to ensure that we can focus on smooth
  functions for simplicity:

  <\lemma>
    <label|lem:curl-free-smooth-functions-dense>The set
    <math|C<rsup|\<infty\>><around*|(|\<omega\>|)>\<cap\>Z> is
    <math|W<rsup|1,2>>-dense in <math|Z\<assign\><around*|{|\<zeta\>\<in\>W<rsup|1,2><around*|(|\<omega\>;\<bbb-R\><rsup|2>|)>:curl
    \<zeta\>=0|}>>.
  </lemma>

  <\proof>
    The standard proof with mollifiers <math|\<rho\><rsub|\<varepsilon\>>>
    (see e.g. <cite-detail|demengel_functional_2012|Proposition 2.12>)
    carries over due to the linearity of the constraint: for any
    <math|z\<in\>Z>, <math|curl<around*|(|\<rho\><rsub|\<varepsilon\>>\<ast\>z|)>=\<rho\><rsub|\<varepsilon\>>\<ast\>
    curl z>.
  </proof>

  <\theorem>
    <label|thm:discrete-vk-gamma-convergence>Let
    <math|J<rsup|\<theta\>>,J<rsup|\<theta\>><rsub|\<varepsilon\>>> be given
    by <eqref|eq:vk-curl-energy> and <eqref|eq:discrete-vk-curl-energy>
    respectively. Assume that <math|\<mu\><rsub|\<varepsilon\>>=o<around*|(|\<varepsilon\><rsup|-2>|)>>
    as <math|\<varepsilon\>\<rightarrow\>0>. Then
    <math|J<rsup|\<theta\>><rsub|\<varepsilon\>><above|\<rightarrow\>|\<Gamma\>>J<rsup|\<theta\>>>
    as <math|\<varepsilon\>\<rightarrow\>0>.
  </theorem>

  <\proof>
    Because of Lemma <reference|lem:numerical-integration> we can substitute
    <math|Q<rsub|2>> for <math|Q<rsub|2><rsup|\<varepsilon\>>> in
    <math|J<rsup|\<theta\>><rsub|\<varepsilon\>>>. Also, by Lemmas
    <reference|lem:curl-free-smooth-functions-dense> and
    <inactive|<reference|lem:gamma-convergence-dense-subset>> it is enough to
    consider smooth functions. Set

    <\equation*>
      A\<assign\><value|grs>u+<frac|1|2>*z\<otimes\>z<text|<space|1em>and<space|1em>>A<rsub|\<varepsilon\>>\<assign\><value|grs>u<rsub|\<varepsilon\>>+<frac|1|2>*z<rsub|\<varepsilon\>>\<otimes\>z<rsub|\<varepsilon\>>.
    </equation*>

    <\step|Upper bound<\footnote>
      In the notation of Definition <inactive|<reference|def:gamma-convergence-via-maps>>,
      we have <math|X=W<rsup|1,2>,X<rsub|0>=Z,Y=Y<rsub|\<varepsilon\>>=V<rsub|\<varepsilon\>>>
      and we build maps <math|Q<rsup|\<varepsilon\>>:X<rsub|0>\<rightarrow\>V<rsub|\<varepsilon\>>>
      such that <math|<around*|(|u<rsub|\<varepsilon\>>,z<rsub|\<varepsilon\>>|)>\<assign\>P<rsup|\<varepsilon\>><around*|(|Q<rsup|\<varepsilon\>><around*|(|u,z|)>|)>\<rightarrow\><around*|(|u,z|)>>
      in <math|W<rsup|1,2>\<times\>W<rsup|1,2>> and
      <math|lsup<rsub|\<varepsilon\>\<rightarrow\>0>
      J<rsup|\<theta\>><rsub|\<varepsilon\>><around*|(|u<rsub|\<varepsilon\>>,z<rsub|\<varepsilon\>>|)>\<leqslant\>J<rsup|\<theta\>><around*|(|u,z|)>>.
    </footnote>>
      Let <math|<around*|(|u,z|)>\<in\>U\<times\>Z> be
      <math|C<rsup|\<infty\>>> and define
      <math|u<rsub|\<varepsilon\>>\<assign\><wide|I|^><rsub|\<varepsilon\>><around*|(|u|)>,z<rsub|\<varepsilon\>>\<assign\><wide|I|^><rsub|\<varepsilon\>><around*|(|z|)>>,
      where <math|<wide|I|^><rsub|\<varepsilon\>>> is the nodal interpolant
      defined in <eqref|eq:nodal-interpolant>. The interpolation estimate in
      Lemma <reference|lem:interpolation-estimate> shows the strong
      convergence in <math|W<rsup|1,2>> of these sequences towards <math|u>
      and <math|z> and by Lemma <inactive|<reference|lem:nonlinear-membrane-strain-convergence>>
      with <math|<wide|z|~><rsub|\<varepsilon\>>\<equiv\>z>, we know that
      <math|z<rsub|\<varepsilon\>>\<otimes\>z<rsub|\<varepsilon\>>\<rightarrow\>z\<otimes\>z>
      in <math|L<rsup|2>>, so we have that
      <math|A<rsub|\<varepsilon\>>\<rightarrow\>A> in <math|L<rsup|2>> and by
      Cauchy's inequality for <math|Q<rsub|2>>, Lemma
      <inactive|<reference|lem:q2-scalar-product>>, for fixed
      <math|\<delta\>\<gtr\>0> we have

      <\eqnarray*>
        <tformat|<table|<row|<cell|<big|int><rsub|\<omega\>><around*|\||Q<rsub|2><around*|(|A<rsub|\<varepsilon\>>|)>-Q<rsub|2><around*|(|A|)>|\|>>|<cell|=>|<cell|<big|int><rsub|\<omega\>>Q<rsub|2><around*|[|A<rsub|\<varepsilon\>>+A,A<rsub|\<varepsilon\>>-A|]>>>|<row|<cell|>|<cell|\<leqslant\>>|<cell|\<delta\>*<big|int><rsub|\<omega\>>Q<rsub|2><around*|(|A<rsub|\<varepsilon\>>+A|)>+<frac|1|4*\<delta\>>*<big|int><rsub|\<omega\>>Q<rsub|2><around*|(|A<rsub|\<varepsilon\>>-A|)>>>|<row|<cell|>|<cell|\<lesssim\>>|<cell|\<delta\>*2*<around*|\<\|\|\>|A|\<\|\|\>><rsub|0,2><rsup|2>+<tfrac|1|4*\<delta\>>*<around*|\<\|\|\>|A<rsub|\<varepsilon\>>-A|\<\|\|\>><rsub|0,2><rsup|2>,>>>>
      </eqnarray*>

      where we also used the elementary bound for <math|Q<rsub|2>> in
      Proposition <inactive|<reference|pro:elementary-quadratic-forms>>. We
      can always choose <math|\<varepsilon\><rsub|0>=\<varepsilon\><rsub|0><around*|(|\<delta\>|)>>
      such that <math|<around*|\<\|\|\>|A<rsub|\<varepsilon\>>-A|\<\|\|\>><rsub|0,2>\<leqslant\>\<delta\><rsup|2>>
      for all <math|\<varepsilon\>\<leqslant\>\<varepsilon\><rsub|0>> and
      consequently:

      <\equation*>
        <big|int><rsub|\<omega\>><around*|\||Q<rsub|2><around*|(|A<rsub|\<varepsilon\>>|)>-Q<rsub|2><around*|(|A|)>|\|>\<lesssim\>\<delta\>.
      </equation*>

      Since this can be done for all <math|\<delta\>\<gtr\>0>, we obtain

      <\equation*>
        <below|lim|\<varepsilon\>\<rightarrow\>0>
        <big|int><rsub|\<omega\>>Q<rsub|2><around*|(|<value|grs>u<rsub|\<varepsilon\>>+<tfrac|1|2>*z<rsub|\<varepsilon\>>\<otimes\>z<rsub|\<varepsilon\>>|)>=<big|int><rsub|\<omega\>>Q<rsub|2><around*|(|<value|grs>u+<tfrac|1|2>*z\<otimes\>z|)>.
      </equation*>

      An analogous computation shows

      <\equation*>
        <below|lim|\<varepsilon\>\<rightarrow\>0>
        <big|int><rsub|\<omega\>>Q<rsub|2><around*|(|\<nabla\>z<rsub|\<varepsilon\>>-B|)>=<big|int><rsub|\<omega\>>Q<rsub|2><around*|(|\<nabla\>z-B|)>.
      </equation*>

      Finally, by the same interpolation estimate above and the assumption on
      <math|\<mu\><rsub|\<varepsilon\>>> we have that
      <math|\<mu\><rsub|\<varepsilon\>>*<around*|\<\|\|\>|curl
      <around*|(|<wide|I|^><rsub|\<varepsilon\>><around*|(|z|)>-z|)>|\<\|\|\>><rsub|0,2>=o<around*|(|1|)>>
      as <math|\<varepsilon\>\<rightarrow\>0>, and consequently

      <\equation*>
        J<rsup|\<theta\>><rsub|\<varepsilon\>><around*|(|u<rsub|\<varepsilon\>>,z<rsub|\<varepsilon\>>|)>\<rightarrow\>J<rsup|\<theta\>><around*|(|u,z|)>.
      </equation*>
    </step>

    <\step|Lower bound, finite case>
      Let <math|u<rsub|\<varepsilon\>>,z<rsub|\<varepsilon\>>> be sequences
      of smooth functions converging weakly in <math|W<rsup|1,2>> to
      <math|u\<in\>U,z\<in\>Z> respectively. By Lemma
      <inactive|<reference|lem:nonlinear-membrane-strain-convergence>> with
      <math|<wide|z|~><rsub|\<varepsilon\>>\<equiv\>z>, we know that
      <math|z<rsub|\<varepsilon\>>\<otimes\>z<rsub|\<varepsilon\>>\<rightarrow\>z\<otimes\>z>
      in <math|L<rsup|2>>, so we have that
      <math|A<rsub|\<varepsilon\>>\<rightharpoonup\>A> in <math|L<rsup|2>>.
      Analogously <math|\<nabla\>z<rsub|\<varepsilon\>>\<rightharpoonup\>\<nabla\>z>
      and <math|curl z<rsub|\<varepsilon\>>\<rightharpoonup\>curl z> also in
      <math|L<rsup|2>>. <todo|WAIT: <math|\<mu\><rsub|\<varepsilon\>>*<around*|\<\|\|\>|curl
      z<rsub|\<varepsilon\>>|\<\|\|\>><rsub|0,2><rsup|2>\<geqslant\>0> for
      all <math|\<varepsilon\>>! What's with the <math|\<mu\><rsub|0>>? I can
      just drop the term.>

      Now, for fixed <math|\<mu\><rsub|0>> we have that
      <math|\<mu\><rsub|\<varepsilon\>>\<gtr\>\<mu\><rsub|0>> for
      <math|\<varepsilon\>> sufficiently small and by the w.s.l.s.c. of all
      integrands involved (<math|Q<rsub|2>> being finite and convex
      <cite|dacorogna_direct_2007>)<\footnote>
        <todo|but move all these statements about w.s.l.s.c. to a lemma
        somewhere>.
      </footnote>,

      <\eqnarray*>
        <tformat|<table|<row|<cell|<below|linf|\<varepsilon\>\<rightarrow\>0>
        J<rsup|\<theta\>><rsub|\<varepsilon\>><around*|(|u<rsub|\<varepsilon\>>,z<rsub|\<varepsilon\>>|)>>|<cell|\<geqslant\>>|<cell|<frac|\<theta\>|2><big|int><rsub|\<omega\>>Q<rsub|2><around*|(|<grs>u+<tfrac|1|2>*z\<otimes\>z|)>*\<mathd\>x+<frac|1|24>*<big|int><rsub|\<omega\>>Q<rsub|2><around*|(|\<nabla\>z-B|)>*\<mathd\>x>>|<row|<cell|>|<cell|>|<cell|<application-space|1em>+\<mu\><rsub|0>*<big|int><rsub|\<omega\>><around*|\||curl
        z|\|><rsup|2>*\<mathd\>x>>>>
      </eqnarray*>

      Letting <math|\<mu\><rsub|0>\<rightarrow\>\<infty\>> the result
      follows:

      <\equation*>
        <below|linf|\<varepsilon\>\<rightarrow\>0>
        J<rsup|\<theta\>><rsub|\<varepsilon\>><around*|(|u<rsub|\<varepsilon\>>,z<rsub|\<varepsilon\>>|)>\<geqslant\>J<rsup|\<theta\>><around*|(|u,z|)>.
      </equation*>
    </step>

    <\step|Lower bound, infinite case>
      Let <math|u<rsub|\<varepsilon\>>\<rightharpoonup\>u,z<rsub|\<varepsilon\>>\<rightharpoonup\>z>
      weakly in <math|W<rsup|1,2>> to <math|u\<in\>U,z\<in\>W<rsup|1,2>\\Z>.
      Then, <math|curl z\<neq\>0> on a set of positive measure
      <math|E\<subset\>\<omega\>> and <math|J<rsup|\<theta\>><around*|(|u,z|)>=+\<infty\>>.
      We need to show that <math|J<rsup|\<theta\>><rsub|\<varepsilon\>><around*|(|u<rsub|\<varepsilon\>>,z<rsub|\<varepsilon\>>|)>>
      diverges. Suppose that there exists a subsequence, not relabeled, such
      that <math|J<rsup|\<theta\>><rsub|\<varepsilon\>><around*|(|u<rsub|\<varepsilon\>>,z<rsub|\<varepsilon\>>|)>\<leqslant\>C>
      but still <math|curl z<rsub|\<varepsilon\>>\<rightharpoonup\>curl z> in
      <math|L<rsup|2>>. In particular, averages over sets should converge,
      but <math|0\<equiv\><big|int><rsub|E>curl
      z<rsub|\<varepsilon\>>\<rightarrow\><big|int><rsub|E>curl z\<neq\>0>, a
      contradiction.<\footnote>
        Alternatively: The <math|curl> operator is bounded from
        <math|W<rsup|1,2>> to <math|L<rsup|2>>, so <math|Z> is (strongly)
        closed and its complement <math|Z<rsup|c>=W<rsup|1,2>\\Z> (strongly)
        open in the <math|L<rsup|2>> topology. Since
        <math|z<rsub|\<varepsilon\>>\<rightharpoonup\>z> in
        <math|W<rsup|1,2>>, it converges strongly in <math|L<rsup|2>> and
        consequently for all <math|\<varepsilon\>> small enough,
        <math|z<rsub|\<varepsilon\>>\<in\>Z<rsup|c>> and
        <math|J<rsup|\<theta\>><rsub|\<varepsilon\>><around*|(|u<rsub|\<varepsilon\>>,z<rsub|\<varepsilon\>>|)>=+\<infty\>>.
      </footnote>
    </step>
  </proof>

  The final ingredient of this subsection is a proof that sequences with
  bounded energy are (weakly) precompact. An application of Lemma
  <inactive|<reference|lem:gamma-convergence-minimisers>> then provides
  convergence of global minimisers. <todo|FIXME: change spaces above too?
  change the implementation? Lagrange multipliers?> In order for this to
  work, we need to assume conditions in the space which provide Korn and
  Poincaré inequalities. We can do this using functions with zero mean, etc.
  as we do in Section <inactive|<reference|sec:minimisers>>, but including
  these conditions in the discrete spaces is not entirely evident. One way is
  by using Lagrange multipliers,but <todo|I'm not sure about the theory
  because the problem is not convex, so standard saddle-point theory won't
  apply. Or will it?>

  <\theorem>
    <dueto|Compactness><label|thm:discrete-vk-compactness>Let
    <math|<around*|(|u<rsub|\<varepsilon\>>,z<rsub|\<varepsilon\>>|)><rsub|\<varepsilon\>\<gtr\>0>>
    be a sequence in <math|<around*|(|V<rsub|\<varepsilon\>>\<cap\><around*|{|g:<big|int>g=0|}>|)><rsup|2>>
    with bounded energy. Then there exist <math|u\<in\>W<rsup|1,2>,z\<in\>Z>
    such that <math|u<rsub|\<varepsilon\>>\<rightharpoonup\>u> and
    <math|z<rsub|\<varepsilon\>>\<rightharpoonup\>z>. in <math|W<rsup|1,2>>.
  </theorem>

  <\proof>
    As above, let <math|A<rsub|\<varepsilon\>>\<assign\><value|grs>u<rsub|\<varepsilon\>>+<frac|1|2>*z<rsub|\<varepsilon\>>\<otimes\>z<rsub|\<varepsilon\>>>,
    and set <math|<around*|\<\|\|\>|F|\<\|\|\>><rsup|2><rsub|Q<rsub|2>>\<assign\><big|int>Q<rsub|2><around*|(|F|)>>.
    Making use of Lemma <reference|lem:numerical-integration>, we can also
    substitute <math|Q<rsub|2>> for <math|Q<rsub|2><rsup|\<varepsilon\>>>.
    With this notation, the sequence having bounded energy means:

    <\equation*>
      <frac|\<theta\>|2>*<around*|\<\|\|\>|A<rsub|\<varepsilon\>>|\<\|\|\>><rsub|Q<rsub|2>><rsup|2>+<frac|1|24>*<around*|\<\|\|\>|\<nabla\>z<rsub|\<varepsilon\>>-B|\<\|\|\>><rsub|Q<rsub|2>><rsup|2>+\<mu\><rsub|\<varepsilon\>>*<around*|\<\|\|\>|curl
      z<rsub|\<varepsilon\>>|\<\|\|\>><rsub|0,2><rsup|2>\<leqslant\>C.
    </equation*>

    Now, all terms being non-negative, by the properties of <math|Q<rsub|2>>
    (Lemma <inactive|<reference|lem:q2-scalar-product>>) we have
    <math|<around*|\<\|\|\>|\<nabla\>z<rsub|\<varepsilon\>>-B|\<\|\|\>><rsub|0,2>\<lesssim\><around*|\<\|\|\>|\<nabla\>z<rsub|\<varepsilon\>>-B|\<\|\|\>><rsub|Q<rsub|2>>\<leqslant\>J<rsup|\<theta\>><rsub|\<varepsilon\>>\<leqslant\>C>,
    and consequently, by Poincaré's inequality

    <\equation*>
      <around*|\<\|\|\>|z<rsub|\<varepsilon\>>|\<\|\|\>><rsub|1,2>\<leqslant\>C.
    </equation*>

    We have then a subsequence (not relabeled) weakly converging in
    <math|W<rsup|1,2>> to some <math|z\<in\>W<rsup|1,2>>. In particular
    <math|\<nabla\>z<rsub|\<varepsilon\>>\<rightharpoonup\>\<nabla\>z> in
    <math|L<rsup|2>> and <math|curl z<rsub|\<varepsilon\>>\<rightharpoonup\>curl
    z>. But also\ 

    <\equation*>
      \<mu\><rsub|\<varepsilon\>>*<around*|\<\|\|\>|curl
      z<rsub|\<varepsilon\>>|\<\|\|\>><rsub|0,2><rsup|2>\<leqslant\>C\<Rightarrow\>curl
      z<rsub|\<varepsilon\>>\<rightarrow\>0<text| in >L<rsup|2>,
    </equation*>

    and therefore <math|curl z=0>, i.e. <math|z\<in\>Z>. Analogously, for the
    sequence <math|u<rsub|\<varepsilon\>>> we can use
    <math|<around*|\<\|\|\>|z<rsub|\<varepsilon\>>\<otimes\>z<rsub|\<varepsilon\>>|\<\|\|\>><rsub|0,2><rsup|2>=<around*|\<\|\|\>|z<rsub|\<varepsilon\>>|\<\|\|\>><rsub|0,4><rsup|4>>
    to bound

    <\equation*>
      <around*|\<\|\|\>|<value|grs> u<rsub|\<varepsilon\>>|\<\|\|\>><rsub|0,2><rsup|2>-<around*|\<\|\|\>|z<rsub|\<varepsilon\>>|\<\|\|\>><rsup|4><rsub|0,4>\<leqslant\><around*|\<\|\|\>|A<rsub|\<varepsilon\>>|\<\|\|\>><rsup|2><rsub|0,2>\<lesssim\><around*|\<\|\|\>|A<rsub|\<varepsilon\>>|\<\|\|\>><rsup|2><rsub|Q<rsub|2>>\<leqslant\>C.
    </equation*>

    By Lemma <inactive|<reference|lem:chap3-korn-poincare>>, the Sobolev
    embedding <math|W<rsup|1,2>\<hookrightarrow\>L<rsup|4>> and the bound on
    <math|<around*|\<\|\|\>|z<rsub|\<varepsilon\>>|\<\|\|\>><rsub|1,2>> we
    then have

    <\equation*>
      <around*|\<\|\|\>|u<rsub|\<varepsilon\>>|\<\|\|\>><rsup|2><rsub|1,2>\<lesssim\><around*|\<\|\|\>|<value|grs>
      u<rsub|\<varepsilon\>>|\<\|\|\>><rsup|2><rsub|0,2>\<lesssim\>1+<around*|\<\|\|\>|z<rsub|\<varepsilon\>>|\<\|\|\>><rsup|4><rsub|0,4>\<lesssim\>1+<around*|\<\|\|\>|z<rsub|\<varepsilon\>>|\<\|\|\>><rsup|4><rsub|1,2>\<leqslant\>C.
    </equation*>

    The sequence <math|<around*|(|u<rsub|\<varepsilon\>>|)><rsub|\<varepsilon\>\<gtr\>0>>
    is therefore also weakly precompact in
    <math|W<rsup|1,2><around*|(|\<omega\>;\<bbb-R\><rsup|2>|)>> and the proof
    is complete.
  </proof>

  <section|Discrete gradient flow>

  For each discrete problem, we compute local minimisers using gradient
  descent, for which the basic result is the following,
  <cite-detail|bartels_numerical_2015|Ÿ4.3.1>

  <\theorem>
    <dueto|Gradient descent>Let <math|V<rsub|\<varepsilon\>>=\<cal-S\><rsup|2><around*|(|\<cal-T\><rsub|\<varepsilon\>>|)><rsup|2>>
    and <math|J<rsup|\<theta\>><rsub|\<varepsilon\>>> be given as in Problem
    <reference|prob:discrete-vk> and let <math|<around*|(|\<cdot\>,\<cdot\>|)><rsub|\<cal-S\>>>
    be a scalar product on <math|\<cal-S\>>. The map
    <math|F<rsub|\<varepsilon\>>:V<rsub|\<varepsilon\>>\<times\>V<rsub|\<varepsilon\>>\<rightarrow\><around*|(|V<rsub|\<varepsilon\>>\<times\>V<rsub|\<varepsilon\>>|)><rprime|'>>
    given by

    <\eqnarray*>
      <tformat|<table|<row|<cell|F<rsup|\<theta\>><rsub|\<varepsilon\>><around*|[|u<rsub|\<varepsilon\>>,z<rsub|\<varepsilon\>>|]><around*|(|\<varphi\><rsub|\<varepsilon\>>,\<psi\><rsub|\<varepsilon\>>|)>>|<cell|\<assign\>>|<cell|\<theta\><big|int><rsub|\<omega\>>Q<rsup|\<varepsilon\>><rsub|2><around|[|<grs>u<rsub|\<varepsilon\>>+<tfrac|1|2>*z<rsub|\<varepsilon\>>\<otimes\>z<rsub|\<varepsilon\>>,<value|grs>\<varphi\><rsub|\<varepsilon\>>+<around*|(|z<rsub|\<varepsilon\>>\<otimes\>\<psi\>|)><rsub|s>|]>*\<mathd\>x>>|<row|<cell|>|<cell|>|<cell|<application-space|1em>+<frac|1|12>*<big|int><rsub|\<omega\>>Q<rsub|2><around*|[|\<nabla\>z<rsub|\<varepsilon\>>-B,\<nabla\>\<psi\><rsub|\<varepsilon\>>|]>*\<mathd\>x>>|<row|<cell|>|<cell|>|<cell|<application-space|1em>+2*\<mu\><rsub|\<varepsilon\>>*<big|int><rsub|\<omega\>>curl
      z<rsub|\<varepsilon\>>*curl \<psi\><rsub|\<varepsilon\>>*\<mathd\>x,<eq-number><label|eq:discrete-vk-curl-gradient>>>>>
    </eqnarray*>

    is the Fréchet derivative of <math|J<rsup|\<theta\>><rsub|\<varepsilon\>>>.
    Given <math|w<rsub|\<varepsilon\>><rsup|0>=<around*|(|u<rsub|\<varepsilon\>><rsup|0>,v<rsub|\<varepsilon\>><rsup|0>|)>\<in\>V<rsub|\<varepsilon\>>\<times\>V<rsub|\<varepsilon\>>>,
    the sequence defined as

    <\equation*>
      w<rsup|j+1><rsub|\<varepsilon\>>\<assign\>w<rsup|j><rsub|\<varepsilon\>>+\<alpha\><rsub|j>*d<rsub|\<varepsilon\>><rsup|j>
    </equation*>

    with <math|d<rsub|\<varepsilon\>><rsup|j>\<in\>\<cal-S\><rsup|2><around*|(|\<cal-T\><rsub|\<varepsilon\>>|)><rsup|2>\<times\>\<cal-S\><rsup|2><around*|(|\<cal-T\><rsub|\<varepsilon\>>|)><rsup|2>>
    such that

    <\equation>
      <label|eq:discrete-gradient-descent><around*|(|d<rsup|j><rsub|\<varepsilon\>>,\<xi\><rsub|\<varepsilon\>>|)><rsub|\<cal-S\>>=-F<rsup|\<theta\>><rsub|\<varepsilon\>><around*|[|w<rsup|j><rsub|\<varepsilon\>>|]><around*|(|\<xi\><rsub|\<varepsilon\>>|)><text|
      for all >\<xi\><rsub|\<varepsilon\>>\<in\>\<cal-S\><rsup|2>\<times\>\<cal-S\><rsup|2>
    </equation>

    and <math|\<alpha\><rsup|j>> determined with line search is energy
    decreasing. A line search means computing the maximal
    <math|\<alpha\><rsub|j>\<in\><around*|{|2<rsup|-k>:k\<in\>\<bbb-N\>|}>>
    such that

    <\equation*>
      J<rsup|\<theta\>><rsub|\<varepsilon\>><around*|(|w<rsup|j><rsub|\<varepsilon\>>+\<alpha\><rsub|j>*d<rsub|\<varepsilon\>><rsup|j>|)>\<leqslant\>J<rsup|\<theta\>><rsub|\<varepsilon\>><around*|(|w<rsup|j><rsub|\<varepsilon\>>|)>-\<rho\>*\<alpha\><rsub|j>*<around*|\<\|\|\>|d<rsup|j><rsub|\<varepsilon\>>|\<\|\|\>><rsup|2><rsub|\<cal-S\>>,
    </equation*>

    where <math|\<rho\>\<in\><around*|(|0,1/2|)>> is the proverbial fudge
    factor.
  </theorem>

  <\proof>
    For the computation of <math|F<rsup|\<theta\>><rsub|\<varepsilon\>>> see
    Appendix <inactive|<reference|sec:>>, where we work with analogous
    functionals. To see that the iteration is energy decreasing use
    <eqref|eq:discrete-gradient-descent> to compute

    <\equation*>
      <frac|\<mathd\>|\<mathd\>\<alpha\>>
      J<rsup|\<theta\>><rsub|\<varepsilon\>><around*|(|w<rsup|j><rsub|\<varepsilon\>>+\<alpha\><rsub|j>*d<rsub|\<varepsilon\>><rsup|j>|)><rsub|\|\<alpha\>=0>=F<rsup|\<theta\>><rsub|\<varepsilon\>><around*|[|w<rsup|j><rsub|\<varepsilon\>>|]><around*|(|d<rsub|\<varepsilon\>><rsup|j>|)>=-<around*|(|d<rsup|j><rsub|\<varepsilon\>>,d<rsup|j><rsub|\<varepsilon\>>|)><rsub|\<cal-S\>>\<leqslant\>0.
    </equation*>

    The existence of <math|\<alpha\><rsub|j>\<gtr\>0> is guaranteed as long
    as <math|J<rsup|\<theta\>><rsub|\<varepsilon\>>\<in\>C<rsup|2><around*|(|V<rsub|\<varepsilon\>><rsup|2>|)>>
    because then we can perform a Taylor expansion and use again
    <eqref|eq:discrete-gradient-descent>:

    <\equation*>
      J<rsup|\<theta\>><rsub|\<varepsilon\>><around*|(|w<rsup|j><rsub|\<varepsilon\>>+\<alpha\><rsub|j>*d<rsub|\<varepsilon\>><rsup|j>|)>=J<rsup|\<theta\>><rsub|\<varepsilon\>><around*|(|w<rsup|j><rsub|\<varepsilon\>>|)>-\<alpha\><rsub|j>*<around*|\<\|\|\>|d<rsup|j><rsub|\<varepsilon\>>|\<\|\|\>><rsup|2><rsub|\<cal-S\>>+\<cal-O\><around*|(|\<alpha\><rsup|2>|)>.
    </equation*>
  </proof>

  <\remark>
    <dueto|Caveat: local and global minimisers> Even though we now know that
    the discrete energies correctly approximate the continuous one, as well
    as any global minimisers, gradient descent on each discrete problem is
    only guaranteed to converge to some local minimiser
    <math|w<rsup|\<star\>><rsub|\<varepsilon\>>>. Lacking some means of
    tracking a particular <math|w<rsup|\<star\>><rsub|\<varepsilon\>>> as
    <math|\<varepsilon\>\<rightarrow\>0>, there is not much one can do to
    prove that our method actually approximates the true global minimisers of
    <math|\<cal-I\><rsub|vK><rsup|\<theta\>>>, even if it were known that a
    global optimum existed (which we only know for <math|\<theta\>\<ll\>1>,
    cf Theorem <todo|<inactive|<reference|>>>).

    One workaround would be to test whether given some sequence of local
    minimisers <math|w<rsup|\<star\>><rsub|\<varepsilon\>>>, there exists
    some fixed radius <math|\<eta\>\<gtr\>0>, independent of
    <math|\<varepsilon\>>, such that each
    <math|w<rsup|\<star\>><rsub|\<varepsilon\>>> is a global minimiser of
    <math|J<rsup|\<theta\>><rsub|\<varepsilon\>>> over the ball
    <math|B<rsub|\<eta\>><around*|(|w<rsup|\<star\>><rsub|\<varepsilon\>>|)>>
    <todo|wait, what? the center moves?> (setting the functional to
    <math|+\<infty\>> outside it). Being bounded, a subsequence would
    converge weakly to some <math|w<rsub|0><rsup|\<star\>>>, local minimiser
    of <math|J<rsup|\<theta\>>> <todo|huh?>.
  </remark>

  <section|Experimental results>

  For the implementation of the discretisation discussed, we employ a vanilla
  <name|FEniCS> installation without our extensions described in the
  appendices, since we do not require special finite elements.

  We set <math|\<omega\>=<wide|B|^><rsub|1><around*|(|0|)>>, a polygonal
  approximation of the unit ball with <todo|number of nodes> and try several
  initial conditions. We apply no body forces but fix one cell to interior
  cell <todo|to force the value of the free constants>. The space
  <math|V<rsub|\<varepsilon\>>> has <todo|number of dofs>. For this domain we
  use as a simple measure of symmetry the quotient of the lengths of the
  principal axes. We implement a general <math|Q<rsub|2>> for isotropic
  homogeneous material with the two <todo|(scaled)> Lamé constants set to
  those of steel at standard conditions. We compute minimisers for increasing
  values of <math|\<theta\>> and examine the symmetry of the final solution
  as well as its energy <todo|but since <math|\<theta\>> increases linearly,
  it is expected that <math|J<rsup|\<theta\>><rsub|\<varepsilon\>>> also
  does, could I factor this out?>

  The first initial configuration is the trivial deformation
  <math|y<rsup|0><rsub|\<varepsilon\>>=0>. Note that because the model is
  prestrained, the ground state is non-trivial and the plate \Pwants\Q to
  reach a lower energy state.

  <big-figure|<inactive|<image|img/|1par|||>>|Initialising with zero
  deformation.>

  The second initial condition tested is an orthotropically skewed
  paraboloid.

  <big-figure|<inactive|<image|img/|1par|||>>|A pringle.>

  For the third initial condition we pick an undulating plane, akin to a
  curtain, with the addition of a fixed side. <todo|It is expected that
  wrinkles appear, etc... Will I see locking?>

  <big-figure|<inactive|<image|img/|1par|||>>|Not your average household
  curtain.>

  <subsection|The critical value of <math|\<theta\>>>

  To explore this, we select the second initial condition and measure
  symmetry as described. The evolution as <math|\<theta\>> grows is depicted
  in Figure <inactive|<reference|>>.

  <big-figure|<inactive|<image|img/|1par|||>>|Symmetry of the minimiser as a
  function of <math|\<theta\>>. <math|\<mu\>> is set to
  <math|\<theta\>/100>.>

  <big-figure|<inactive|<image|img/|1par|||>>|Deviation from the constraint
  as a function of <math|\<theta\>>.>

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

  <\bibliography|bib|tm-alpha|thesis.bib>
    <\bib-list|13>
      <bibitem*|Bar13><label|bib-bartels_approximation_2013>S.<nbsp>Bartels.
      <newblock>Approximation of Large Bending Isometries with Discrete
      Kirchhoff Triangles. <newblock><with|font-shape|italic|SIAM Journal on
      Numerical Analysis>, 51(1):516\U525, jan 2013.<newblock>

      <bibitem*|Bar15><label|bib-bartels_numerical_2015>Sören Bartels.
      <newblock><with|font-shape|italic|Numerical Methods for Nonlinear
      Partial Differential Equations>, <localize|volume><nbsp>47<localize| of
      ><with|font-shape|italic|Springer Series in Computational Mathematics>.
      <newblock>Springer International Publishing, Cham, 2015.<newblock>

      <bibitem*|Bar16><label|bib-bartels_numerical_2016>Sören Bartels.
      <newblock>Numerical solution of a Foppl-von Karman model.
      <newblock>2016.<newblock>

      <bibitem*|BP90><label|bib-babuska_plate_1990>I.<nbsp>Babu²ka<localize|
      and >J.<nbsp>Pitkäranta. <newblock>The plate paradox for hard and soft
      simple support. <newblock><with|font-shape|italic|SIAM Journal on
      Mathematical Analysis>, 21(3):551\U576, may 1990.<newblock>

      <bibitem*|BS92><label|bib-babuska_locking_1992>Ivo Babu²ka<localize|
      and >Manil Suri. <newblock>On Locking and Robustness in the Finite
      Element Method. <newblock><with|font-shape|italic|SIAM Journal on
      Numerical Analysis>, 29(5):1261\U1293, 1992.<newblock>

      <bibitem*|CL90><label|bib-ciarlet_finite_1990>Philippe<nbsp>G.<nbsp>Ciarlet<localize|
      and >Jacques<nbsp>Louis Lions. <newblock><with|font-shape|italic|Finite
      Element Methods (Part 1)>, <localize|volume><nbsp>2<localize| of
      ><with|font-shape|italic|Handbook of numerical analysis>.
      <newblock>Elsevier Science, 1st<localize| edition>, feb 1990.<newblock>

      <bibitem*|DD12><label|bib-demengel_functional_2012>Françoise
      Demengel<localize| and >Gilbert Demengel.
      <newblock><with|font-shape|italic|Functional spaces for the theory of
      elliptic partial differential equations>,
      <localize|volume><nbsp>8<localize| of
      ><with|font-shape|italic|Universitext>. <newblock>Springer,
      2012.<newblock>

      <bibitem*|Geo08><label|bib-georgoulis_inversetype_2008>Emmanuil
      Georgoulis. <newblock>Inverse-type estimates on
      \<#210E\>\<#1D45D\>-finite element spaces and applications.
      <newblock><with|font-shape|italic|Mathematics of Computation>,
      77(261):201\U219, 2008.<newblock>

      <bibitem*|GRS07><label|bib-grossmann_numerical_2007>Christian
      Grossmann, Hans-Görg Roos<localize|, and >Martin Stynes.
      <newblock><with|font-shape|italic|Numerical treatment of partial
      differential equations>. <newblock>Universitext. Springer Berlin
      Heidelberg, Berlin, Heidelberg, 2007.<newblock>

      <bibitem*|MN16a><label|bib-mallik_nonconforming_2016>Gouranga
      Mallik<localize| and >Neela Nataraj. <newblock>A Nonconforming Finite
      Element Approximation for the von Karman equations.
      <newblock><with|font-shape|italic|ESAIM: Mathematical Modelling and
      Numerical Analysis>, 50(2):433\U454, mar 2016. <newblock>Citecount:
      00000.<newblock>

      <bibitem*|MN16b><label|bib-mallik_conforming_2016>Gouranga
      Mallik<localize| and >Neela Nataraj. <newblock>Conforming finite
      element methods for the von Kármán equations.
      <newblock><with|font-shape|italic|Advances in Computational
      Mathematics>, 42(5):1031\U1054, oct 2016. <newblock>Citecount:
      00000.<newblock>

      <bibitem*|Pra01><label|bib-prathap_finite_2001>Gangan Prathap.
      <newblock>Finite element analysis as computation.
      <newblock>2001.<newblock>

      <bibitem*|Qua12><label|bib-quaglino_membrane_2012>Alessio Quaglino.
      <newblock><with|font-shape|italic|Membrane locking in discrete shell
      theories>. <newblock>Doctoral dissertation, Georg-August-Universität
      Göttingen, Göttingen, may 2012.<newblock>
    </bib-list>
  </bibliography>
</body>

<\initial>
  <\collection>
    <associate|font|stix>
    <associate|font-base-size|11>
    <associate|global-author|Miguel de Benito Delgado>
    <associate|global-subject|Numerics...>
    <associate|info-flag|detailed>
    <associate|locus-color|#00007f>
    <associate|math-font|math-stix>
    <associate|page-medium|papyrus>
    <associate|page-screen-margin|false>
    <associate|page-type|b5>
    <associate|page-width-margin|true>
    <associate|preamble|false>
    <associate|save-aux|false>
    <associate|visited-color|#00007f>
  </collection>
</initial>