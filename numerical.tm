<TeXmacs|1.99.5>

<style|<tuple|generic|extra-math|claims>>

<\body>
  <todo|Past approaches. Naive first order method and Bartel's semi-implicit
  decoupled gradient flow. Failure with DKTs. Mathematical preliminaries.>

  Our goal in this chapter is to study the behaviour of minimisers in the
  interpolating regime (see <todo|Section <inactive|<reference|>>>) for an
  isotropic energy density which is homogeneous along the out-of-plane
  component (see Section <inactive|<reference|sec:limit-for-isotropic-energy>>),
  and empirically test the conjectured existence of a critical value
  <math|\<theta\><rsub|c>\<gtr\>0> for which the symmetry of minimisers is
  \Pstrongly\Q broken.

  As can only be expected from a topic originating in structural mechanics
  and materials science, numerical methods for plate models are a vast field
  and as such a comprehensive review falls well beyond the scope of this
  thesis. However, many finite element approaches focus on the Euler-Lagrange
  equations or their equivalent form in terms of the Airy stress function.
  The resulting system is of fourth order and can be solved with conforming
  <math|H<rsup|2>> elements like Argyris or dedicated ones. <todo|Some
  examples...> To avoid the higher number of degrees of freedom,
  non-conforming methods can be used, e.g. .. but a poor choice of finite
  elements can suffer from <em|locking> (cf. Section
  <reference|sec:fem-common-issues>). Classical successful methods employ
  <math|C<rsup|0>>, discrete Kirchhoff triangles (DKT), which we apply to
  some models in Section <inactive|<reference|sec:..>>.

  A recent line of work, upon which we heavily build here, is that of
  <cite|bartels_approximation_2013|bartels_numerical_2016>. The author
  develops discrete gradient flows for the direct computation of minimisers
  of non-linear Kirchhoff and von Kármán models and
  <math|\<Gamma\>>-convergence and compactness results prove the convergence
  of discrete energies to continuous ones, as well as their respective
  minimisers. Crucially, <cite|bartels_numerical_2016> uses DKTs for the
  discretisation of the out-of-plane displacements <math|v>. These allow for
  a representation of derivatives at nodes in the mesh which is decoupled
  from function values, enabling the computation of a discrete gradient
  projecting <math|\<nabla\>v> into a standard <math|P2> space for the
  gradient <math|\<nabla\><rsub|\<varepsilon\>>v<rsub|\<varepsilon\>>>. This
  circumvents the lack of <math|C<rsup|1>> smoothness of DKTs which would
  otherwise make them unsuitable to approximate solutions
  <math|v\<in\>H<rsup|2>>.

  The book <cite|bartels_numerical_2015> provides a systematic and
  comprehensive introduction to the methods applied in those papers and (in a
  modest fashion) here. In Section <inactive|<reference|>> we describe our
  implementation of <cite|bartels_approximation_2013> and the required
  Hermite and DKT elements in <name|FEniCS>.

  <chapter|Discretisation>

  We wish to investigate minimal energy configurations of the following
  energy functional:

  <\equation*>
    \<cal-I\><rsup|\<theta\>><rsub|vK><around*|(|u,v|)>=<frac|\<theta\>|2><big|int><rsub|\<omega\>>Q<rsub|2><around*|(|<grs>u+<tfrac|1|2>*\<nabla\>v\<otimes\>\<nabla\>v|)>*\<mathd\>x+<frac|1|24>*<big|int><rsub|\<omega\>>Q<rsub|2><around*|(|\<nabla\><rsup|2>v-B|)>*\<mathd\>x,
  </equation*>

  where <math|<around*|(|u,v|)>\<in\>W<rsup|1,2><around*|(|\<omega\>;\<bbb-R\><rsup|2>|)>\<times\>W<rsup|2,2><around*|(|\<omega\>;\<bbb-R\><rsup|2>|)>>
  and <math|B\<in\>\<bbb-R\><rsup|2\<times\>2><rsub|sym>> is constant. We
  implement gradient descent in a non-conforming method using
  <math|C<rsup|0>> Lagrange elements.<\footnote>
    Sadly, despite of significant advances in the integration of DKT elements
    into <name|FEniCS>' framework (cf. Section <inactive|<reference|sec:>>),
    lack of time prevented us from implementing a version of
    <cite|bartels_numerical_2016> for our functional.
  </footnote> The first step is to transform the problem into a constrained
  minimisation problem:

  <\with|font-shape|italic>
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
  </with>

  We can now use <math|H<rsup|1>>-conforming elements but, for simplicity of
  implementation, instead of adding the constraint into the discrete spaces
  thus obtaining a truly conforming discretisation, we add a penalty term
  <math|\<mu\><rsub|\<varepsilon\>>*<around*|\<\|\|\>|curl
  z<rsub|\<varepsilon\>>|\<\|\|\>><rsup|2>> to ensure that the solutions
  <math|z<rsub|\<varepsilon\>>> are close to gradients.

  Assume from now on that <math|\<omega\>> is a polygonal domain. For fixed
  <math|\<varepsilon\>\<gtr\>0>, define a <dfn|shape-regular>
  (<todo|Definition <inactive|<reference|>>>) triangulation
  <math|\<cal-T\><rsub|\<varepsilon\>>> of <math|\<omega\>> with triangles
  <math|T> of uniformly bounded diameter <math|\<varepsilon\><rsub|T>\<leqslant\>c*\<varepsilon\>>.
  The discrete energy is

  <\equation>
    <label|eq:discrete-vk-curl-energy>J<rsup|\<theta\>><rsub|\<varepsilon\>><around*|(|u<rsub|\<varepsilon\>>,z<rsub|\<varepsilon\>>|)>=<frac|\<theta\>|2><big|int><rsub|\<omega\>>Q<rsup|\<varepsilon\>><rsub|2><around*|(|<grs>u<rsub|\<varepsilon\>>+<tfrac|1|2>*z<rsub|\<varepsilon\>>\<otimes\>z<rsub|\<varepsilon\>>|)>*\<mathd\>x+<frac|1|24>*<big|int><rsub|\<omega\>>Q<rsub|2><around*|(|\<nabla\>z<rsub|\<varepsilon\>>-B|)>*\<mathd\>x+\<mu\><rsub|\<varepsilon\>>*<big|int><rsub|\<omega\>><around*|\||curl
    z<rsub|\<varepsilon\>>|\|><rsup|2>*\<mathd\>x,
  </equation>

  for <math|u<rsub|\<varepsilon\>>,z<rsub|\<varepsilon\>>\<in\>V<rsub|\<varepsilon\>>\<times\>V<rsub|\<varepsilon\>>>
  with

  <\equation*>
    V<rsub|\<varepsilon\>>\<assign\><around*|{|v<rsub|\<varepsilon\>>\<in\>C<around*|(|<wide|\<omega\>|\<wide-bar\>>;\<bbb-R\><rsup|2>|)>:v<rsub|\<varepsilon\>\|T>\<in\>P<rsub|2><around*|(|T|)><rsup|2><text|
    for all >T\<in\>\<cal-T\><rsub|\<varepsilon\>>|}>
  </equation*>

  being the standard Lagrange <math|P<rsub|2>> finite element space
  (<todo|but why did I use <math|P2>?> <todo|see Section
  <inactive|<reference|>> for the construction>). Quadrature rules will be
  chosen to be exact for this polynomial degree. Because functions in this
  space are Lipschitz over each compact triangle, they are globally Lipschitz
  and <math|V<rsub|\<varepsilon\>>\<subset\>W<rsup|1,2><around*|(|\<omega\>;\<bbb-R\><rsup|2>|)>>.
  However <math|V<rsub|\<varepsilon\>>\<nsubset\>Z> since we do not impose
  any constraints. Notice the presence of the interpolated quadratic forms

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
  following standard interpolation estimate:

  <\lemma>
    <label|lem:interpolation-estimate>Let
    <math|v\<in\>W<rsup|k,2><around*|(|<wide|\<omega\>|\<wide-bar\>>;\<bbb-R\><rsup|2>|)>>
    and let <math|\<cal-T\><rsub|\<varepsilon\>>> be a shape-regular
    triangulation of the polygonal domain
    <math|<wide|\<omega\>|\<wide-bar\>>>. Let
    <math|<wide|I|^><rsub|\<varepsilon\>>> be the nodal interpolation
    operator onto <math|P<rsub|k-1>>. Then there exists some <math|C\<gtr\>0>
    independent of <math|\<varepsilon\>> such that for every
    <math|0\<leqslant\>r\<leqslant\>k>:

    <\equation*>
      <around*|\<\|\|\>|<wide|I|^><rsub|\<varepsilon\>><around*|(|v|)>-v|\<\|\|\>><rsub|r,2>\<leqslant\>C*\<varepsilon\><rsup|k-r>*<around*|\<\|\|\>|D<rsup|k>v|\<\|\|\>><rsub|r,2>.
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

  <\remark>
    <dueto|Scaling of the penalty>The penalty
    <math|\<mu\><rsub|\<varepsilon\>>=\<mu\><around*|(|\<varepsilon\>|)>>
    needs to explode as <math|\<varepsilon\>\<rightarrow\>0> in order for the
    functionals to <math|\<Gamma\>>-converge (Theorem
    <reference|thm:discrete-vk-gamma-convergence>). However, large penalties
    often affect negatively the condition number of the system, so that an
    adequate choice for <math|\<mu\><rsub|\<varepsilon\>>> dependent on the
    mesh size <math|\<varepsilon\>> is required
    (<cite-detail|grossmann_numerical_2007|p.416>). We have not explictly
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
    large values of <math|\<theta\>> have a detrimental effect for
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
    Experiments seemed to indicate that under some circumstances one can set
    <math|\<mu\>=0> and still obtain minimisers with vanishing <math|curl>.
    However, when <math|\<theta\>> is increased and approaches the
    (conjectured) critical value, long energy plateaus are traversed after
    which large, markedly non physical deformations take place.
  </remark>

  <section|<math|\<Gamma\>>-convergence>

  <\lemma>
    <label|lem:numerical-integration><dueto|Numerical integration>Let...
    then...
  </lemma>

  <\proof>
    Interpolation estimate Lemma <reference|lem:interpolation-estimate> and
    standard computations <cite-detail|grossmann_numerical_2007|Ÿ4.5.3>.
  </proof>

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
    <math|z\<in\>Z>, <math|curl<around*|(|\<rho\><rsub|\<varepsilon\>>\<star\>z|)>=\<rho\><rsub|\<varepsilon\>>
    \<star\> curl z>.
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
    Note first that, because of Lemma <reference|lem:numerical-integration>,
    under the assumption that <todo|energy + norm of <math|u,z>> is bounded,
    we can substitute <math|Q<rsub|2>> for
    <math|Q<rsub|2><rsup|\<varepsilon\>>> in
    <math|J<rsup|\<theta\>><rsub|\<varepsilon\>>>.

    <\step|Upper bound>
      By Lemmas <reference|lem:curl-free-smooth-functions-dense> and
      <inactive|<reference|lem:gamma-convergence-dense-subset>> it is enough
      to consider smooth functions. Let then
      <math|<around*|(|u,z|)>\<in\>U\<times\>Z> and <math|C<rsup|\<infty\>>>
      and define <math|u<rsub|\<varepsilon\>>\<assign\>\<cal-I\><rsup|\<varepsilon\>><around*|(|u|)>,z<rsub|\<varepsilon\>>\<assign\>\<cal-I\><rsup|\<varepsilon\>><around*|(|z|)>>,
      where <math|\<cal-I\><rsup|\<varepsilon\>>> is the nodal interpolant
      defined in <eqref|eq:nodal-interpolant>. The interpolation estimate in
      Lemma <reference|lem:interpolation-estimate> shows the strong
      convergence in <math|W<rsup|1,2>> of these sequences towards <math|u>
      and <math|z> as <math|\<varepsilon\>\<rightarrow\>0>. In particular
      they are bounded and so are <math|Q<rsub|2><around*|(|<value|grs>u<rsub|\<varepsilon\>>+<frac|1|2>*z\<otimes\>z|)>\<leqslant\>C*<around*|(|<around*|\<\|\|\>|<value|grs>u<rsub|\<varepsilon\>>|\<\|\|\>><rsub|0,2>+<around*|\<\|\|\>|z<rsub|\<varepsilon\>>|\<\|\|\>><rsub|0,4>|)>\<leqslant\>C>
      and <math|Q<rsub|2><around*|(|\<nabla\>z-B|)>>. By dominated convrgence
      the first two integrals converge to the desired limit.

      Finally, by the same interpolation estimate and the assumptions:
      <math|\<mu\><rsub|\<varepsilon\>>*<around*|\<\|\|\>|curl
      <around*|(|\<cal-I\><rsup|\<varepsilon\>><around*|(|z|)>-z|)>|\<\|\|\>><rsub|0,2>=o<around*|(|1|)>>
      as <math|\<varepsilon\>\<rightarrow\>0>, so that

      <\equation*>
        J<rsup|\<theta\>><rsub|\<varepsilon\>><around*|(|u<rsub|\<varepsilon\>>,z<rsub|\<varepsilon\>>|)>\<rightarrow\>J<rsup|\<theta\>><around*|(|u,z|)>.
      </equation*>
    </step>

    <step|Lower bound|Let <math|<around*|(|u<rsub|\<varepsilon\>>,z<rsub|\<varepsilon\>>|)>\<in\>V<rsub|\<varepsilon\>>\<times\>V<rsub|\<varepsilon\>>>
    converge weakly in <math|H<rsup|1>> to some
    <math|<around*|(|u,z|)>\<in\>U\<times\>Z>>
  </proof>

  <\theorem>
    Compactness
  </theorem>

  <section|Discrete gradient flow>

  <todo|Est: 3 days>

  <subsection|Caveat: Local and global minimisers>

  <todo|There's a catch with using <math|\<Gamma\>>-convergence and gradient
  descent...>

  <section|Experimental results>

  Results for <math|\<theta\>=0> and <math|\<theta\>\<gg\>1>. Symmetry break.
  Nice plots.

  <section|Issues with discretizations>

  Discretizations for lower dimensional theories can face complications with
  the infamous <em|locking phenomena>. In a nutshell, these mean that
  discrete solutions \Plock\Q to stiff states of lower (even zero) bending or
  shearing than the analytic ones, typically as one penalty parameter
  increases. Historically they were first met as <math|C<rsup|0>>
  discretizations became popular in the 70s for linear theories like
  Timoshenko beams and they are best explained in this context.

  Consider the energy for a Timoshenko beam:

  <\equation*>
    \<Pi\>=<big|int><rsub|0><rsup|L><around*|[|<tfrac|1|2>*b*\<theta\><rsub|,x><rsup|2>+<tfrac|1|2>*\<alpha\>*<around*|(|\<theta\>-w<rsub|,x>|)><rsup|2>-q*w|]>*\<mathd\>x,
  </equation*>

  where <math|w=w<around*|(|x|)>> is the <dfn|transverse deflection> and
  <math|\<theta\>=\<theta\><around*|(|x|)>> is the <dfn|face rotation>
  (rotation of the normal) of the <dfn|neutral axis> (so
  <math|\<kappa\>=\<theta\><rsub|,x>> is its curvature), and
  <math|b<around|(|x|)>=E<around|(|x|)>*I<around|(|x|)>> is the product of
  <dfn|Young's modulus> <math|E> and the <dfn|area moment of inertia>
  <math|I> of the beam. This functional will recover the elementary beam
  theory as the <dfn|shear rigidity> <math|\<alpha\>\<rightarrow\>\<infty\>>,
  which happens as the beam becomes thinner, also enforcing the Kirchhoff
  constraint that the <dfn|shear strain> at each point of <math|\<omega\>>:

  <\equation*>
    \<gamma\>=\<theta\>-w<rsub|,x>,
  </equation*>

  be zero. Some computations substituting linear and quadratic polynomial
  approximations <math|<wide|\<theta\>|^>> and <math|<wide|w|^>> tell us the
  following (see <cite-detail|prathap_finite_2001|Ch. 5, 6> for the details):

  <\itemize-dot>
    <item>If one uses linear elements for both quantities, then as
    <math|\<alpha\>\<rightarrow\>\<infty\>>, both are asymptotocally locked
    to <math|0>.

    <item>If quadratic elements are used instead, then a spurious constraint
    on the bending strain <math|<wide|\<kappa\>|^>> appears which locks it to
    a constant value and induces oscillations in the shear
    <math|<wide|\<gamma\>|^>>.

    <item>If instead <math|<wide|\<theta\>|^>> is assumed linear and
    <math|<wide|w|^>> quadratic, the shear strain <math|<wide|\<gamma\>|^>>
    is linear and not artificially constrained anymore, so that no locking
    happens.
  </itemize-dot>

  This simple example shows that finite element discretizations must pay
  special attention to the choice of function spaces for each of the unknown
  and any hidden (compatibility) constraints that may linger because of them.

  <todo|Our particular choice of function spaces is safe because...>

  Another instance of unexpected behaviour is known as the Babu²ka paradox
  <cite|babuska_plate_1990>, which can happen in e.g. the Kirchhoff model
  when both vertical and tangential displacements are fixed at the boundaries
  of a polygonal domain (so-called \Phard\Q support constraints). Note
  however that <todo|our simulations cannot suffer from this issue>.

  <\bibliography|bib|tm-alpha|thesis.bib>
    <\bib-list|7>
      <bibitem*|Bar13><label|bib-bartels_approximation_2013>S.<nbsp>Bartels.<newblock>
      Approximation of Large Bending Isometries with Discrete Kirchhoff
      Triangles.<newblock> <with|font-shape|italic|SIAM Journal on Numerical
      Analysis>, 51(1):516\U525, jan 2013.<newblock>

      <bibitem*|Bar15><label|bib-bartels_numerical_2015>Sören
      Bartels.<newblock> <with|font-shape|italic|Numerical Methods for
      Nonlinear Partial Differential Equations>,
      <localize|volume><nbsp>47<localize| of
      ><with|font-shape|italic|Springer Series in Computational
      Mathematics>.<newblock> Springer International Publishing, Cham,
      2015.<newblock>

      <bibitem*|Bar16><label|bib-bartels_numerical_2016>Sören
      Bartels.<newblock> Numerical solution of a Foppl-von Karman
      model.<newblock> 2016.<newblock>

      <bibitem*|BP90><label|bib-babuska_plate_1990>I.<nbsp>Babu²ka<localize|
      and >J.<nbsp>Pitkäranta.<newblock> The plate paradox for hard and soft
      simple support.<newblock> <with|font-shape|italic|SIAM Journal on
      Mathematical Analysis>, 21(3):551\U576, may 1990.<newblock>

      <bibitem*|DD12><label|bib-demengel_functional_2012>Françoise
      Demengel<localize| and >Gilbert Demengel.<newblock>
      <with|font-shape|italic|Functional spaces for the theory of elliptic
      partial differential equations>, <localize|volume><nbsp>8<localize| of
      ><with|font-shape|italic|Universitext>.<newblock> Springer,
      2012.<newblock>

      <bibitem*|GRS07><label|bib-grossmann_numerical_2007>Christian
      Grossmann, Hans-Görg Roos<localize|, and >Martin Stynes.<newblock>
      <with|font-shape|italic|Numerical treatment of partial differential
      equations>.<newblock> Universitext. Springer Berlin Heidelberg, Berlin,
      Heidelberg, 2007.<newblock>

      <bibitem*|Pra01><label|bib-prathap_finite_2001>Gangan
      Prathap.<newblock> Finite element analysis as computation.<newblock>
      2001.<newblock>
    </bib-list>
  </bibliography>
