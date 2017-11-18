<TeXmacs|1.99.5>

<style|<tuple|generic|extra-math>>

<\body>
  \ <chapter|Numerical experiments>

  <todo|Past approaches. Naive first order method and Bartel's semi-implicit
  decoupled gradient flow. Failure with DKTs. Mathematical preliminaries.>

  As can only be expected from a topic originating in structural mechanics
  and materials science, numerical methods for plate models are a huge
  field...

  Here we describe a finite element method for the interpolating energy

  <\equation*>
    \<cal-I\><rsup|\<theta\>><rsub|vK><around*|(|u,v|)>=<frac|\<theta\>|2><big|int><rsub|\<omega\>>Q<rsub|2><around*|(|<grs>u+<tfrac|1|2>*\<nabla\>v\<otimes\>\<nabla\>v|)>*\<mathd\>x+<frac|1|24>*<big|int><rsub|\<omega\>>Q<rsub|2><around*|(|\<nabla\><rsup|2>v-B|)>*\<mathd\>x
  </equation*>

  using a conforming discretization with a penalty term to ensure that we
  obtain gradients as outputs and and a conforming mixed formulation.

  For fixed <math|\<varepsilon\>\<gtr\>0>, define a regular triangulation
  <math|\<cal-T\><rsub|\<varepsilon\>>> of <math|\<omega\>> with triangles
  <math|T> of uniformly bounded diameter <math|\<varepsilon\><rsub|T>\<leqslant\>c*\<varepsilon\>>.
  Define here the space of <todo|discontinuous...>

  Define the nodal interpolant

  <\equation*>
    <wide|\<cal-I\>|^><rsub|\<varepsilon\>><around*|(|v|)>=<big|sum>
  </equation*>

  and the <todo|discretisations>

  <\equation*>
    Q<rsup|\<varepsilon\>><rsub|2><around*|(|F|)>=
  </equation*>

  and

  <\equation*>
    \<cal-I\><rsup|\<theta\>><rsub|\<varepsilon\>,vK><around*|(|u<rsub|\<varepsilon\>>,z<rsub|\<varepsilon\>>|)>=<frac|\<theta\>|2><big|int><rsub|\<omega\>>Q<rsup|\<varepsilon\>><rsub|2><around*|(|<grs>u<rsub|\<varepsilon\>>+<tfrac|1|2>*z<rsub|\<varepsilon\>>\<otimes\>z<rsub|\<varepsilon\>>|)>*\<mathd\>x+<frac|1|24>*<big|int><rsub|\<omega\>>Q<rsup|\<varepsilon\>><rsub|2><around*|(|\<nabla\>z<rsub|\<varepsilon\>>-B<rsub|\<varepsilon\>>|)>*\<mathd\>x+\<mu\>*<big|int><rsub|\<omega\>><around*|\||curl
    z<rsub|\<varepsilon\>>|\|><rsup|2>*\<mathd\>x.
  </equation*>

  The purpose of the penalty term <math|\<mu\>*<around*|\<\|\|\>|curl
  z<rsub|\<varepsilon\>>|\<\|\|\>><rsup|2>> is to ensure that
  <math|z<rsub|\<varepsilon\>>> represents a gradient. However we saw in the
  experiments that one can set <math|\<mu\>=0> and still obtain minimisers
  with vanishing <math|curl>. <todo|The reason this happens...>

  <section|Discretisation of the energy and <math|\<Gamma\>>-convergence>

  <todo|Est: 1week> Discrete functionals <math|\<cal-I\><rsup|\<theta\>><rsub|\<varepsilon\>,vK>>.
  <math|\<Gamma\>>-convergence as <math|\<varepsilon\>\<rightarrow\>0>.
  Compactness.

  <paragraph*|Scaling of the Lamé constants>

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
    <\bib-list|2>
      <bibitem*|BP90><label|bib-babuska_plate_1990>I.<nbsp>Babu²ka<localize|
      and >J.<nbsp>Pitkäranta.<newblock> The plate paradox for hard and soft
      simple support.<newblock> <with|font-shape|italic|SIAM Journal on
      Mathematical Analysis>, 21(3):551\U576, may 1990.<newblock>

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
    <associate|auto-2|<tuple|1|?>>
    <associate|auto-3|<tuple|1|?>>
    <associate|auto-4|<tuple|2|?>>
    <associate|auto-5|<tuple|2.1|?>>
    <associate|auto-6|<tuple|3|?>>
    <associate|auto-7|<tuple|4|?>>
    <associate|auto-8|<tuple|<with|mode|<quote|math>|\<bullet\>>|?>>
    <associate|bib-babuska_plate_1990|<tuple|BP90|?>>
    <associate|bib-prathap_finite_2001|<tuple|Pra01|?>>
  </collection>
</references>

<\auxiliary>
  <\collection>
    <\associate|bib>
      prathap_finite_2001

      babuska_plate_1990
    </associate>
    <\associate|toc>
      <vspace*|2fn><with|font-series|<quote|bold>|math-font-series|<quote|bold>|font-size|<quote|1.19>|1<space|2spc>Numerical
      experiments> <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-1><vspace|1fn>

      <vspace*|1fn><with|font-series|<quote|bold>|math-font-series|<quote|bold>|1<space|2spc>Discretisation
      of the energy and <with|mode|<quote|math>|\<Gamma\>>-convergence>
      <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-2><vspace|0.5fn>

      <with|par-left|<quote|4tab>|Scaling of the Lamé constants
      <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-3><vspace|0.15fn>>

      <vspace*|1fn><with|font-series|<quote|bold>|math-font-series|<quote|bold>|2<space|2spc>Discrete
      gradient flow> <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-4><vspace|0.5fn>

      <with|par-left|<quote|1tab>|2.1<space|2spc>Caveat: Local and global
      minimisers <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-5>>

      <vspace*|1fn><with|font-series|<quote|bold>|math-font-series|<quote|bold>|3<space|2spc>Experimental
      results> <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-6><vspace|0.5fn>

      <vspace*|1fn><with|font-series|<quote|bold>|math-font-series|<quote|bold>|4<space|2spc>Issues
      with discretizations> <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-7><vspace|0.5fn>

      <vspace*|1fn><with|font-series|<quote|bold>|math-font-series|<quote|bold>|Bibliography>
      <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-8><vspace|0.5fn>
    </associate>
  </collection>
</auxiliary>