</body>

<initial|<\collection>
</collection>>

<\references>
  <\collection>
    <associate|auto-1|<tuple|1|?>>
    <associate|auto-2|<tuple|3|?>>
    <associate|auto-3|<tuple|1|?>>
    <associate|auto-4|<tuple|1|?>>
    <associate|auto-5|<tuple|2|?>>
    <associate|auto-6|<tuple|2.1|?>>
    <associate|auto-7|<tuple|3|?>>
    <associate|auto-8|<tuple|4|?>>
    <associate|auto-9|<tuple|<with|mode|<quote|math>|\<bullet\>>|?>>
    <associate|bib-babuska_plate_1990|<tuple|BP90|?>>
    <associate|bib-bartels_approximation_2013|<tuple|Bar13|?>>
    <associate|bib-bartels_numerical_2015|<tuple|Bar15|?>>
    <associate|bib-bartels_numerical_2016|<tuple|Bar16|?>>
    <associate|bib-demengel_functional_2012|<tuple|DD12|?>>
    <associate|bib-grossmann_numerical_2007|<tuple|GRS07|?>>
    <associate|bib-prathap_finite_2001|<tuple|Pra01|?>>
    <associate|eq:discrete-vk-curl-energy|<tuple|2|?>>
    <associate|eq:nodal-interpolant|<tuple|3|?>>
    <associate|eq:vk-curl-energy|<tuple|1|?>>
    <associate|lem:curl-free-smooth-functions-dense|<tuple|5|?>>
    <associate|lem:interpolation-estimate|<tuple|1|?>>
    <associate|lem:numerical-integration|<tuple|4|?>>
    <associate|thm:discrete-vk-gamma-convergence|<tuple|6|?>>
  </collection>
</references>

<\auxiliary>
  <\collection>
    <\associate|bib>
      bartels_approximation_2013

      bartels_numerical_2016

      bartels_numerical_2015

      bartels_approximation_2013

      grossmann_numerical_2007

      grossmann_numerical_2007

      grossmann_numerical_2007

      demengel_functional_2012

      prathap_finite_2001

      babuska_plate_1990
    </associate>
    <\associate|toc>
      <vspace*|2fn><with|font-series|<quote|bold>|math-font-series|<quote|bold>|font-size|<quote|1.19>|1<space|2spc>Discretisation>
      <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-1><vspace|1fn>

      <with|par-left|<quote|4tab>|Scaling of the Lamé constants
      <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-2><vspace|0.15fn>>

      <with|par-left|<quote|4tab>|Scaling of
      <with|mode|<quote|math>|\<theta\>> <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-3><vspace|0.15fn>>

      <vspace*|1fn><with|font-series|<quote|bold>|math-font-series|<quote|bold>|1<space|2spc><with|mode|<quote|math>|\<Gamma\>>-convergence>
      <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-4><vspace|0.5fn>

      <vspace*|1fn><with|font-series|<quote|bold>|math-font-series|<quote|bold>|2<space|2spc>Discrete
      gradient flow> <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-5><vspace|0.5fn>

      <with|par-left|<quote|1tab>|2.1<space|2spc>Caveat: Local and global
      minimisers <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-6>>

      <vspace*|1fn><with|font-series|<quote|bold>|math-font-series|<quote|bold>|3<space|2spc>Experimental
      results> <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-7><vspace|0.5fn>

      <vspace*|1fn><with|font-series|<quote|bold>|math-font-series|<quote|bold>|4<space|2spc>Issues
      with discretizations> <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-8><vspace|0.5fn>

      <vspace*|1fn><with|font-series|<quote|bold>|math-font-series|<quote|bold>|Bibliography>
      <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-9><vspace|0.5fn>
    </associate>
  </collection>
</auxiliary>