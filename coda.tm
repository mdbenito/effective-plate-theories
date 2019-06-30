<TeXmacs|1.99.10>

<style|generic>

<\body>
  <chapter*|Coda: Discretization of classical beam and plate
  models><label|app:classical-models>

  After a very brief overview of the setting and notation for finite element
  approximations using cubic Hermite elements and the coordinate
  transformation they require, we detail some aspects of our implementation
  for the <name|FEniCS> library<\footnote>
    We work with version <tt|2017.2.0.dev> and our custom extensions to the
    modules <name|FFC> and <name|FIAT>.
  </footnote> <cite|alnaes_fenics_2015|logg_automated_2012> and finish with
  their application to Euler-Bernoulli beams and linear Kirchhoff plates.

  <section|Setting>

  We fix a polygonal domain <math|\<omega\>\<subset\>\<bbb-R\><rsup|2>> (the
  <dfn|physical domain>) and a <dfn|triangulation>
  <math|\<cal-T\><rsub|\<varepsilon\>>>, partitioning <math|\<omega\>> in
  triangles such that no vertex lies in the interior of any edge
  <cite-detail|brenner_mathematical_2008|Ÿ3.3.11>. The triangulation is
  assumed to be <dfn|shape-regular>, meaning that triangles are \Pnever too
  pointy\Q in the sense that one has a lower bound
  <math|\<rho\><rsub|\<varepsilon\>>\<gtr\>0> on the minimal radius of the
  greatest circle that can be inscribed in a triangle.

  In broad terms, given some function space <math|V>, the standard procedure
  to build a corresponding finite element space <math|V<rsub|\<varepsilon\>>>
  requires:

  <\enumerate>
    <item>The triangulation <math|\<cal-T\><rsub|\<varepsilon\>>>.

    <item>A reference simplex <math|<wide|K|^>\<subset\>\<bbb-R\><rsup|d>>
    with an associated set <math|<wide|\<cal-L\>|^>> of linear forms
    (<em|degrees of freedom> or <em|dofs>) over
    <math|P<rsub|p><around*|(|<wide|K|^>|)>>, the space of <em|polynomials of
    degree up to <math|p>> over <math|<wide|K|^>>, defining a (dual) local
    polynomial basis <math|<wide|\<cal-V\>|^>> of
    <math|P<rsub|p><around*|(|<wide|K|^>|)>> (<em|shape
    functions>).<\footnote>
      The polynomials of <math|<wide|\<cal-V\>|^>> are themselves expressed
      in a fixed polynomial basis with good numerical properties, in
      particular better condition numbers for the stiffness matrices than the
      standard basis of monomials <cite-detail|logg_automated_2012|Ÿ4.3.2>.
    </footnote>

    <item>A set of invertible affine maps
    <math|<around*|{|\<b-x\><rsup|K>|}><rsub|K\<in\>\<cal-T\><rsub|\<varepsilon\>>>>
    between <math|<wide|K|^>> and each simplex
    <math|K\<in\>\<cal-T\><rsub|\<varepsilon\>>>.

    <item>A transformation <math|\<cal-F\><rsub|K>:<wide|\<cal-V\>|^><around*|(|P<rsub|p><around*|(|<wide|K|^>|)>|)>\<rightarrow\>\<cal-V\><around*|(|P<rsub|p><around*|(|K|)>|)>>
    preserving the duality property of <math|<wide|\<cal-V\>|^>> and
    <math|<wide|\<cal-L\>|^>>.

    <item>A <em|local-to-global dof mapping> <math|\<iota\><rsub|K>>,
    assigning local dofs in each <math|K\<in\>\<cal-T\><rsub|\<varepsilon\>>>
    to global dofs in <math|V<rsub|\<varepsilon\>>>.
  </enumerate>

  Furthermore one must design methods to:

  <\enumerate>
    <item>Interpolate functions <math|g\<in\>V> into
    <math|V<rsub|\<varepsilon\>>>, e.g. <math|H<rsup|1>>-projection or
    quasi-interpolants.

    <item>Compute integrals of linear forms defined over
    <math|V<rsub|\<varepsilon\>>>.

    <item>Set boundary conditions.
  </enumerate>

  In this Appendix we will be concerned with items 2, 3 and 4 in the first
  list and 1 and 3 in the second, since these require implementation for the
  current (<tt|2017.2.0.dev>) version of <name|FEniCS>. We work in
  <math|d\<in\><around*|{|1,2|}>> dimensions, with polynomials of degree
  <math|p=3> and a particular choice of degrees of freedom giving rise to the
  classic <em|Hermite finite element>. This element is a generalization of
  cubic Hermite interpolating polynomials in one dimension which has been in
  the literature since at least <cite|ciarlet_general_1972>. The dofs are
  given by function and partial derivative evaluation at the nodes of the
  triangulation (plus evaluation at the barycenters in 2D), which results in
  <math|C<rsup|1>> function spaces in 1D. In 2D, since continuity of partial
  derivatives is only ensured at the nodes but not at the edges, the
  resulting function spaces are not in <math|C<rsup|1>>
  <cite-detail|brenner_mathematical_2008|Proposition 3.3.17>, hence not in
  <math|H<rsup|2><around*|(|\<omega\>|)>>. This will be relevant for some
  <math|4<rsup|th>> order problems of interest below, since the
  discretisation will not be conforming as described above.<\footnote>
    For an introduction to approximations and errors for non-conforming
    discretisations, see <cite-detail|grossmann_numerical_2007|Ÿ4.5>.
  </footnote>

  <section|Cubic Hermite elements in 2D>

  Although we will be working with both one- and two-dimensional models, we
  find it better to describe Hermite elements in 2D, where some of their
  specific properties are highlighted.

  <\notation*>
    In this section <math|\<alpha\>,i,p\<in\><around*|{|1,2,3|}>> and
    <math|j,k,m,q,r,s\<in\><around*|{|1,2|}>>.
  </notation*>

  <subsection|The reference simplex and shape functions>

  Let <math|<wide|K|^>> be a <dfn|reference simplex> in 2D with vertices
  <math|<wide|v|^><rsup|\<alpha\>>> and <math|\<b-x\>:<wide|K|^>\<rightarrow\>K>
  be a non-degenerate affine transformation into one of the cells of the
  physical domain <math|\<omega\>>, with inverse mapping
  <math|<wide|\<b-x\>|^>:K\<rightarrow\><wide|K|^>> (Figure
  <reference|fig:reference-triangle>).

  <big-figure|<with|gr-mode|<tuple|edit|math-at>|gr-frame|<tuple|scale|1cm|<tuple|0.0800044gw|0.129978gh>>|gr-geometry|<tuple|geometry|0.703393par|0.284681par|center>|gr-grid|<tuple|empty>|gr-grid-old|<tuple|cartesian|<point|0|0>|1>|gr-edit-grid-aspect|<tuple|<tuple|axes|none>|<tuple|1|none>|<tuple|10|none>>|gr-edit-grid|<tuple|empty>|gr-edit-grid-old|<tuple|cartesian|<point|0|0>|1>|gr-point-size|2ln|gr-text-at-halign|center|gr-text-at-valign|axis|<graphics||<line|<point|0|0>|<point|2.0|0.0>|<point|0.0|2.0>|<point|0.0|0.0>>|<line|<point|3.99241|0.583642>|<point|6.45378026193941|2.40544384177801>|<point|7.1321107289324|0.932497684878952>|<point|3.97302883979362|0.583642016139701>>|<with|point-size|2ln|<point|3.99241|0.583642>>|<with|point-size|2ln|<point|6.45378|2.40544>>|<with|point-size|2ln|<point|7.13211|0.932498>>|<with|point-size|2ln|<point|0|2>>|<with|point-size|2ln|<point|0|0>>|<with|point-size|2ln|<point|2|0>>|<with|point-size|2ln|<point|0.678281|0.622404>>|<with|arrow-end|\<gtr\>|<spline|<point|1.74423|1.06816>|<point|2.77141486969176|1.47516205847334>|<point|4.10869493319222|1.4170194470168>>>|<math-at|\<b-x\>|<point|2.65513|1.72711>>|<with|point-size|2ln|<point|6.12431|1.3395>>|<math-at|<wide|K|^>|<point|0.755457|1.70444>>|<math-at|K|<point|5.54253|2.22773>>|<with|text-at-valign|top|text-at-halign|center|<math-at|<wide|v|^><rsup|1>|<point|-0.3|0>>>|<with|text-at-valign|bottom|text-at-halign|center|<math-at|<wide|v|^><rsup|3>|<point|-0.3|2.2>>>|<with|text-at-valign|top|text-at-halign|center|<math-at|<wide|v|^><rsup|2>|<point|2.3|0>>>|<with|text-at-valign|top|text-at-halign|center|<math-at|v<rsup|1>|<point|3.8|0.4>>>|<with|text-at-valign|top|text-at-halign|center|<math-at|v<rsup|2>|<point|7.2|0.7>>>|<with|text-at-valign|bottom|text-at-halign|center|<math-at|v<rsup|3>|<point|6.7|2.5>>>|<with|text-at-valign|axis|text-at-halign|center|<math-at|v<rsup|0>|<point|6.4|1.3>>>|<with|text-at-valign|axis|text-at-halign|center|<math-at|<wide|v|^><rsup|0>|<point|0.4|0.6>>>>>|<label|fig:reference-triangle>The
  reference triangle and the mapping <math|\<b-x\>>>

  Let <math|P<rsub|3>=P<rsub|3><around*|(|<wide|K|^>|)>> be the space of
  <dfn|polynomials of order up to >3 defined over <math|<wide|K|^>>. We
  define 10 linear forms (the <dfn|degrees of freedom> or <dfn|dofs>) in the
  dual <math|P<rsub|3><around*|(|<wide|K|^>|)><rprime|'>> as follows: for
  each vertex <math|<wide|v|^><rsup|\<alpha\>>> in <math|<wide|K|^>> add one
  point evaluation

  <\equation*>
    l<rsup|\<alpha\>><rsub|1><around*|(|f|)>\<assign\>f<around*|(|<wide|v|^><rsup|\<alpha\>>|)>,
  </equation*>

  and evaluation of both partial derivatives

  <\equation*>
    l<rsub|i+1><rsup|\<alpha\>><around*|(|f|)>\<assign\>f<rsub|,i><around*|(|<wide|v|^><rsup|\<alpha\>>|)>,<space|2em>i\<in\><around*|{|1,2|}>.
  </equation*>

  Finally at the barycenter <math|<wide|v|^><rsup|0>> of <math|<wide|K|^>>
  add a last evaluation

  <\equation*>
    l<rsub|0><around*|(|f|)>\<assign\>f<around*|(|<wide|v|^><rsup|0>|)>.
  </equation*>

  The linear forms <math|<wide|\<cal-L\>|^>\<assign\><around*|{|<wide|l|^><rsup|\<alpha\>><rsub|i>|}>\<cup\><around*|{|<wide|l|^><rsub|0>|}>>
  are a basis of <math|P<rsub|3><around*|(|<wide|K|^>|)><rprime|'>> with dual
  <math|<wide|\<cal-V\>|^>=<around*|{|<wide|\<varphi\>|^><rsub|0>|}>\<cup\><around*|{|<wide|\<varphi\>|^><rsub|i><rsup|\<alpha\>>|}>>
  <cite-detail|brenner_mathematical_2008|3.x.11>. Reindexing the last 9
  functions with <math|k=3*<around*|(|\<alpha\>-1|)>+i>, this means that
  <math|<wide|\<cal-V\>|^>> consists of 10 polynomials
  <math|<wide|\<varphi\>|^><rsub|k>\<in\>P<rsub|3><around*|(|<wide|K|^>|)>>
  called <dfn|shape functions>, such that the following <dfn|duality
  property> holds:

  <\equation>
    <label|eq:delta-property><wide|l|^><rsub|j><around*|(|<wide|\<varphi\>|^><rsub|k>|)>=\<delta\><rsub|j\<nocomma\>k>,<space|2em>j,k\<in\><around*|{|0,\<ldots\>,9|}>.
  </equation>

  In particular <math|<wide|l|^><rsub|1><around*|(|<wide|\<varphi\>|^><rsub|1>|)>=<wide|\<varphi\>|^><rsub|1><around*|(|<wide|v|^><rsub|1>|)>=1>,
  <math|<wide|l|^><rsub|2><around*|(|<wide|\<varphi\>|^><rsub|2>|)>=\<partial\><rsub|1><wide|\<varphi\>|^><rsub|2><around*|(|<wide|v|^><rsub|1>|)>=1>
  and <math|<wide|l|^><rsub|3><around*|(|<wide|\<varphi\>|^><rsub|3>|)>=\<partial\><rsub|2><wide|\<varphi\>|^><rsub|3><around*|(|<wide|v|^><rsub|1>|)>=1>
  but <math|<wide|l|^><rsub|1><around*|(|<wide|\<varphi\>|^><rsub|2>|)>=<wide|\<varphi\>|^><rsub|2><around*|(|<wide|v|^><rsub|1>|)>=0>
  and so on.<\footnote>
    To avoid any possible confusions, we note here that in our
    implementation, <math|<wide|\<varphi\>|^><rsub|0>> is actually assigned
    the <math|10<rsup|th>> position in the array of basis functions.
  </footnote>

  <\big-figure>
    <image|img/hermite2d-w-0.eps|0.32par|||><image|img/hermite2d-w-1.eps|0.32par|||><image|img/hermite2d-w-2.eps|0.32par|||>

    <image|img/hermite2d-w-3.eps|0.32par|||><image|img/hermite2d-w-4.eps|0.32par|||><image|img/hermite2d-w-5.eps|0.32par|||>

    <image|img/hermite2d-w-6.eps|0.32par|||><image|img/hermite2d-w-7.eps|0.32par|||><image|img/hermite2d-w-8.eps|0.32par|||>

    <htab|38mm><image|img/hermite2d-w-9.eps|0.32par|||><htab|5mm>
  </big-figure|The ten Hermite shape functions over the reference triangle.
  <math|<wide|\<varphi\>|^><rsub|0>> is depicted last.>

  <subsection|The local basis over a physical element>

  For each physical cell <math|K\<in\>\<cal-T\><rsub|\<varepsilon\>>>, the
  degrees of freedom <math|<wide|\<cal-L\>|^>> are mapped into another basis
  <math|\<cal-L\>=<around*|{|l<rsub|i>:P<rsub|3><around*|(|K|)>\<rightarrow\>\<bbb-R\>|}>>
  of <math|P<rsub|3><around*|(|K|)><rprime|'>> by simple identification of
  the vertices: <math|l<rsup|\<alpha\>><rsub|1><around*|(|f|)>\<assign\>f<around*|(|v<rsup|\<alpha\>>|)>,l<rsup|\<alpha\>><rsub|2><around*|(|f|)>\<assign\>\<partial\><rsub|1>f<around*|(|v<rsup|\<alpha\>>|)>,l<rsup|\<alpha\>><rsub|3><around*|(|f|)>\<assign\>\<partial\><rsub|2>f<around*|(|v<rsup|\<alpha\>>|)>>,
  whereas the reference shape functions are mapped onto <dfn|local basis
  functions> over <math|K> by means of a mapping

  <\equation*>
    <wide|\<varphi\>|^>\<mapsto\>\<varphi\>\<assign\>\<cal-F\><rsub|K><around*|(|<wide|\<varphi\>|^>|)>.
  </equation*>

  For standard Lagrange elements (i.e. when <math|\<cal-L\>> consists only of
  point evaluation forms), the immediate choice
  <math|\<cal-F\><rsub|K><around*|(|<wide|\<varphi\>|^>|)>\<assign\><wide|\<varphi\>|^>\<circ\><wide|\<b-x\>|^>>
  would map <math|<wide|\<cal-V\>|^>> into a basis of
  <math|P<rsub|3><around*|(|K|)>> which fulfills the duality property
  <eqref|eq:delta-property> wrt. <math|\<cal-L\>>. However, note that in
  general:

  <\equation*>
    <wide|\<varphi\>|^><rsub|,i><around*|(|<wide|x|^>|)>\<neq\><around*|(|<wide|\<varphi\>|^>\<circ\><wide|\<b-x\>|^>|)><rsub|,i><around*|(|\<b-x\><around*|(|<wide|x|^>|)>|)>,
  </equation*>

  so that <eqref|eq:delta-property> will not hold in <math|K> for the partial
  derivatives. For the images of the Hermite pairs of dofs
  <math|<around*|(|<wide|\<varphi\>|^><rsub|2><rsup|\<alpha\>>,<wide|\<varphi\>|^><rsub|3><rsup|\<alpha\>>|)>>
  we require a different transformation which at vertex
  <math|v<rsup|\<alpha\>>> of <math|K> sets the shape functions to a linear
  combination of all the shape functions at
  <math|<wide|v|^><rsup|\<alpha\>>>.

  <\definition*>
    Let

    <\equation*>
      \<Phi\><rsub|\<alpha\>>\<assign\><around*|(|\<varphi\><rsub|1><rsup|\<alpha\>>,\<varphi\><rsub|2><rsup|\<alpha\>>,\<varphi\><rsub|3><rsup|\<alpha\>>|)><rsup|\<top\>>,<space|2em><wide|\<Phi\>|^><rsub|\<alpha\>>\<assign\><around*|(|<wide|\<varphi\>|^><rsub|1><rsup|\<alpha\>>,<wide|\<varphi\>|^><rsub|2><rsup|\<alpha\>>,<wide|\<varphi\>|^><rsub|3><rsup|\<alpha\>>|)><rsup|\<top\>>,
    </equation*>

    and define

    <\equation*>
      H\<assign\><matrix|<tformat|<table|<row|<cell|1>|<cell|0>|<cell|0>>|<row|<cell|0>|<cell|\<b-x\><rsub|1,1>>|<cell|\<b-x\><rsub|1,2>>>|<row|<cell|0>|<cell|\<b-x\><rsub|2,1>>|<cell|\<b-x\><rsub|2,2>>>>>>.
    </equation*>

    The <dfn|Hermite transformation> <math|\<cal-F\><rsub|K>> is given by the
    matrix <math|H> as:

    <\equation>
      <label|eq:hermite-transform>\<Phi\><rsub|\<alpha\>><around*|(|x|)>=\<cal-F\><rsub|K><around*|(|<wide|\<Phi\>|^><rsub|\<alpha\>><around*|(|<wide|\<b-x\>|^><around*|(|x|)>|)>|)>\<assign\>H<around*|(|<wide|\<b-x\>|^><around*|(|x|)>|)>*<wide|\<Phi\>|^><rsub|\<alpha\>><around*|(|<wide|\<b-x\>|^><around*|(|x|)>|)>.
    </equation>
  </definition*>

  <\proposition>
    The Hermite transformation <math|\<cal-F\><rsub|K>>:

    <\enumerate>
      <item>maps <math|<wide|\<cal-V\>|^>> into a basis <math|\<cal-V\>> of
      <math|P<rsub|3><around*|(|K|)>>,

      <item>respects property <eqref|eq:delta-property>.
    </enumerate>
  </proposition>

  <\proof>
    The matrix <math|H> is obtained by solving the linear system resulting
    from imposing condition <eqref|eq:delta-property> for a linear
    combination of the relevant shape functions
    <cite-detail|solin_partial_2006|Ÿ6.4.3>. Property 1 follows from the fact
    that <math|\<b-x\>> is non-singular, hence <math|det H=det
    D\<b-x\>\<neq\>0>. Property 2 for the point evaluations is clear and for
    the others it is a matter of applying the chain rule:
    <math|l<rsub|2><around*|(|\<varphi\><rsub|2>|)>=\<partial\><rsub|1>\<varphi\><rsub|2><around*|(|v<rsub|1>|)>=\<b-x\><rsub|1,k><around*|(|<wide|v|^><rsub|1>|)>*<wide|\<varphi\>|^><rsup|\<alpha\>><rsub|k,l><around*|(|<wide|v|^><rsub|1>|)>*<wide|\<b-x\>|^><rsub|l,1><around*|(|v<rsub|1>|)>=\<b-x\><rsub|1,k><around*|(|<wide|v|^><rsub|1>|)>*\<delta\><rsub|k\<nocomma\>l>*<wide|\<b-x\>|^><rsub|l,1><around*|(|v<rsub|1>|)>=1>,
    where <math|k,l\<in\><around*|{|1,2|}>>.
  </proof>

  If we look at the entries related to partial derivatives we have:

  <\equation*>
    \<varphi\><rsub|i+1><rsup|\<alpha\>><around*|(|x|)>=<around*|(|\<b-x\><rsub|i,j>*<wide|\<varphi\>|^><rsup|\<alpha\>><rsub|j>|)><around*|(|<wide|\<b-x\>|^><around*|(|x|)>|)>.
  </equation*>

  Using the chain rule and the fact that <math|D H=0>, we obtain

  <\equation*>
    D \<Phi\><rsub|\<alpha\>><around*|(|x|)>=<around*|(|H*D
    <wide|\<Phi\>|^><rsub|\<alpha\>>|)><around*|(|<wide|\<b-x\>|^><around*|(|x|)>|)>*D<wide|\<b-x\>|^><around*|(|x|)>,
  </equation*>

  where the last term <math|D<wide|\<b-x\>|^>> comes from the affine change
  of coordinates and is also present in the Lagrange case. Component-wise:

  <\equation>
    <label|eq:hermite-first-derivatives>\<varphi\><rsub|i,j><rsup|\<alpha\>><around*|(|x|)>=<around*|(|H<rsub|i\<nocomma\>k>*<wide|\<varphi\>|^><rsup|\<alpha\>><rsub|k,l>|)><around*|(|<wide|\<b-x\>|^><around*|(|x|)>|)>*<wide|\<b-x\>|^><rsub|l,j><around*|(|x|)>,<space|2em>i\<in\><around*|{|1,2,3|}>.
  </equation>

  Each partial derivative <math|\<varphi\><rsub|i,j><rsup|\<alpha\>>>,
  <math|j\<in\><around*|{|1,2|}>> is a linear combination of the derivatives
  of both reference basis functions <math|<wide|\<varphi\>|^><rsub|k,l><rsup|\<alpha\>>>
  with weights given by <math|\<nabla\> \<b-x\><rsub|l>>:

  <\equation*>
    \<varphi\><rsub|i+1,j><rsup|\<alpha\>><around*|(|x|)>=<around*|(|\<b-x\><rsub|i,k>*<wide|\<varphi\>|^><rsup|\<alpha\>><rsub|k,l>|)><around*|(|<wide|\<b-x\>|^><around*|(|x|)>|)>*<wide|\<b-x\>|^><rsub|l,j><around*|(|x|)>,<space|2em>i\<in\><around*|{|1,2|}>.
  </equation*>

  For the second derivatives we have a similar expression, again thanks to
  <math|D<rsup|2> \<b-x\>=0>:

  <\equation*>
    \<varphi\><rsub|i+1,j\<nocomma\>k><rsup|\<alpha\>>=\<b-x\><rsub|i,p>*<wide|\<varphi\>|^><rsup|\<alpha\>><rsub|p,q\<nocomma\>r>*<wide|\<b-x\>|^><rsub|q,j>*<wide|\<b-x\>|^><rsub|r,k>,<space|2em>i\<in\><around*|{|1,2|}>,
  </equation*>

  i.e.

  <\equation*>
    D<rsup|2> \<varphi\><rsup|\<alpha\>><rsub|i+1>=D<rsup|\<top\>><wide|\<b-x\>|^>*<around*|(|\<b-x\><rsub|i,1>*D<rsup|2><wide|\<varphi\>|^><rsub|2><rsup|\<alpha\>>+\<b-x\><rsub|i,2>*D<rsup|2><wide|\<varphi\>|^><rsub|3><rsup|\<alpha\>>|)>*D
    <wide|\<b-x\>|^>,<space|2em>i\<in\><around*|{|1,2|}>.
  </equation*>

  And if we use <math|H> (the sums are over
  <math|p\<in\><around*|{|1,2,3|}>,q,r\<in\><around*|{|1,2|}>>):

  <\equation>
    <label|eq:hermite-second-derivatives>\<varphi\><rsub|i,j\<nocomma\>k><rsup|\<alpha\>>=H<rsub|i\<nocomma\>p>*<wide|\<varphi\>|^><rsup|\<alpha\>><rsub|p,q\<nocomma\>r>*<wide|\<b-x\>|^><rsub|q,j>*<wide|\<b-x\>|^><rsub|r,k>.
  </equation>

  Here as before, we obtain a linear combination of the second derivatives of
  both reference basis functions <math|D<rsup|2>
  <wide|\<varphi\>|^><rsup|\<alpha\>><rsub|j>> with weights given by
  <math|\<nabla\> \<b-x\><rsub|i>>. The terms
  <math|D<rsup|\<top\>><wide|\<b-x\>|^>> and <math|D<wide|\<b-x\>|^>> are
  once more the same as if we had only used the inverse mapping
  <math|<wide|\<b-x\>|^>> to change variables.<\footnote>
    With <math|3> derivatives <math|\<varphi\><rsub|i,j\<nocomma\>k\<nocomma\>m><rsup|\<alpha\>>=H<rsub|i\<nocomma\>p>*<wide|\<varphi\>|^><rsup|\<alpha\>><rsub|p,q\<nocomma\>r\<nocomma\>s>*<wide|\<b-x\>|^><rsub|q,j>*<wide|\<b-x\>|^><rsub|r,k>*<wide|\<b-x\>|^><rsub|s,m>>,
    and so on.
  </footnote>

  <subsection|The global basis for <math|V<rsub|\<varepsilon\>>>>

  With the previous construction we obtain a collection of triples
  <math|<around*|{|<around*|(|K,\<cal-V\><rsub|K>,\<cal-L\><rsub|K>|)>|}><rsub|K\<in\>\<cal-T\><rsub|\<varepsilon\>>>>.
  We now gather all of the shape functions into a basis for a polynomial
  space <math|V<rsub|\<varepsilon\>>> with the help of a collection of
  <dfn|local-to-global maps> <math|\<iota\><rsub|K>>. These map indices local
  to a simplex into a global set and ensure any continuity properties by
  requiring local dofs to agree. Specifically, for each
  <math|K\<in\>\<cal-T\><rsub|\<varepsilon\>>> we define

  <\equation*>
    \<iota\><rsub|K>:I<rsub|K>=<around*|{|1,\<ldots\>,n<rsub|K>|}>\<rightarrow\>I=<around*|{|1,\<ldots\>,N|}>.
  </equation*>

  This defines a family of linear functionals
  <math|\<cal-L\>=<around*|{|l<rsub|i>|}><rsub|i=1><rsup|N>> via

  <\equation*>
    l<rsub|\<iota\><rsub|K><around*|(|i|)>><around*|(|v|)>\<assign\>l<rsub|i><rsup|K><around*|(|v<rsub|\|K>|)>,<space|2em>i\<in\>I<rsub|K>,
  </equation*>

  for every <math|v\<in\>V<rsub|\<varepsilon\>>>, where
  <math|V<rsub|\<varepsilon\>>> consists of the functions <math|v>
  satisfying:

  <\enumerate>
    <item><math|v<rsub|\|K>\<in\>\<cal-V\><rsub|K>>.

    <item>For all <math|K,K<rprime|'>> and
    <math|<around*|(|i,i<rprime|'>|)>\<in\>I<rsub|K>\<times\>I<rsub|K<rprime|'>>>
    such that <math|\<iota\><rsub|K><around*|(|i|)>=\<iota\><rsub|K<rprime|'>><around*|(|i<rprime|'>|)>>
    it holds that

    <\equation*>
      l<rsub|i><rsup|K><around*|(|v<rsub|\|K>|)>=l<rsup|K<rprime|'>><rsub|i<rprime|'>><around*|(|v<rsub|\|K<rprime|'>>|)>.
    </equation*>
  </enumerate>

  <subsection|The nodal interpolant><label|sec:nodal-interpolant>

  As already mentioned, at some point we must interpolate the data of the
  problem into <math|V<rsub|\<varepsilon\>>>. Here are three choices, from
  fastest and less accurate to slowest and most accurate
  <cite-detail|solin_partial_2006|Ÿ6.3.8>.

  <\enumerate>
    <item>If the data is smooth enough, compute the nodal interpolant.

    <item>Use nodal interpolation of vertex and derivatives plus local
    orthogonal projections in the element interiors. This improves the nodal
    interpolant in the interior for dimensions 2 or greater or higher order
    Hermite elements.

    <item>Use a global orthogonal projection to compute the best interpolant
    in the <math|H<rsup|2>>-sense. If the boundary conditions allow it (e.g.
    if we have Dirichlet and Poincaré's inequality holds) then one can use
    the <math|H<rsup|2><rsub|0>> seminorm.<\footnote>
      Implementation is straightforward after defining the relevant forms in
      the UFL file and writing a small <c++> wrapper for the solution of the
      system.
    </footnote>
  </enumerate>

  The <dfn|local nodal interpolant> of a function <math|g\<in\>C<rsup|1>>
  over a triangle <math|K> of the mesh is given by

  <\equation*>
    I<rsub|K><around*|(|g|)>=l<rsub|0><around*|(|g|)>*\<varphi\><rsub|0>+<big|sum><rsub|\<alpha\>=1><rsup|3><big|sum><rsub|i=1><rsup|3>l<rsup|\<alpha\>><rsub|i><around*|(|g|)>*\<varphi\><rsub|i>
  </equation*>

  where <math|l<rsup|\<alpha\>><rsub|i><around*|(|g|)>=\<partial\><rsub|i-1>
  g<around*|(|v<rsup|\<alpha\>>|)>> and <math|\<partial\><rsub|0>
  f\<assign\>f>, and <math|\<varphi\><rsub|i>> are the shape
  functions.<\footnote>
    Here a difficulty particular to the symbolic representation of functions
    in <name|FEniCS> as expressions presents itself, namely: How should one
    compute the derivatives of an <cpp|Expression> object? Should we extend
    the interface of <cpp|ufc::function> to include differentiation? A simple
    first solution is to only allow interpolation of expressions whose
    derivative can be evaluated, e.g. via automatic differentiation. In
    <name|Python>, using <name|autograd> <cite|maclaurin_autograd_2014> it is
    straightforward to implemement a decorator extending any
    <python|Callable> for the evaluation of partial derivatives and this is
    the path we first take.
  </footnote> The <dfn|global interpolant> is defined analogously, over all
  triangles. In Lemma <reference|lem:interpolation-estimate> we saw that,
  assuming <math|g\<in\>W<rsup|2,2><around*|(|\<omega\>|)>>, this interpolant
  enjoys a global approximation property:

  <\equation*>
    \<varepsilon\><rsup|-1>*<around*|\<\|\|\>|I<around*|(|g|)>-g|\<\|\|\>><rsub|0,2>+<around*|\<\|\|\>|D<around*|(|I<around*|(|g|)>-g|)>|\<\|\|\>><rsub|0,2>\<lesssim\>\<varepsilon\>*<around*|\<\|\|\>|D<rsup|2>g|\<\|\|\>><rsub|0,2>.
  </equation*>

  <subsection|Imposing boundary conditions>

  A standard way of imposing Dirichlet boundary conditions (and the one used
  in <name|FEniCS>) is to force the coefficients of the discrete solution
  corresponding to nodal Lagrange shape functions at the boundary to have the
  desired values. If the solution has to equal some value <math|g<rsub|0>> at
  a point whose corresponding global dof has index <math|i<rsub|0>>, then
  this is easily achieved by setting <math|A<rsub|i<rsub|0>\<nocomma\>j>=\<delta\><rsub|i<rsub|0>\<nocomma\>j>>
  for all <math|j> and <math|b<rsub|i<rsub|0>>=g<rsub|0>> before solving the
  system, see <cite-detail|quarteroni_numerical_2009|Ÿ8.4.5>.<\footnote>
    Actually, one would like to preserve any symmetries that the system may
    have without the boundary conditions and the operation described would
    break them. This can be avoided if the boundary condition is applied
    element-wise during the assembly.
  </footnote>

  One must be careful however with Hermite elements, since not all dofs at a
  boundary node in the mesh are of Lagrange type: setting the Hermite ones
  effectively fixes the first derivatives of the solution at that point, not
  its value.<\footnote>
    This turns out to be an issue with the current version of <name|FEniCS>,
    where <cpp|DirichletBC> assumes that all dofs at a mesh node stem from
    point evaluations (as does most of the library). See the implementation
    details in Section <reference|sec:bcs-implementation> below.
  </footnote>

  <subsection|Computing integrals>

  The contribution <math|a<rsup|K>> from element <math|K> to the stiffness
  matrix requires computing some integral. For example, if we are
  discretising the biharmonic equation <math|\<Delta\><rsup|2>u=f>, assuming
  homogeneous boundary conditions, the corresponding bilinear form is
  <math|a<around*|(|u,v|)>=<big|int>\<Delta\>u*\<Delta\>v>, so we need to
  compute

  <\equation*>
    a<rsup|K><around*|(|\<varphi\><rsub|j><rsup|<around*|(|1|)>>,\<varphi\><rsup|<around*|(|2|)>><rsub|i>|)>=<big|int><rsub|K>\<Delta\>\<varphi\><rsub|j><rsup|<around*|(|1|)>>*\<mathLaplace\>\<varphi\><rsup|<around*|(|2|)>><rsub|i>*\<mathd\>x.
  </equation*>

  This is computed transforming the integral to the reference element where
  the shape functions are actually defined, using <math|\<cal-F\>> introduced
  above.<\footnote>
    Notice in this example that even if <math|V<rsub|\<varepsilon\>>\<nsubset\>H<rsup|2>>
    globally, we can still compute the Laplacian in the interior of each
    element <math|K>. However, the normal derivatives in
    <math|V<rsub|\<varepsilon\>>> might present discontinuities across
    boundaries, so we must modify <math|a<rsup|K>> to enforce some sort of
    weak continuity (see below).
  </footnote> In order to actually compute the integrals, we develop a
  quadrature representation of the bilinear form as described in
  <cite|olgaard_optimizations_2010> as opposed to a <em|tensor
  representation>, cf. <cite-detail|logg_automated_2012|Chapter 8>.

  <section|The Euler-Bernoulli beam model><label|sec:euler-bernoulli>

  As a first test of our implementation of Hermite elements we use a one
  dimensional model for which these provide a conforming approximation. For
  convergence and stability analyses, see e.g. <cite|solin_partial_2006>.

  \ The classical Euler-Bernoulli model studies the deformation of the
  midplane of a beam subjected to a transversal load, under the fundamental
  kinematical assumptions that after the deformation the normals to the
  midplane:

  <\itemize-dot>
    <item>do not bend,

    <item>do not stretch,

    <item>remain orthogonal to the midplane.
  </itemize-dot>

  This effectively reduces a 2D beam problem to a 1D problem which is
  adequate for thin beams and small strains even with large global
  deformations: it is a <em|physically linear> but <em|geometrically
  non-linear> theory. For thicker beams, Timoshenko's theory, which accounts
  for internal shear forces, yields more accurate predictions. For a detailed
  description of the kinematic assumptions and the scope of these theories,
  see e.g. <todo|<inactive|<cite|>>>

  We set <math|\<omega\>\<assign\><around*|(|a,b|)>> to be the midplane of
  the beam represented by the domain <math|\<Omega\>=\<omega\>\<times\><around*|(|-h/2,h/2|)>\<subset\>\<bbb-R\><rsup|2>>.
  Conservation of momentum and linear constitutive relations yield the
  equation <cite-detail|solin_partial_2006|Ÿ6.1.1>

  <\equation>
    <label|eq:euler-bernoulli><frac|\<mathd\><rsup|2>|\<mathd\>x<rsup|2>>
    <around*|(|b<around|(|x|)>*<frac|\<mathd\><rsup|2>|\<mathd\>x<rsup|2>>
    u<around|(|x|)>|)>=f<around*|(|x|)>,
  </equation>

  where the <dfn|flexural rigidity> <math|b<around|(|x|)>=E<around|(|x|)>*I<around|(|x|)>>
  is the product of <dfn|Young's modulus> <math|E> and the <dfn|area moment
  of inertia> of the beam <math|I>.<\footnote>
    For steel (with \<less\> 0.3% carbon) at 21\<degree\>C, the modulus is
    <math|E=203.4\<cdot\>10<rsup|9>> Pa and since our beam has a constant
    square cross section of side 0.01m, we have
    <math|I=8\<cdot\>10<rsup|-10>>.
  </footnote>

  <subsection|Weak formulation>

  For consistency with notation for higher dimensions, write
  <math|\<nabla\>u=<frac|\<mathd\>|\<mathd\>x> u> and
  <math|\<Delta\>u=<frac|\<mathd\><rsup|2>|\<mathd\>x<rsup|2>>*u>. Let
  <math|V> be a subspace of <math|H<rsup|2><around*|(|\<omega\>|)>> to be
  specified later. Multiplying <eqref|eq:euler-bernoulli> by a test function
  <math|v\<in\>V> and integrating by parts we arrive at

  <\equation*>
    <big|int><rsub|\<omega\>>b*\<Delta\>u*\<Delta\>v*\<mathd\>x-<around|[|b*\<Delta\>u*\<nabla\>v|]><rsub|a><rsup|b>+<around|[|\<nabla\><around|(|b*\<Delta\>u|)>*v|]><rsub|a><rsup|b>=<big|int><rsub|\<omega\>>f*v\<mathd\>x.
  </equation*>

  In order for these integrals to make sense we may take
  <math|b\<in\>L<rsup|\<infty\>><around*|(|\<omega\>|)>> and
  <math|f\<in\>L<rsup|2><around|(|\<omega\>|)>> (or even
  <math|H<rsup|-2><around*|(|\<omega\>|)>>). As always, the definition of
  <math|V> and the final form of the equation are determined by our choices
  for the four boundary conditions that in this case have to be specified:

  <paragraph*|Essential boundary conditions>Split the boundary
  <math|\<gamma\>=<around*|{|a,b|}>> into (possibly empty) sets
  <math|\<gamma\><rsub|u>,\<gamma\><rsub|\<theta\>>\<subset\><around*|{|a,b|}>>.
  We fix either the <dfn|deflections> <math|u<around|(|\<alpha\>|)>> at
  <math|\<alpha\>\<in\>\<gamma\><rsub|u>> or the <dfn|slopes>
  <math|u<rprime|'><around|(|\<alpha\>|)>> at
  <math|\<alpha\>\<in\>\<gamma\><rsub|\<theta\>>> or both. These conditions
  are incorporated into the definition of <math|V>. For example if we
  <em|clamp> the beam at an horizontal position we have

  <\equation*>
    V=V<rsub|<text|clamped>>=<around*|{|u\<in\>H<rsup|2><around*|(|\<omega\>|)>:u<around*|(|\<alpha\>|)>=u<rsub|\<alpha\>>,u<rprime|'><around*|(|\<alpha\>|)>=u<rprime|'><rsub|\<alpha\>>,\<alpha\>=1,2|}>.
  </equation*>

  <paragraph*|Natural boundary conditions>For
  <math|\<alpha\>\<in\>\<gamma\><rsub|M>\<subset\><around|{|a,b|}>>, we can
  fix the <dfn|bending moment>:

  <\equation*>
    M<around*|(|\<alpha\>|)>=<around|(|b*\<Delta\>u|)><around|(|\<alpha\>|)>,
  </equation*>

  which for general <math|x\<in\>\<omega\>> is the torque exerted by forces
  surrounding <math|x>. If for example we find solutions such that
  <math|M<around*|(|a|)>=0>, then we are assuming that the left end of the
  beam is free to rotate, i.e. that it undergoes no bending due to torque.
  Alternatively we can set the <dfn|shear force> at
  <math|\<alpha\>\<in\>\<gamma\><rsub|F>\<subset\><around*|{|a,b|}>>:

  <\equation*>
    F<around*|(|\<alpha\>|)>=<around*|[|\<nabla\>*<around|(|b*\<Delta\>*u|)>|]><around|(|\<alpha\>|)>,
  </equation*>

  which is the resultant of transversal forces at <math|x\<in\>\<omega\>>.
  This will in general be zero at the ends.

  After choosing some combination of the conditions the problem is:

  <\problem>
    Find <math|u\<in\>V> such that for all <math|v\<in\>V>:

    <\equation*>
      <big|int><rsub|\<omega\>>b*\<Delta\>u*\<Delta\>v*\<mathd\>x=<big|int><rsub|\<omega\>>f*v*\<mathd\>x+<big|int><rsub|\<gamma\><rsub|M>>M*\<nabla\>v*\<mathd\>s-<big|int><rsub|\<gamma\><rsub|F>>F*v*\<mathd\>s,
    </equation*>

    with <math|V,\<gamma\><rsub|M>,\<gamma\><rsub|F>> to be specified and
    such that <math|\<gamma\><rsub|u>\<uplus\>\<gamma\><rsub|F>=<around*|{|a,b|}>>
    and <math|\<gamma\><rsub|\<theta\>>\<uplus\>\<gamma\><rsub|M>=<around*|{|a,b|}>>.
  </problem>

  A simple application of Hölder and Poincaré is required to check the
  conditions for existence in Lax-Milgram's Lemma. For ellipticity, assume
  that <math|b> is bounded away from zero.

  Cubic Hermite elements, which are <math|C<rsup|1>> in <math|\<bbb-R\>>,
  provide a conforming discretisation for this problem
  <cite-detail|solin_partial_2006|p. 218>. The specification of the linear
  form and the assembly of the stiffness matrix are done using <name|dolfin>
  compiled to use the extensions to <name|FIAT> and <name|FFC> which we
  detail below. Boundary conditions need special handling because derivatives
  have their own dofs, see also the implementation details in Section
  <reference|sec:bcs-implementation>.

  <subsection|Clamped beam>

  We look for a solution with clamped boundaries, i.e.
  <math|u<around|(|a|)>=u<around|(|b|)>=u<rprime|'><around|(|a|)>=u<rprime|'><around|(|b|)>=0>.
  Because of the essential constraints, the terms corresponding to the
  natural ones in the weak formulation vanish and we are left with:

  <\equation*>
    V=V<rsub|clamped>=<around|{|v\<in\>H<rsup|2><around|(|\<Omega\>|)>:v<around|(|\<alpha\>|)>=v<rsub|\<alpha\>>,v<rprime|'><around|(|\<alpha\>|)>=v<rprime|'><rsub|\<alpha\>>,\<alpha\>=1,2|}>.
  </equation*>

  and <math|\<gamma\><rsub|M>=\<gamma\><rsub|F>=\<emptyset\>>.

  <big-figure|<image|img/clamped-beam.eps|0.8par|||>|Clamped steel beam under
  the effect of gravity alone.>

  <subsection|Cantilevered beam>

  One boundary is clamped, e.g. <math|u<around|(|a|)>=u<rprime|'><around|(|a|)>=0>,
  and the other is left hanging freely, so that no bending moment (i.e. no
  torque) and no shear force appear, e.g. assuming constant <math|E> and
  <math|I>: <math|u<rprime|''><around|(|b|)>=u<rprime|'''><around|(|b|)>=0>.

  We can generalise this to the case where we hang a mass from the free end
  of the beam. The downward force will introduce shear, e.g.
  <math|u<rprime|'''><around|(|b|)>=-m*g>, with <math|m> the mass of the
  object and <math|g> gravity. Just set <math|m=0> for the first situation.

  <big-figure|<image|img/cantilevered-beam.eps|0.8par|||>|Cantilevered steel
  beam with a weight hanging from the right endpoint.>

  <subsection|Simply supported beam>

  The beam rests on two point supports at its ends. Displacements are fixed
  at both ends with <math|u<around|(|a|)>=u<around|(|b|)>=0>, but since the
  beam is free to rotate, it experiences no torque at these points, i.e. the
  bending moments are zero: <math|u<rprime|''><around|(|a|)>=u<rprime|''><around|(|b|)>=0>,
  so we can plug in the natural boundary condition <math|M=0> and the problem
  is: Find <math|u\<in\>V=H<rsup|2><rsub|0><around|(|\<omega\>|)>> such that
  for all <math|v\<in\>V>:

  <\equation*>
    <big|int><rsub|\<omega\>>b*\<Delta\>u*\<Delta\>v*\<mathd\>x+<big|int><rsub|\<gamma\>>\<nabla\>*<around|(|b*\<Delta\>u|)>*v\<mathd\>s=<big|int><rsub|\<omega\>>f*v*\<mathd\>x.
  </equation*>

  <big-figure|<image|img/supported-beam.eps|0.8par|||>|Simply supported steel
  beam under the effect of gravity alone.>

  <section|The biharmonic equation>

  We now use Hermite elements for a non-conforming discretisation of a fourth
  order problem in <math|\<bbb-R\><rsup|2>>. Following the example in
  <name|dolfin>'s repository, we consider the <dfn|biharmonic equation>:

  <\equation*>
    \<nabla\><rsup|4>u=f<text| over >\<Omega\>=<around|[|0,\<pi\>|]>\<times\>[-\<mathpi\>/2,\<mathpi\>/2]
  </equation*>

  with source <math|f> given by

  <\equation*>
    f<around|(|x,y|)>=4*sin <around|(|x|)>*cos <around|(|y|)>
  </equation*>

  and homogeneous boundary conditions

  <\equation*>
    u=0 <text| and >\<nabla\><rsup|2>u=0
  </equation*>

  on the whole boundary. The analytic solution is

  <\equation*>
    u<around*|(|x,y|)>=sin<around*|(|x|)>*cos<around*|(|y|)>.
  </equation*>

  For the discretisation we use an interior penalty method which imposes weak
  continuity of the normal derivatives across facets and enables the use of
  non-conforming spaces (see e.g. <cite|brenner_interior_2005> for a rigorous
  analysis of interior penalty methods). This results in the following weak
  formulation:

  <\problem>
    Let <math|V<rsub|h>> be a finite element space of Lagrange or Hermite
    type, with polynomial degree 3. Find <math|u\<in\>V<rsub|h>> such that

    <\equation*>
      a<around*|(|u,v|)>=<big|int><rsub|\<Omega\>>v*f*\<mathd\>x
    </equation*>

    holds for all <math|v\<in\>V<rsub|h>>, where\ 

    <\eqnarray*>
      <tformat|<table|<row|<cell|a<around*|(|u,v|)>>|<cell|\<assign\>>|<cell|<big|sum><rsub|K\<in\><with|math-font|cal|\<cal-T\><rsub|h>>><big|int><rsub|K>\<nabla\><rsup|2>u*\<nabla\><rsup|2>v*\<mathd\>x-<big|int><rsub|\<Gamma\><rsub|K>><around*|\<langle\>|\<nabla\><rsup|2>*u|\<rangle\>>*<around*|\<llbracket\>|\<nabla\>v|\<rrbracket\>><space|0.17em>\<mathd\>s>>|<row|<cell|>|<cell|>|<cell|<application-space|1em>-<big|int><rsub|\<Gamma\><rsub|K>><around*|\<llbracket\>|\<nabla\>u|\<rrbracket\>><around*|\<langle\>|\<nabla\><rsup|2>*v|\<rangle\>>*<space|0.17em>\<mathd\>s+<big|int><rsub|\<Gamma\><rsub|K>><frac|\<alpha\>|h>*<around*|\<llbracket\>|\<nabla\>u|\<rrbracket\>>*<around*|\<llbracket\>|\<nabla\>v|\<rrbracket\>>*\<mathd\>s,>>>>
    </eqnarray*>

    <math|<around*|\<langle\>|u|\<rangle\>>\<assign\><frac|1|2>*<around|(|u<rsub|+>+u<rsub|->|)>>
    is the average of <math|u> across some edge (<math|u<rsub|\<pm\>>> being
    its value at each side of the edge), <math|<around*|\<llbracket\>|w|\<rrbracket\>>=w<rsub|+>\<cdot\>n<rsub|+>+w<rsub|->\<cdot\>n<rsub|->>
    is the jump in normal direction of <math|w>,
    <math|\<alpha\>\<geqslant\>0> is a penalty term and <math|h> is some
    measure of the size of <math|K>.
  </problem>

  The implementation is straightforward and follows closely the standard demo
  in the package, so that we can safely omit it here. Suffice to note that,
  as before, the enforcement of the essential (Dirichlet) boundary conditions
  is delicate, since one must only fix degrees of freedom related to Lagrange
  evaluations and not the Hermite ones. This is done as detailed in Appendix
  <reference|sec:bcs-implementation>, but see the comments in Figure
  <reference|fig:cost-naive-dirichlet-hermite> regarding the efficiency of
  the process.

  <big-figure|<image|img/biharmonic-solutions.eps|0.9par|||>|A visual
  inspection of the solutions isn't very revealing...>

  <big-figure|<image|img/biharmonic-diffs.eps|1par|||>|As expected, the
  relative difference between the Lagrange and Hermite solutions decreases as
  the grid resolution increases.>

  <big-figure|<image|img/biharmonic-times.eps|1par|||>|<label|fig:cost-naive-dirichlet-hermite>Enforcing
  essential boundary conditions after assembly requires manipulation of the
  system matrix, invalidating its sparsity pattern. The cost of a naive <em|a
  posteriori> modification in <name|Python> is exponential in the number of
  degrees of freedom.>

  <section|Discrete Kirchhoff Triangles><label|sec:dkts>

  <todo|Leave this out? Brittle code, unfinished demos, etc.> Maybe just
  mention that they are used e.g. by <cite|bartels_numerical_2016> and that
  there is some preliminary implementation available at the code
  repositories<text-dots>

  <todo|Description, application to plates, benefits.>

  <section|Discrete gradients>

  For our application of DKTs to the linearised von Kármán model in Section
  <reference|sec:discrete-linear-kirchhoff> we must make first a small detour
  into an alternative way of computing gradients of discrete functions. It
  will begin with an elementary example in the case of <math|P<rsub|1>>
  function spaces, to then proceed to the real goal.

  <subsection|Gradient of a piecewise linear
  function><label|sec:discrete-gradient-P1>

  Let <math|u<rsub|h>> be a piecewise linear function over a mesh
  <math|\<cal-T\><rsub|h>>, that is <math|u<rsub|h>\<in\>V<rsub|h>=<math-up|span><around|{|\<phi\><rsup|i><rsub|h>|}>>,
  where <math|V<rsub|h>> is a CG1 finite element space and
  <math|\<phi\><rsup|i>> are locally in <math|P<rsub|1><around|(|T|)>> for
  some simplex <math|T\<in\>\<cal-T\><rsub|h>>. Then its derivative
  <math|u<rsub|h><rprime|'>> is piecewise constant, i.e.
  <math|u<rprime|'><rsub|h>\<in\>V<rsub|h><rprime|'>=<math-up|span><around|{|\<psi\><rsub|h><rsup|i>|}>>,
  a DG0 space over <math|\<cal-T\><rsub|h>>, where
  <math|\<psi\><rsup|i><rsub|h>> are constant over simplices. Denote by
  <math|U=<around|(|U<rsub|i>|)>> and <math|U<rprime|'>=<around|(|U<rprime|'><rsub|i>|)>>
  their vectors of coefficients wrt. the bases
  <math|<around*|{|\<phi\><rsub|i>|}>> and
  <math|<around*|{|\<psi\><rsup|i>|}>> of nodal functions over
  <math|V<rsub|h>> and <math|V<rsub|h><rprime|'>> respectively. We want to
  compute a matrix <math|M> for the gradient operator

  <\equation*>
    \<nabla\><rsub|h>:V<rsub|h>\<rightarrow\>V<rsub|h><rprime|'>
  </equation*>

  such that <math|<around|(|M*U|)><rsub|j>=U<rprime|'><rsub|j>>. Since
  <math|u<rprime|'><rsub|h>> is not in the same space as <math|u<rsub|h>>,
  one way of computing the coefficients <math|U<rprime|'>> is orthogonal
  projection as mentioned before.<\footnote>
    In <name|FEniCS> this is trivial with <python|project(grad(u), V)>.
  </footnote> But here we manually compute the transformation without solving
  a linear system. Note that if we were only interested in evaluation of
  <math|u<rsub|h><rprime|'>>, because <math|u<rsub|h>=<big|sum><rsub|i>U<rsub|i>*\<phi\><rsup|i><rsub|h>>,
  by linearity we have <math|u<rsub|h><rprime|'>=<big|sum><rsub|i>U<rsub|i><around|(|\<phi\><rsub|h><rsup|i>|)><rprime|'>>.<\footnote>
    In <name|FEniCS> we could then use <python|df.evaluate_basis_derivatives()>
    to evaluate the <math|\<phi\><rsub|i><rprime|'>> and we would have
    finished.
  </footnote> But again, we are interested in obtaining the new coefficients
  <math|U<rsub|i><rprime|'>> such that

  <\equation*>
    u<rprime|'>=<big|sum><rsub|i>U<rprime|'><rsub|i>*\<psi\><rsub|i>.
  </equation*>

  We assemble <math|M> cell by cell as follows, assuming that both <math|V>
  and <math|V<rprime|'>> are defined over the same mesh
  <math|\<cal-T\><rsub|h>> with <math|N> cells:

  <\itemize-dot>
    <item>Fix <math|T\<in\>\<cal-T\><rsub|h>>.

    <item>Compute a mapping <math|L<rsub|T>> of the dofs in
    <math|V<rsub|\|T>> to the dofs in <math|V<rprime|'><rsub|\|T>> describing
    differentiation, see below.

    <item>Then apply this mapping to the components of <math|U<rsub|\|T>> to
    obtain the coefficients <math|U<rprime|'><rsub|\|T>>.
  </itemize-dot>

  To explain the idea behind <math|L<rsub|T>>, consider first a 1D mesh for
  simplicity and assume that we have an index
  <math|i\<in\><around|[|N|]>,N=4> over the cells of the mesh such that:

  <\itemize-dot>
    <item><math|U<rsub|i>,U<rsub|i+1>> are the coefficients for the dofs in
    <math|V> over cell <math|T<rsub|i>>.

    <item><math|U<rsub|i><rprime|'>> is the coefficient for the only dof in
    <math|V<rprime|'>> (the constant 1) over cell <math|T<rsub|i>>.
  </itemize-dot>

  Then <math|L<rsub|T<rsub|i>>=<around*|(|<around*|(|\<phi\><rsub|h><rsup|i>|)><rprime|'>,<around*|(|\<phi\><rsub|h><rsup|i+1>|)><rprime|'>|)>\<cdot\><around*|(|U<rsub|i>,U<rsub|i+1>|)>>,
  i.e., we only need to compute <math|<around|(|\<phi\><rsup|i><rsub|h>|)><rprime|'>>
  (this is not a typo, we are actually computing the derivative) for each
  <math|i> to obtain the new vector of coefficients <math|U<rprime|'>>:

  <\equation*>
    M*U=<around*|(|<tabular*|<tformat|<cwith|1|-1|1|1|cell-halign|c>|<cwith|1|-1|1|1|cell-lborder|0ln>|<cwith|1|-1|2|2|cell-halign|c>|<cwith|1|-1|3|3|cell-halign|c>|<cwith|1|-1|4|4|cell-halign|c>|<cwith|1|-1|5|5|cell-halign|c>|<cwith|1|-1|5|5|cell-rborder|0ln>|<table|<row|<cell|<around*|(|\<phi\><rsub|h><rsup|0>|)><rprime|'>>|<cell|<around*|(|\<phi\><rsub|h><rsup|1>|)><rprime|'>>|<cell|>|<cell|>|<cell|>>|<row|<cell|>|<cell|<around*|(|\<phi\><rsub|h><rsup|1>|)><rprime|'>>|<cell|<around*|(|\<phi\><rsub|h><rsup|2>|)><rprime|'>>|<cell|>|<cell|>>|<row|<cell|>|<cell|>|<cell|<around*|(|\<phi\><rsub|h><rsup|2>|)><rprime|'>>|<cell|<around*|(|\<phi\><rsub|h><rsup|3>|)><rprime|'>>|<cell|>>|<row|<cell|>|<cell|>|<cell|>|<cell|<around*|(|\<phi\><rsub|h><rsup|3>|)><rprime|'>>|<cell|<around*|(|\<phi\><rsub|h><rsup|4>|)><rprime|'>>>>>>|)><around*|(|<tabular*|<tformat|<cwith|1|-1|1|1|cell-halign|c>|<cwith|1|-1|1|1|cell-lborder|0ln>|<cwith|1|-1|1|1|cell-rborder|0ln>|<table|<row|<cell|U<rsub|0>>>|<row|<cell|U<rsub|1>>>|<row|<cell|U<rsub|2>>>|<row|<cell|U<rsub|3>>>|<row|<cell|U<rsub|4>>>>>>|)>=<around*|(|<tabular*|<tformat|<cwith|1|-1|1|1|cell-halign|c>|<cwith|1|-1|1|1|cell-lborder|0ln>|<cwith|1|-1|1|1|cell-rborder|0ln>|<table|<row|<cell|U<rsub|0><rprime|'>>>|<row|<cell|U<rsub|1><rprime|'>>>|<row|<cell|U<rsub|2><rprime|'>>>|<row|<cell|U<rsub|3><rprime|'>>>>>>|)>.
  </equation*>

  Note that in this particular instance and with the assumptions made, we
  obtain a band matrix and computing <math|U<rprime|'>> is actually a matter
  of computing the dot product of a \Psubset\Q of the vector of constants
  <math|<around|(|\<phi\><rsub|h><rsup|0*\<prime\>>,...,\<phi\><rsub|h><rsup|3*\<prime\>>|)>>
  with <math|U>.

  However in other situations, e.g. in higher dimensions, the ordering of the
  nodes will not be as convenient. We proceed then more generally as follows,
  now for the global matrix. Let <math|i> run over all cell indices and let
  <math|\<iota\><rsub|i>> be its local-to-global mapping for <math|V> and
  <math|\<iota\><rprime|'><rsub|i>> for <math|V<rprime|'>>. Initialise the
  global matrix <math|M> of the discrete gradient to zero. At each step of
  the construction of <math|M> we edit row
  <math|r=\<iota\><rsub|i><rprime|'><around|(|0|)>>, i.e. the row whose
  product by <math|U> will return the coefficient for the dof in
  <math|V<rprime|'>> corresponding to cell <math|i>.

  Now, for every vertex <math|z<rsub|j>,j\<in\><around|[|d|]>> in cell
  <math|i> compute the value of the derivative of the global dof
  <math|\<phi\><rsub|h><rsup|\<iota\><rsub|r><around|(|j|)>>> and set
  <todo|check this, I'm not sure after so many changes in notation>

  <\equation*>
    M<rsub|r*j>=\<phi\><rsub|h><rsup|\<iota\><rsub|r><around|(|j|)>*\<prime\>><around|(|z<rsub|j>|)>,j\<in\><around|[|d|]>.
  </equation*>

  Section <reference|sec:implementation-discrete-gradient-P1> contains a
  simple implementation of these ideas.

  <subsection|Discrete gradient for DKT><label|sec:discrete-gradient-dkt>

  In the case of Discrete Kirchhoff Triangles, it is possible to define an
  operator<\footnote>
    See <cite-detail|bartels_numerical_2015|Ÿ8.2.1>, which we closely follow
    here, for details on this construction.
  </footnote>

  <\equation*>
    \<nabla\><rsub|\<varepsilon\>>:W<rsub|\<varepsilon\>>\<rightarrow\>\<Theta\><rsub|\<varepsilon\>>
  </equation*>

  for the <math|H<rsup|1>>-conforming spaces

  <\equation*>
    W<rsub|\<varepsilon\>>\<assign\><around*|{|w<rsub|\<varepsilon\>>\<in\>C<around*|(|<wide|\<omega\>|\<wide-bar\>>|)>:w<rsub|\<varepsilon\>\|T>\<in\>P<rsub|3><rsup|red><around*|(|T|)>,\<forall\>T\<in\>\<cal-T\><rsub|\<varepsilon\>><text|
    s.t. >\<nabla\>w<rsub|\<varepsilon\>><text| continuous at all
    >z\<in\>\<cal-N\><rsub|\<varepsilon\>>|}>
  </equation*>

  and

  <\equation*>
    \<Theta\><rsub|\<varepsilon\>>\<assign\><around*|{|\<theta\><rsub|\<varepsilon\>>\<in\>C<around*|(|<wide|\<omega\>|\<wide-bar\>>|)>:\<theta\><rsub|\<varepsilon\>\|T>\<in\>P<rsub|2><around*|(|T|)><text|
    for all >T\<in\>\<cal-T\><rsub|\<varepsilon\>>|}>.
  </equation*>

  Define <math|\<cal-S\><rsub|\<varepsilon\>>> to be the set of all sides of
  triangles in <math|\<cal-T\><rsub|\<varepsilon\>>>. For each
  <math|S\<in\>\<cal-S\><rsub|\<varepsilon\>>> define
  <math|n<rsub|S>,t<rsub|S>\<in\>\<bbb-R\><rsup|2>> to be orthonormal and
  such that <math|n<rsub|S>> is normal to <math|S>. Define also the endpoints
  of <math|S> as <math|z<rsub|S><rsup|1>,z<rsub|S><rsup|2>\<in\>\<cal-N\><rsub|\<varepsilon\>>>
  and the midpoint <math|z=<frac|1|2>*<around*|(|z<rsub|S><rsup|1>+z<rsub|S><rsup|2>|)>>.

  <\definition>
    <dueto|<cite-detail|bartels_numerical_2015|Definition 8.6>>The
    <dfn|discrete gradient operator> <math|\<nabla\><rsub|\<varepsilon\>>:W<rsub|\<varepsilon\>>\<rightarrow\>\<Theta\><rsub|\<varepsilon\>>>
    is defined as mapping each <math|w<rsub|\<varepsilon\>>\<in\>W<rsub|\<varepsilon\>>>
    to the uniquely defined function <math|\<theta\><rsub|\<varepsilon\>>=\<nabla\><rsub|\<varepsilon\>>w<rsub|\<varepsilon\>>\<in\>\<Theta\><rsub|\<varepsilon\>>>
    satisfying

    <\equation*>
      <tabular|<tformat|<cwith|1|-1|1|1|cell-halign|c>|<table|<row|<cell|\<theta\><rsub|\<varepsilon\>><around*|(|z|)>=\<nabla\>w<rsub|\<varepsilon\>><around*|(|z|)>>|<cell|<text|for
      all >z\<in\>\<cal-N\><rsub|\<varepsilon\>>,>>|<row|<cell|\<theta\><rsub|\<varepsilon\>><around*|(|z<rsub|S>|)>\<cdot\>n<rsub|S>=<tfrac|1|2>*<around*|(|\<nabla\>w<rsub|\<varepsilon\>><around*|(|z<rsub|S><rsup|1>|)>+\<nabla\>w<rsub|\<varepsilon\>><around*|(|z<rsub|S><rsup|2>|)>|)>\<cdot\>n<rsub|S>>|<cell|<text|for
      all >S\<in\>\<cal-S\><rsub|\<varepsilon\>>,>>|<row|<cell|\<theta\><rsub|\<varepsilon\>><around*|(|z<rsub|S>|)>\<cdot\>t<rsub|S>=\<nabla\>w<rsub|\<varepsilon\>><around*|(|z<rsub|S>|)>\<cdot\>t<rsub|S>>|<cell|<text|for
      all >S\<in\>\<cal-S\><rsub|\<varepsilon\>>.>>>>>
    </equation*>
  </definition>

  It can be seen that the discrete gradient
  <math|\<nabla\><rsub|\<varepsilon\>>> interpolates onto the space of
  gradients of functions in <math|H<rsup|3><around*|(|\<omega\>|)>>, thanks
  to estimates like

  <\equation*>
    C<rsup|-1>*<around*|\<\|\|\>|\<nabla\><rsup|l+1>w<rsub|\<varepsilon\>>|\<\|\|\>><rsub|0,2,T>\<leqslant\><around*|\<\|\|\>|\<nabla\><rsup|l>\<nabla\><rsub|\<varepsilon\>>w<rsub|\<varepsilon\>>|\<\|\|\>><rsub|0,2,T>\<leqslant\>C*<around*|\<\|\|\>|\<nabla\><rsup|l+1>w<rsub|\<varepsilon\>>|\<\|\|\>><rsub|0,2,T>,
  </equation*>

  for <math|C\<gtr\>0,l\<in\><around*|{|0,1|}>> and
  <math|T\<in\>\<cal-T\><rsub|\<varepsilon\>>>, and

  <\equation*>
    <around*|\<\|\|\>|\<nabla\><rsub|\<varepsilon\>>w<rsub|\<varepsilon\>>-\<nabla\>w<rsub|\<varepsilon\>>|\<\|\|\>><rsub|0,2,T>\<lesssim\>h<rsub|T>*<around*|\<\|\|\>|D<rsup|2>w<rsub|\<varepsilon\>>|\<\|\|\>><rsub|0,2,T>.
  </equation*>

  Furthermore we have the standard estimate:

  <\equation*>
    <around*|\<\|\|\>|\<nabla\><rsub|\<varepsilon\>>w-\<nabla\>w|\<\|\|\>><rsub|0,2,T>+h<rsub|T>*<around*|\<\|\|\>|\<nabla\>\<nabla\><rsub|\<varepsilon\>>w-D<rsup|2>w|\<\|\|\>><rsub|0,2,T>\<lesssim\><around*|\<\|\|\>|D<rsup|3>w|\<\|\|\>><rsub|0,2,T>,
  </equation*>

  for all <math|w\<in\>H<rsup|3>>, and finally it can be shown that
  <math|w\<mapsto\><around*|\<\|\|\>|\<nabla\>\<nabla\><rsub|\<varepsilon\>>w<rsub|\<varepsilon\>>|\<\|\|\>><rsub|0,2>>
  defines a norm on <math|W<rsub|\<varepsilon\>>> under suitable Dirichlet
  conditions as those for Poincaré inequalities. See
  <cite-detail|bartels_numerical_2015|Lemma 8.1> for the details.

  Next we are concerned with how <math|\<nabla\><rsub|\<varepsilon\>>> is
  defined for functions cell-wise. One can see that
  <math|\<nabla\><rsub|\<varepsilon\>>w<rsub|\<varepsilon\>>> can be
  constructed on each cell by multyplication of the coefficients of
  <math|w<rsub|\<varepsilon\>>> by the matrix<\footnote>
    Because we are not using a hierarchical basis, the computations in
    <cite-detail|bartels_numerical_2015|Chapter 8> don't apply verbatim and
    our <math|<wide|T|~><rsub|S<rsub|l>>> differs by a constant
    <math|+<tfrac|1|2>I<rsub|2>>.
  </footnote>

  <\equation>
    M<rsub|T>=<around*|(|<tabular*|<tformat|<cwith|1|-1|1|1|cell-halign|c>|<cwith|1|-1|1|1|cell-lborder|0ln>|<cwith|1|-1|2|2|cell-halign|c>|<cwith|1|-1|3|3|cell-halign|c>|<cwith|1|-1|4|4|cell-halign|c>|<cwith|1|-1|5|5|cell-halign|c>|<cwith|1|-1|6|6|cell-halign|c>|<cwith|1|-1|6|6|cell-rborder|0ln>|<table|<row|<cell|0>|<cell|I<rsub|2>>|<cell|0>|<cell|0>|<cell|0>|<cell|0>>|<row|<cell|0>|<cell|0>|<cell|0>|<cell|I<rsub|2>>|<cell|0>|<cell|0>>|<row|<cell|0>|<cell|0>|<cell|0>|<cell|0>|<cell|0>|<cell|I<rsub|2>>>|<row|<cell|0>|<cell|0>|<cell|<wide|t|~><rsub|S<rsub|1>>>|<cell|<wide|T|~><rsub|S<rsub|1>>>|<cell|-<wide|t|~><rsub|S<rsub|1>>>|<cell|<wide|T|~><rsub|S<rsub|1>>>>|<row|<cell|<wide|t|~><rsub|S<rsub|2>>>|<cell|<wide|T|~><rsub|S<rsub|2>>>|<cell|0>|<cell|0>|<cell|-<wide|t|~><rsub|S<rsub|2>>>|<cell|<wide|T|~><rsub|S<rsub|2>>>>|<row|<cell|<wide|t|~><rsub|S<rsub|3>>>|<cell|<wide|T|~><rsub|S<rsub|3>>>|<cell|-<wide|t|~><rsub|S<rsub|3>>>|<cell|<wide|T|~><rsub|S<rsub|3>>>|<cell|0>|<cell|0>>>>>|)>\<in\><with|math-font|Bbb|R><rsup|12\<times\>9>,
  </equation>

  with

  <\equation*>
    <wide|T|~><rsub|S<rsub|l>>=<tfrac|-3|4>t<rsub|S<rsub|l>>*t<rsub|S<rsub|l>><rsup|\<top\>>+<tfrac|1|2>I<rsub|2>,<space|1em><wide|t|~><rsub|S<rsub|l>>=<tfrac|-3|2<around|\||S<rsub|l>|\|>>t<rsub|S<rsub|l>>.
  </equation*>

  This enables incorporation of <math|\<nabla\><rsub|\<varepsilon\>>> into
  forms in <name|FEniCS> during the assembly process, which then has to be
  done manually. Being a costly operation, this has to be written in <c++>
  code, thus losing some of the advantages of the <name|Python> interface.

  The reason for this is that this operator requires geometrical information
  to act on functions, so it seems unlikely that in can be easily integrated
  into <name|ufl> for its use in <name|FEniCS>. Therefore it is limited to
  manual assembly of the system matrix. This is possible for simpler problems
  like the linear (and nonlinear) Kirchhoff models, but can quickly become
  very cumbersome. One also needs to pay attention to parallelization issues
  if integration into <name|FEniCS> is ever to be expected.

  <section|Pure bending of a linear plate><label|sec:discrete-linear-kirchhoff>

  <todo|intro stuff>, derivation, Classical Ansatz etc.?

  <subsection|Energy minimisation>

  As <todo|explained above> the problem can be recast as that of finding
  minimal energy configurations of the vertical displacements <math|v> for
  the energy

  <\equation*>
    \<cal-I\><rsub|Ki><around|(|v|)>=<frac|1|2>*<big|int><rsub|\<omega\>><around|\||D<rsup|2>*v|\|><rsup|2><math-up|d>x-<big|int><rsub|\<omega\>>f<rsub|3>*v<math-up|d>x
  </equation*>

  for some domain <math|\<omega\>\<subset\><with|math-font|Bbb|R><rsup|2>>
  under homogeneous Dirichlet boundary conditions. This means finding
  critical points by solving the weak Euler-Lagrange equations, i.e. the
  linear problem

  <\equation>
    <label|eq:linear-kirchhoff-weak-el><around|(|D<rsup|2>*v,D<rsup|2>*w|)>=<around|(|f<rsub|3>,w|)>,
  </equation>

  for all <math|w\<in\>W>. Note that this is the weak form of the biharmonic
  equation:

  <\equation*>
    \<nabla\><rsup|4>*v<around|(|x,y|)>=f<around|(|x,y|)>,
  </equation*>

  under Dirichlet boundary conditions. We already solved this with a penalty
  method, but now we test instead the discrete gradient operator, for its
  later application to the non-linear Kirchhoff functional.<\footnote>
    Alas, lack of time meant that results were not available in time for this
    thesis. The latest progress can be checked <todo|at our code repository>.
  </footnote>

  Following <cite-detail|bartels_numerical_2015|Chapter 8.2>, we implement a
  non-conforming discretisation of equation
  <eqref|eq:linear-kirchhoff-weak-el>

  <\equation*>
    <around|(|\<nabla\>*\<nabla\><rsub|h>*v<rsub|h>,\<nabla\>*\<nabla\><rsub|h>*v<rsub|h>|)>=<around|(|f<rsub|3>,v<rsub|h>|)>,
  </equation*>

  for all <math|v<rsub|h>\<in\>W<rsub|h,D>\<assign\><around|{|w<rsub|h>\<in\>C<around|(|<wide|\<omega\>|\<bar\>>|)>:w<rsub|h>\|T\<in\>P<rsub|3><rsup|red><around|(|T|)><text|
  for all >T\<in\>\<cal-T\><rsub|h><text| with continuous gradients at all
  nodes and >w<rsub|h\|D>=0|}>>, where the crux of the matter is the
  <dfn|discrete gradient operator> <math|\<nabla\><rsub|h>:W<rsub|h>\<rightarrow\>\<Theta\><rsub|h>>,
  with <math|\<Theta\><rsub|h>> which interpolates the gradient of
  <math|v<rsub|h>> into a (two-dimensional) vector-valued <math|P<rsub|2>>
  space. See Section <reference|sec:discrete-gradient-dkt> for more details.

  \;

  <todo|Finish description of model, add pictures, etc.>

  <section|Common issues with finite element methods for
  plates><label|sec:fem-common-issues>

  <todo|This section came from Ch.4 of the thesis and won't fit in here
  without some massaging>

  Discretizations for lower dimensional theories can face complications due
  to the infamous <em|locking phenomena>. In a nutshell, these mean that as
  some parameter goes to zero or infinity, discrete solutions \Plock\Q to
  stiff states of lower, or even vanishing, bending or shearing than the
  analytic ones.

  A first rigorous definition of locking was proposed by
  <cite|babuska_locking_1992>, which can be (a bit sloppily) rephrased as
  follows. Consider a continuous problem <math|inf<rsub|w\<in\>W>
  J<rsup|t><around*|(|w|)>> where <math|t\<rightarrow\>0> is a parameter like
  thickness in a plate or some other physical quantity. For suitable
  conforming discrete spaces <math|W<rsub|\<varepsilon\>>>, with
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
  midplane is possible without it simultaneously stretching) are not. Because
  our parameter <math|\<theta\>> moves us into a constrained pure bending
  regime as it increases, locking may be an issue.

  Historically, locking in lower dimensional models was first encountered as
  <math|C<rsup|0>> discretisations became popular in the 70s for
  Kirchhoff-Love plates <cite|prathap_finite_2001>. Following
  <cite|prathap_finite_2001>, we will discuss instead Timoshenko beams as
  they are easier to explain from a modelling point of view in this
  context.<\footnote>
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
  </footnote> Let us study the energy for a <dfn|Timoshenko beam>:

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

  <big-figure|<with|gr-mode|<tuple|group-edit|move>|gr-frame|<tuple|scale|1.00011cm|<tuple|0.512164gw|133352tmpt>>|gr-geometry|<tuple|geometry|0.550276par|0.31316par|center>|gr-grid|<tuple|empty>|gr-grid-old|<tuple|cartesian|<point|0|0>|1>|gr-edit-grid-aspect|<tuple|<tuple|axes|none>|<tuple|1|none>|<tuple|10|none>>|gr-edit-grid|<tuple|empty>|gr-edit-grid-old|<tuple|cartesian|<point|0|0>|1>|gr-line-width|0.5ln|gr-snap|<tuple>|gr-snap-distance|5px|<graphics||<with|magnify|1.70020163478609|line-width|0.5ln|<arc|<point|-0.230916931567843|1.60596120034801>|<point|-0.148544523091675|1.66862678369866>|<point|-0.0716667791258666|1.65538684153523>>>|<with|magnify|1.70020163478609|line-width|1.5ln|<line|<point|0.00972948200027172|-0.443145877184576>|<point|-0.160290681478337|0.406954940208467>>>|<with|magnify|1.70020163478609|line-width|0.5ln|<line|<point|-0.0148530081934062|-0.417772174625187>|<point|-0.253389126082989|1.78386755565662>>>|<with|magnify|1.70020163478609|line-width|1.5ln|<line|<point|-0.0644042840617977|-1.9653633395692>|<point|-0.0644042840617977|-0.945242358697551>>>|<with|magnify|1.70020163478609|line-width|0.5ln|<line|<point|-0.460940414233255|1.86426099999522>|<point|0.0218782806715506|-0.500243159750351>>>|<with|magnify|1.70020163478609|line-width|0.5ln|<arc|<point|-0.417624574091877|1.62792780546945>|<point|-0.258373813521362|1.78168865892043>|<point|-0.0606840123967198|1.787180042285>>>|<with|magnify|1.70020163478609|<arc|<point|-4.82496886146284|0.0748786221741004>|<point|1.63579735072429|0.584939112609927>|<point|5.03620062029646|1.43503993000297>>>|<with|magnify|1.70020163478609|<line|<point|-5.16500918842006|-1.11526252217616>|<point|5.03620062029646|-1.11526252217616>>>|<with|magnify|1.70020163478609|<arc|<point|-4.82496886146284|-0.605202031740334>|<point|1.63579735072429|-0.0951415413045082>|<point|5.03620062029646|0.754959276088535>>>|<with|magnify|1.70020163478609|dash-style|10|<arc|<point|-4.82496886146284|-0.265161704783117>|<point|1.63579735072429|0.244898785652709>|<point|5.03620062029646|1.09499960304575>>>|<with|magnify|1.70020163478609|line-width|0.5ln|<line|<point|-0.0644042840617977|-2.13538350304781>|<point|-0.0644042840617977|1.9451004204388>>>|<with|magnify|1.70020163478609|dash-style|10|<line|<point|-5.16500918842006|-1.45530284913338>|<point|5.03620062029646|-1.45530284913338>>>|<with|magnify|1.70020163478609|<line|<point|-5.16500918842006|-1.79534317609059>|<point|5.03620062029646|-1.79534317609059>>>|<math-at|w<rsub|,x>|<point|-0.9228453618972|2.20511019304381>>|<math-at|\<theta\>|<point|0.109082928586192|1.13926790256041>>|<with|line-width|0.5ln|<line|<point|-0.538448|2.07136>|<point|-0.228386947427598|1.8485081475235>>>|<with|line-width|0.5ln|<line|<point|0.0671396|1.36888>|<point|-0.131493009912614|1.57720512248154>>>>>|Deflection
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

  <\enumerate>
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
  </enumerate>

  This simple example shows that finite element discretisations must pay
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
  so-called \Phard\Q support constraints are not enforced in the same manner
  as in the continuous model because of the approximated domain.

  <\with-toc|hide-from-toc>
    <paragraph*|Consequences for our discretisation>We have not conducted any
    analysis of locking in our setting. However, we did not observe issues
    and conjecture that it does not clearly manifest itself partly because we
    do not solve for displacements and their derivatives simultaneously.
    Moreover our simulations will not suffer from Babu²ka's paradox because
    we do not prescribe boundary conditions. <todo|see the fenics shells
    project>
  </with-toc>

  <section|Implementation details of Hermite
  elements><label|sec:implementation-details>

  We collect here a few code snippets highlighting key aspects of the
  development of Hermite elements in <name|Fenics>. However, the brunt of the
  work is by far in the implementation of the Hermite transformation for
  <name|FFC> (even if only for the quadrature representation of the forms),
  which we cannot reproduce here because of space constraints. Nevertheless,
  the whole process consisted roughly of:

  <\enumerate>
    <item>Implementing <name|FIAT> Hermite elements, see Section
    <reference|sec:fiat-implementation>.

    <item>Implementing in <name|FFC> the Hermite transformation described
    above for the element basis functions which are associated to the
    evaluation of partial derivatives at the nodes of the simplex. This meant
    modifying:

    <\itemize-dot>
      <item><tt|ffc/representation.py>: for every dof
      <math|<wide|l|^><rsub|i><rsup|\<alpha\>>> include the coefficients of
      the other dofs <math|<wide|l|^><rsub|j><rsup|\<alpha\>>> for
      <math|j\<neq\>i> in the <tt|dof_data> structure passed to the next
      compiler stage.

      <item><tt|ffc/evaluatebasis.py>: using the Jacobian of the geometric
      transformation, compute the basis evaluations as per
      <eqref|eq:hermite-first-derivatives>. The intermediate variable
      <python|dof_data['hermite_node_offset']> is used in
      <python|_compute_values()> to compute the right linear combination of
      reference basis functions.
    </itemize-dot>

    <item>Implementing the same transformation for the quadratures. See
    <python|create_argument()> and <python|create_function()> in
    <tt|ffc/quadratures/quadraturetransformerbase.py>.

    <item>Amending the assembled stiffness matrix to account for the presence
    of Hermite dofs in boundary conditions. In particular undoing the changes
    done by <cpp|DirichletBC.apply()> to the corresponding rows.

    <item>Implementing the nodal interpolant. See Section
    <reference|sec:ad-nodal-interpolation>.
  </enumerate>

  <subsection|<name|FIAT> implementation of Hermite
  elements><label|sec:fiat-implementation>

  <name|FIAT> is a general library for the generation of finite elements, as
  formulated by Ciarlet. Objects implement the unisolvent set of linear forms
  defining the shape functions, which are then automatically computed in an
  optimised polynomial basis.

  <\python-code>
    class CubicHermiteDualSet(dual_set.DualSet):

    \ \ \ \ def __init__(self, ref_el):

    \ \ \ \ \ \ \ \ entity_ids = {}

    \ \ \ \ \ \ \ \ nodes = []

    \ \ \ \ \ \ \ \ cur = 0

    \ \ \ \ \ \ \ \ top = ref_el.get_topology()

    \ \ \ \ \ \ \ \ verts = ref_el.get_vertices()

    \ \ \ \ \ \ \ \ sd = ref_el.get_spatial_dimension()

    \ \ \ \ \ \ \ \ entity_ids[0] = {} #Vertex dofs: 1 point eval, sd derivs

    \ \ \ \ \ \ \ \ for v in sorted(top[0]):

    \ \ \ \ \ \ \ \ \ \ \ \ nodes.append(functional.PointEvaluation(ref_el,

    \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ verts[v]))

    \ \ \ \ \ \ \ \ \ \ \ \ pd = functional.PointDerivative

    \ \ \ \ \ \ \ \ \ \ \ \ for i in range(sd):

    \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ alpha = [0] * sd

    \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ alpha[i] = 1

    \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ nodes.append(pd(ref_el, verts[v], alpha))

    \ \ \ \ \ \ \ \ \ \ \ \ entity_ids[0][v] = list(range(cur, cur + 1 + sd))

    \ \ \ \ \ \ \ \ \ \ \ \ cur += sd + 1

    \ \ \ \ \ \ \ \ entity_ids[1] = {} # Edge dofs: none

    \ \ \ \ \ \ \ \ for e in sorted(top[1]):

    \ \ \ \ \ \ \ \ \ \ \ \ entity_ids[1][e] = []

    \ \ \ \ \ \ \ \ if sd \<gtr\>= 2: # Face dofs: point eval at barycenter

    \ \ \ \ \ \ \ \ \ \ \ \ entity_ids[2] = {}

    \ \ \ \ \ \ \ \ \ \ \ \ for f in sorted(top[2]):

    \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ pt = ref_el.make_points(2, f, 3)[0]

    \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ n = functional.PointEvaluation(ref_el,
    pt)

    \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ nodes.append(n)

    \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ entity_ids[2][f] = list(range(cur, cur +
    1))

    \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ cur += 1

    \ \ \ \ \ \ \ \ \ \ \ \ for dim in range(3, sd + 1):

    \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ entity_ids[dim] = {x: [] for x in

    \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ sorted(top[dim])}

    \ \ \ \ \ \ \ \ super(CubicHermiteDualSet, self).__init__(nodes,

    \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ ref_el,

    \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ entity_ids)
  </python-code>

  The finite element is then simply defined as the dual of the previous
  object. <name|FIAT> provides an adequate orthonormal polynomial basis.

  <\python-code>
    class CubicHermite(finite_element.CiarletElement):

    \ \ \ \ def __init__(self, ref_el, degree=3):

    \ \ \ \ \ \ \ \ # Degree is fixed to 3 for cubic Hermite elements.

    \ \ \ \ \ \ \ \ poly_set = polynomial_set.ONPolynomialSet(ref_el, 3)

    \ \ \ \ \ \ \ \ dual = CubicHermiteDualSet(ref_el)

    \ \ \ \ \ \ \ \ super(CubicHermite, self).__init__(poly_set, dual, 3)

    \;

    \ \ \ \ def mapping(self):

    \ \ \ \ \ \ \ \ mappings = []

    \ \ \ \ \ \ \ \ for f in self.dual_basis(): # This is a bit of a hack...

    \ \ \ \ \ \ \ \ \ \ \ \ if isinstance(f, functional.PointEvaluation):

    \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ mappings.append("affine")

    \ \ \ \ \ \ \ \ \ \ \ \ elif isinstance(f, functional.PointDerivative):

    \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ mappings.append("hermite")

    \ \ \ \ \ \ \ \ return mappings
  </python-code>

  In order to test this implementation in a test suite, one can \Smanually\T
  compute the shape functions. Let <math|<wide|K|^>> be the reference
  triangle with vertices at <math|<around*|(|0,0|)>,<around*|(|1,0|)>> and
  <math|<around*|(|0,1|)>>. We choose the monomial basis
  <math|G=<around|{|1,x,y,x<rsup|2>,x*y,y<rsup|2>,x<rsup|3>,x<rsup|2>*y,x*y<rsup|2>,y<rsup|3>|}>>
  to express the shape functions in. The 10 degrees of freedom
  <math|L=<around|{|l<rsub|i>|}><rsub|i=0><rsup|9>\<subset\>P<rsub|3><around|(|<wide|K|^>|)><rprime|'>>
  are point evaluation and partial differentiation at the vertices, plus
  evaluation at the barycenter, as described above. We build the Vandermonde
  matrix <math|V<rsub|i*j>=L<rsub|i><around|(|G<rsub|j>|)>> and invert it:
  the columns of <math|V<rsup|-1>> are the coefficients of the shape
  functions expressed in the basis <math|G>.

  This computation can be easily done manually or using Automatic
  Differentitation with <name|autograd> <cite|maclaurin_autograd_2014> and
  the following bit of code:

  <\python-code>
    import autograd as ad, autograd.numpy as np

    dx = lambda f: ad.grad(f, 0)

    dy = lambda f: ad.grad(f, 1)

    # Monomial basis for $P_3(R^2)$

    G = [lambda x,y: 1, lambda x,y: x, lambda x,y: y,

    \ \ \ \ \ lambda x,y: x**2,\ 

    \ \ \ \ \ lambda x,y: x*y, lambda x,y: y**2, lambda x,y: x**3,

    \ \ \ \ \ lambda x,y: x**2*y, lambda x,y: x*y**2, lambda x,y: y**3]

    # Hermite dofs on the reference triangle [(0,0),(1,0),(0,1)]:

    L = [lambda f: f(0., 0.), lambda f: dx(f)(0., 0.),

    \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ lambda f: dy(f)(0.,
    0.),

    \ \ \ \ \ lambda f: f(1., 0.), lambda f: dx(f)(1., 0.),

    \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ lambda f: dy(f)(1.,
    0.),

    \ \ \ \ \ lambda f: f(0., 1.), lambda f: dx(f)(0., 1.),

    \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ lambda f: dy(f)(0.,
    1.),

    \ \ \ \ \ lambda f: f(1./3., 1./3.)]

    V = np.zeros((10,10)) \ # Vandermonde matrix

    for i, j in np.ndindex(V.shape):

    \ \ \ \ V[i,j] = L[i](G[j])

    Vinv = np.linalg.inv(V)

    # Now read linear combinations of the basis functions in G\ 

    # from the columns of Vinv

    ...
  </python-code>

  <subsection|Essential boundary conditions for Hermite
  elements><label|sec:bcs-implementation>

  Once one knows where to look, it is straightforward to write a simple
  sequential implementation of Dirichlet BCs for Hermite elements (without
  enforcing symmetry). The case of Neumann conditions is a bit more involved
  because one needs to single out Hermite dofs at the boundary, but the idea
  is similar.

  <\python-code>
    def apply_dirichlet_hermite(A:Matrix, b:Vector, bc:DirichletBC):

    \ \ \ \ warning("This won't work in parallel!")

    \ \ \ \ rows = list_hermite_boundary_dofs(bc) \ # helper, see repo.

    \ \ \ \ cols = np.arange(A.size(1), dtype=np.intc)

    \ \ \ \ saved_block = np.empty((rows.size, cols.size),

    \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ dtype=np.float)

    \ \ \ \ A.get(saved_block, rows, cols)

    \ \ \ \ saved_vec = b[rows].copy() \ \ 

    \ \ \ \ bc.apply(A, b)

    \ \ \ \ b[rows] = saved_vec

    \ \ \ \ M = as_backend_type(A)

    \ \ \ \ if isinstance(M, dolfin.cpp.la.PETScMatrix):

    \ \ \ \ \ \ \ \ M.mat().setOption(PETSc.MAT_NEW_NONZERO_ALLOCATION_ERR,

    \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ PETSc.PETSc_FALSE)

    \ \ \ \ M.set(saved_block, rows, cols) \ # Slow!!!

    \ \ \ \ M.apply('insert')
  </python-code>

  <subsection|Automatic differentiation for nodal
  interpolation><label|sec:ad-nodal-interpolation>

  In order to use nodal interpolation on Hermite spaces, one needs to be able
  to evaluate partial derivatives of expressions. For consistency with the
  rest of <name|FEniCS> we extend the interface of <python|dolfin.Expression>
  to take partial derivatives. Of course we can only do this for expressions
  where we can actually compute these and this is most easily done with
  <name|autograd> applied to a <python|Callable>:

  <\python-code>
    import autograd as ad

    from typing import Callable

    from FIAT import functional

    from ffc import fiatinterface

    ##### Docstrings, comments and checks omitted #####

    \;

    def make_derivatives(fun:Callable) -\<gtr\> Callable:

    \ \ \ \ def diff_fun(x, derivatives=()):

    \ \ \ \ \ \ \ \ ret = fun

    \ \ \ \ \ \ \ \ for i, n in enumerate(derivatives):

    \ \ \ \ \ \ \ \ \ \ \ \ for j in range(n):

    \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ ret = ad.grad(ret, i)

    \ \ \ \ \ \ \ \ return ret(*x)

    \ \ \ \ # Some boilerplate omitted...

    \ \ \ \ return diff_fun

    \;

    class ExpressionAD(Expression):

    \ \ \ \ def __init__(self, **kwargs):

    \ \ \ \ \ \ \ \ self.fun = make_derivatives(kwargs['fun'])

    \ \ \ \ def eval(self, value, x):

    \ \ \ \ \ \ \ \ value[0] = self.fun(x)

    \ \ \ \ def partial(self, value, x, derivatives):

    \ \ \ \ \ \ \ \ value[0] = self.fun(x, derivatives)

    \ \ \ \ def __call__(self, x, derivatives=()):

    \ \ \ \ \ \ \ \ return self.fun(x, derivatives)

    \;

    def interpolate_hermite(f:ExpressionAD, V:FunctionSpace)\ 

    \ \ -\<gtr\> Function:

    \ \ \ \ tdim = V.element().topological_dimension()

    \ \ \ \ e = fiatinterface.create_element(V.ufl_element())

    \ \ \ \ hmask = np.array(list(map(lambda f: isinstance(f,

    \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ functional.PointDerivative),

    \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ e.dual_basis())))

    \ \ \ \ lmask = np.array(list(map(lambda f: isinstance(f,

    \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ functional.PointEvaluation),

    \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ e.dual_basis())))

    \ \ \ \ uv = np.zeros(V.dim())

    \ \ \ \ dm = V.dofmap()

    \ \ \ \ dof_coordinates = V.tabulate_dof_coordinates().reshape((-1,

    \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ tdim))

    \ \ \ \ derivatives = partial_derivatives(tdim)

    \ \ \ \ for i in range(V.mesh().num_cells()):

    \ \ \ \ \ \ \ \ dofs = dm.cell_dofs(i)

    \ \ \ \ \ \ \ \ hermite_dofs = dofs[hmask]

    \ \ \ \ \ \ \ \ lagrange_dofs = dofs[lmask]

    \ \ \ \ \ \ \ \ for dd, hdof in zip(derivatives, hermite_dofs):

    \ \ \ \ \ \ \ \ \ \ \ \ uv[hdof] = f(dof_coordinates[hdof],
    derivatives=dd)

    \ \ \ \ \ \ \ \ for ldof in lagrange_dofs:

    \ \ \ \ \ \ \ \ \ \ \ \ uv[ldof] = f(dof_coordinates[ldof],
    derivatives=())

    \ \ \ \ u = Function(V)

    \ \ \ \ u.vector().set_local(uv)

    \ \ \ \ return u
  </python-code>

  Usage is simple and homogeneous with <name|dolfin>'s style:

  <\python-code>
    V = FunctionSpace(UnitSquareMesh(20, 20), 'Hermite', 3)

    f = ExpressionAD(fun=lambda x,y: x*(y+2)+x**2, degree=3)

    u = interpolate_hermite(f, V) \ # Nodal interpolation

    v = project(f, V)

    w = Function(V, u.vector() - v.vector()) \ # difference
  </python-code>

  <section|Implementation of DKTs in <name|FEniCS>>

  DKTs are Hermite elements with the facet dof at the barycenter removed. The
  implementation basically piggybacks on our implementation of Hermite
  elements and for this reason need not be detailed here. As before, we
  worked only with unoptimised quadrature representations of the forms,
  leaving aside the more advanced tensor representation and recent
  developments in <name|uflacs>. This resulted in working, albeit brittle and
  non-distributable code, which we nevertheless make available at our code
  repository.

  The implementation of the discrete gradient operator of Section
  <reference|sec:discrete-gradient-dkt> is perhaps more interesting. Because
  it requires geometric information to compute the approximate gradient, it
  seems at first glance that it could not be included as an additional
  operator to <name|UFL>. It would be interesting to see if and how this
  problem could be solved.

  <subsection|Discrete gradient operators><label|sec:implementation-discrete-gradient-P1>

  Here is a straightforward implementation of the procedure described in
  Section <reference|sec:discrete-gradient-P1> using <name|AIJ> sparse
  matrices in <name|PETSc>, with <python|V> the source <python|FunctionSpace>
  of type CG1 and <python|Vp> the target (<python|vector>)<python|FunctionSpace>
  of type DG0:<\footnote>
    As elsewhere, comments and safety checks have been removed for brevity.
    Refer to the <todo|code repositories> for details.
  </footnote>

  <\python-code>
    def discrete_gradient_operator_dense(V, Vp):

    \ \ \ \ gdim = V.mesh().geometry().dim()

    \ \ \ \ dm, dmp = V.dofmap(), Vp.dofmap()

    \ \ \ \ e = V.element()

    \ \ \ \ coords = V.tabulate_dof_coordinates().reshape((-1, gdim))

    \ \ \ \ coordsp = Vp.tabulate_dof_coordinates().reshape((-1, gdim))

    \ \ \ \ Dh = np.zeros((Vp.dim(), V.dim()))

    \ \ \ \ vals = np.zeros(dm.num_element_dofs(0)*gdim)

    \ \ \ \ for cell_id in range(Vp.mesh().num_cells()):

    \ \ \ \ \ \ \ \ rows = dmp.cell_dofs(cell_id)

    \ \ \ \ \ \ \ \ columns = dm.cell_dofs(cell_id)

    \ \ \ \ \ \ \ \ dof_coords = coords[columns,:]

    \ \ \ \ \ \ \ \ point = dof_coords[0]

    \ \ \ \ \ \ \ \ e.evaluate_basis_derivatives_all(1, vals, point,

    \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ dof_coords,
    1)

    \ \ \ \ \ \ \ for offset in range(gdim):

    \ \ \ \ \ \ \ \ \ \ \ Dh[rows[offset], columns] =
    vals[offset::gdim].copy()

    \ \ \ \ return Dh
  </python-code>

  This can be used for instance with

  <\python-code>
    def compute_discrete_gradient_dense(V, Vp, u):

    \ \ \ \ Dh = discrete_gradient_operator_dense(V, Vp)

    \ \ \ \ up = Function(Vp)

    \ \ \ \ up.vector().set_local(np.dot(Dh, u.vector().array()))

    \ \ \ \ up.vector().apply('insert')

    \ \ \ \ return up
  </python-code>

  <\bibliography|bib|tm-alpha|thesis.bib>
    <\bib-list|16>
      <bibitem*|ABH+15><label|bib-alnaes_fenics_2015>Martin<nbsp>S.<nbsp>Alnaes,
      Jan Blechta, Johan Hake, August Johansson, Benjamin Kehlet, Anders
      Logg, Chris Richardson, Johannes Ring,
      Marie<nbsp>E.<nbsp>Rognes<localize|, and >Garth<nbsp>N.<nbsp>Wells.
      <newblock>The FEniCS Project Version 1.5.
      <newblock><with|font-shape|italic|Archive of Numerical Software>,
      3(100), 2015.<newblock>

      <bibitem*|Bar15><label|bib-bartels_numerical_2015>Sören Bartels.
      <newblock><with|font-shape|italic|Numerical Methods for Nonlinear
      Partial Differential Equations>, <localize|volume><nbsp>47<localize| of
      ><with|font-shape|italic|Springer Series in Computational Mathematics>.
      <newblock>Springer International Publishing, Cham, 2015.<newblock>

      <bibitem*|Bar16><label|bib-bartels_numerical_2016>Sören Bartels.
      <newblock>Numerical solution of a Föppl-von Kármán model.
      <newblock>2016.<newblock>

      <bibitem*|BP90><label|bib-babuska_plate_1990>I.<nbsp>Babu²ka<localize|
      and >J.<nbsp>Pitkäranta. <newblock>The plate paradox for hard and soft
      simple support. <newblock><with|font-shape|italic|SIAM Journal on
      Mathematical Analysis>, 21(3):551\U576, may 1990.<newblock>

      <bibitem*|BS92><label|bib-babuska_locking_1992>Ivo Babu²ka<localize|
      and >Manil Suri. <newblock>On Locking and Robustness in the Finite
      Element Method. <newblock><with|font-shape|italic|SIAM Journal on
      Numerical Analysis>, 29(5):1261\U1293, 1992.<newblock>

      <bibitem*|BS05><label|bib-brenner_interior_2005>Susanne<nbsp>C.<nbsp>Brenner<localize|
      and >Li-Yeng Sung. <newblock><math|C<rsup|0>> interior penalty methods
      for fourth order elliptic boundary value problems on polygonal domains.
      <newblock><with|font-shape|italic|Journal of Scientific Computing>,
      22-23(1-3):83\U118, jun 2005.<newblock>

      <bibitem*|BS08><label|bib-brenner_mathematical_2008>Susanne<nbsp>C.<nbsp>Brenner<localize|
      and >L.<nbsp>Ridgway Scott. <newblock><with|font-shape|italic|The
      Mathematical Theory of Finite Element Methods>.
      <newblock><localize|Number><nbsp>15<localize| in >Texts in Applied
      Mathematics. Springer New York, New York, NY, 3rd<localize| edition>,
      2008.<newblock>

      <bibitem*|CR72><label|bib-ciarlet_general_1972>Philippe<nbsp>G
      Ciarlet<localize| and >P.<nbsp>A.<nbsp>Raviart. <newblock>General
      lagrange and hermite interpolation in <math|\<bbb-R\><rsup|n>> with
      applications to finite element methods.
      <newblock><with|font-shape|italic|Archive for Rational Mechanics and
      Analysis>, 46:177\U199, jan 1972.<newblock>

      <bibitem*|GRS07><label|bib-grossmann_numerical_2007>Christian
      Grossmann, Hans-Görg Roos<localize|, and >Martin Stynes.
      <newblock><with|font-shape|italic|Numerical Treatment of Partial
      Differential Equations>. <newblock>Universitext. Springer Berlin
      Heidelberg, Berlin, Heidelberg, 2007.<newblock>

      <bibitem*|LMW12><label|bib-logg_automated_2012>Anders Logg, Kent-Andre
      Mardal<localize|, and >Garth<nbsp>N.<nbsp>Wells<localize|, editors>.
      <newblock><with|font-shape|italic|Automated Solution of Differential
      Equations by the Finite Element Method>.
      <newblock><localize|Number><nbsp>84<localize| in >Lecture Notes in
      Computational Science and Engineering. Springer, 2012.<newblock>

      <bibitem*|MDJ14><label|bib-maclaurin_autograd_2014>Douglas Maclaurin,
      David Duvenaud<localize|, and >Matt Johnson. <newblock>Autograd:
      Efficient computation of derivatives of numpy code. <newblock>Harvard
      Intelligent Probabilistic Systems Group, nov 2014.<newblock>

      <bibitem*|ØW10><label|bib-olgaard_optimizations_2010>Kristian<nbsp>B.<nbsp>Ølgaard<localize|
      and >Garth<nbsp>N.<nbsp>Wells. <newblock>Optimizations for quadrature
      representations of finite element tensors through automated code
      generation. <newblock><with|font-shape|italic|ACM Trans. Math. Softw.>,
      37(1):8\U1, jan 2010.<newblock>

      <bibitem*|Pra01><label|bib-prathap_finite_2001>Gangan Prathap.
      <newblock>Finite element analysis as computation.
      <newblock>2001.<newblock>

      <bibitem*|Qua09><label|bib-quarteroni_numerical_2009>Alfio Quarteroni.
      <newblock><with|font-shape|italic|Numerical Models for Differential
      Problems>. <newblock><localize|Number><nbsp>8<localize| in >Modeling,
      Simulation and Applications. Springer, 1st<localize| edition>,
      2009.<newblock>

      <bibitem*|Qua12><label|bib-quaglino_membrane_2012>Alessio Quaglino.
      <newblock><with|font-shape|italic|Membrane Locking in Discrete Shell
      Theories>. <newblock>Doctoral dissertation, Georg-August-Universität
      Göttingen, Göttingen, may 2012.<newblock>

      <bibitem*|Sol06><label|bib-solin_partial_2006>Pavel Solin.
      <newblock><with|font-shape|italic|Partial Differential Equations and
      the Finite Element Method>. <newblock>Pure and Applied Mathematics.
      John Wiley & Sons, 2006.<newblock>
    </bib-list>
  </bibliography>
</body>

<\initial>
  <\collection>
    <associate|font|stix>
    <associate|font-base-size|11>
    <associate|font-family|rm>
    <associate|math-font|math-stix>
    <associate|page-height|auto>
    <associate|page-type|a4>
    <associate|page-width|auto>
  </collection>
</initial>

<\references>
  <\collection>
    <associate|app:classical-models|<tuple|?|?>>
    <associate|auto-1|<tuple|?|?>>
    <associate|auto-10|<tuple|2.5|?>>
    <associate|auto-11|<tuple|2.6|?>>
    <associate|auto-12|<tuple|3|?>>
    <associate|auto-13|<tuple|3.1|?>>
    <associate|auto-14|<tuple|3.1|?>>
    <associate|auto-15|<tuple|3.1|?>>
    <associate|auto-16|<tuple|3.2|?>>
    <associate|auto-17|<tuple|3|?>>
    <associate|auto-18|<tuple|3.3|?>>
    <associate|auto-19|<tuple|4|?>>
    <associate|auto-2|<tuple|1|?>>
    <associate|auto-20|<tuple|3.4|?>>
    <associate|auto-21|<tuple|5|?>>
    <associate|auto-22|<tuple|4|?>>
    <associate|auto-23|<tuple|6|?>>
    <associate|auto-24|<tuple|7|?>>
    <associate|auto-25|<tuple|8|?>>
    <associate|auto-26|<tuple|5|?>>
    <associate|auto-27|<tuple|6|?>>
    <associate|auto-28|<tuple|6.1|?>>
    <associate|auto-29|<tuple|6.2|?>>
    <associate|auto-3|<tuple|2|?>>
    <associate|auto-30|<tuple|7|?>>
    <associate|auto-31|<tuple|7.1|?>>
    <associate|auto-32|<tuple|8|?>>
    <associate|auto-33|<tuple|9|?>>
    <associate|auto-34|<tuple|3|?>>
    <associate|auto-35|<tuple|9|?>>
    <associate|auto-36|<tuple|9.1|?>>
    <associate|auto-37|<tuple|9.2|?>>
    <associate|auto-38|<tuple|9.3|?>>
    <associate|auto-39|<tuple|10|?>>
    <associate|auto-4|<tuple|2.1|?>>
    <associate|auto-40|<tuple|10.1|?>>
    <associate|auto-41|<tuple|19|?>>
    <associate|auto-5|<tuple|1|?>>
    <associate|auto-6|<tuple|2|?>>
    <associate|auto-7|<tuple|2.2|?>>
    <associate|auto-8|<tuple|2.3|?>>
    <associate|auto-9|<tuple|2.4|?>>
    <associate|bib-alnaes_fenics_2015|<tuple|ABH+15|?>>
    <associate|bib-babuska_locking_1992|<tuple|BS92|?>>
    <associate|bib-babuska_plate_1990|<tuple|BP90|?>>
    <associate|bib-bartels_numerical_2015|<tuple|Bar15|?>>
    <associate|bib-bartels_numerical_2016|<tuple|Bar16|?>>
    <associate|bib-brenner_interior_2005|<tuple|BS05|?>>
    <associate|bib-brenner_mathematical_2008|<tuple|BS08|?>>
    <associate|bib-ciarlet_general_1972|<tuple|CR72|?>>
    <associate|bib-grossmann_numerical_2007|<tuple|GRS07|?>>
    <associate|bib-logg_automated_2012|<tuple|LMW12|?>>
    <associate|bib-maclaurin_autograd_2014|<tuple|MDJ14|?>>
    <associate|bib-olgaard_optimizations_2010|<tuple|ØW10|?>>
    <associate|bib-prathap_finite_2001|<tuple|Pra01|?>>
    <associate|bib-quaglino_membrane_2012|<tuple|Qua12|?>>
    <associate|bib-quarteroni_numerical_2009|<tuple|Qua09|?>>
    <associate|bib-solin_partial_2006|<tuple|Sol06|?>>
    <associate|eq:delta-property|<tuple|1|?>>
    <associate|eq:euler-bernoulli|<tuple|5|?>>
    <associate|eq:hermite-first-derivatives|<tuple|3|?>>
    <associate|eq:hermite-second-derivatives|<tuple|4|?>>
    <associate|eq:hermite-transform|<tuple|2|?>>
    <associate|eq:linear-kirchhoff-weak-el|<tuple|7|?>>
    <associate|eq:timoshenko-beam|<tuple|8|?>>
    <associate|fig:cost-naive-dirichlet-hermite|<tuple|8|?>>
    <associate|fig:reference-triangle|<tuple|1|?>>
    <associate|footnote-1|<tuple|1|?>>
    <associate|footnote-10|<tuple|10|?>>
    <associate|footnote-11|<tuple|11|?>>
    <associate|footnote-12|<tuple|12|?>>
    <associate|footnote-13|<tuple|13|?>>
    <associate|footnote-14|<tuple|14|?>>
    <associate|footnote-15|<tuple|15|?>>
    <associate|footnote-16|<tuple|16|?>>
    <associate|footnote-17|<tuple|17|?>>
    <associate|footnote-18|<tuple|18|?>>
    <associate|footnote-19|<tuple|19|?>>
    <associate|footnote-2|<tuple|2|?>>
    <associate|footnote-3|<tuple|3|?>>
    <associate|footnote-4|<tuple|4|?>>
    <associate|footnote-5|<tuple|5|?>>
    <associate|footnote-6|<tuple|6|?>>
    <associate|footnote-7|<tuple|7|?>>
    <associate|footnote-8|<tuple|8|?>>
    <associate|footnote-9|<tuple|9|?>>
    <associate|footnr-1|<tuple|1|?>>
    <associate|footnr-10|<tuple|10|?>>
    <associate|footnr-11|<tuple|11|?>>
    <associate|footnr-12|<tuple|12|?>>
    <associate|footnr-13|<tuple|13|?>>
    <associate|footnr-14|<tuple|14|?>>
    <associate|footnr-15|<tuple|15|?>>
    <associate|footnr-16|<tuple|16|?>>
    <associate|footnr-17|<tuple|17|?>>
    <associate|footnr-18|<tuple|18|?>>
    <associate|footnr-19|<tuple|19|?>>
    <associate|footnr-2|<tuple|2|?>>
    <associate|footnr-3|<tuple|3|?>>
    <associate|footnr-4|<tuple|4|?>>
    <associate|footnr-5|<tuple|5|?>>
    <associate|footnr-6|<tuple|6|?>>
    <associate|footnr-7|<tuple|7|?>>
    <associate|footnr-8|<tuple|8|?>>
    <associate|footnr-9|<tuple|9|?>>
    <associate|sec:ad-nodal-interpolation|<tuple|9.3|?>>
    <associate|sec:bcs-implementation|<tuple|9.2|?>>
    <associate|sec:discrete-gradient-P1|<tuple|6.1|?>>
    <associate|sec:discrete-gradient-dkt|<tuple|6.2|?>>
    <associate|sec:discrete-linear-kirchhoff|<tuple|7|?>>
    <associate|sec:dkts|<tuple|5|?>>
    <associate|sec:euler-bernoulli|<tuple|3|?>>
    <associate|sec:fem-common-issues|<tuple|8|?>>
    <associate|sec:fiat-implementation|<tuple|9.1|?>>
    <associate|sec:implementation-details|<tuple|9|?>>
    <associate|sec:implementation-discrete-gradient-P1|<tuple|10.1|?>>
    <associate|sec:nodal-interpolant|<tuple|2.4|?>>
  </collection>
</references>

<\auxiliary>
  <\collection>
    <\associate|bib>
      alnaes_fenics_2015

      logg_automated_2012

      brenner_mathematical_2008

      logg_automated_2012

      ciarlet_general_1972

      brenner_mathematical_2008

      grossmann_numerical_2007

      brenner_mathematical_2008

      solin_partial_2006

      solin_partial_2006

      maclaurin_autograd_2014

      quarteroni_numerical_2009

      olgaard_optimizations_2010

      logg_automated_2012

      solin_partial_2006

      solin_partial_2006

      solin_partial_2006

      brenner_interior_2005

      bartels_numerical_2016

      bartels_numerical_2015

      bartels_numerical_2015

      bartels_numerical_2015

      bartels_numerical_2015

      bartels_numerical_2015

      babuska_locking_1992

      prathap_finite_2001

      prathap_finite_2001

      babuska_locking_1992

      prathap_finite_2001

      quaglino_membrane_2012

      prathap_finite_2001

      quaglino_membrane_2012

      babuska_plate_1990

      maclaurin_autograd_2014
    </associate>
    <\associate|figure>
      <tuple|normal|<surround|<hidden-binding|<tuple>|1>||The reference
      triangle and the mapping <with|mode|<quote|math>|\<b-x\>>>|<pageref|auto-5>>

      <tuple|normal|<surround|<hidden-binding|<tuple>|2>||The ten Hermite
      shape functions over the reference triangle.
      <with|mode|<quote|math>|<wide|\<varphi\>|^><rsub|0>> is depicted
      last.>|<pageref|auto-6>>

      <tuple|normal|<surround|<hidden-binding|<tuple>|3>||Clamped steel beam
      under the effect of gravity alone.>|<pageref|auto-17>>

      <tuple|normal|<surround|<hidden-binding|<tuple>|4>||Cantilevered steel
      beam with a weight hanging from the right endpoint.>|<pageref|auto-19>>

      <tuple|normal|<surround|<hidden-binding|<tuple>|5>||Simply supported
      steel beam under the effect of gravity alone.>|<pageref|auto-21>>

      <tuple|normal|<surround|<hidden-binding|<tuple>|6>||A visual inspection
      of the solutions isn't very revealing...>|<pageref|auto-23>>

      <tuple|normal|<surround|<hidden-binding|<tuple>|7>||As expected, the
      relative difference between the Lagrange and Hermite solutions
      decreases as the grid resolution increases.>|<pageref|auto-24>>

      <tuple|normal|<surround|<hidden-binding|<tuple>|8>||Enforcing essential
      boundary conditions after assembly requires manipulation of the system
      matrix, invalidating its sparsity pattern. The cost of a naive
      <with|font-shape|<quote|italic>|a posteriori> modification in
      <with|font-shape|<quote|small-caps>|Python> is exponential in the
      number of degrees of freedom.>|<pageref|auto-25>>

      <tuple|normal|<surround|<hidden-binding|<tuple>|9>||Deflection of a
      Timoshenko beam as depicted in [<write|bib|quaglino_membrane_2012><reference|bib-quaglino_membrane_2012>].
      Shear strain is given as the difference between the midplane's rotation
      and its normal.>|<pageref|auto-33>>
    </associate>
    <\associate|hide-from-toc>
      <with|par-left|<quote|4tab>|Consequences for our discretisation
      <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-34><vspace|0.15fn>>
    </associate>
    <\associate|toc>
      <vspace*|2fn><with|font-series|<quote|bold>|math-font-series|<quote|bold>|font-size|<quote|1.19>|Coda:
      Discretization of classical beam and plate models>
      <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-1><vspace|1fn>

      <vspace*|1fn><with|font-series|<quote|bold>|math-font-series|<quote|bold>|1<space|2spc>Setting>
      <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-2><vspace|0.5fn>

      <vspace*|1fn><with|font-series|<quote|bold>|math-font-series|<quote|bold>|2<space|2spc>Cubic
      Hermite elements in 2D> <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-3><vspace|0.5fn>

      <with|par-left|<quote|1tab>|2.1<space|2spc>The reference simplex and
      shape functions <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-4>>

      <with|par-left|<quote|1tab>|2.2<space|2spc>The local basis over a
      physical element <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-7>>

      <with|par-left|<quote|1tab>|2.3<space|2spc>The global basis for
      <with|mode|<quote|math>|V<rsub|\<varepsilon\>>>
      <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-8>>

      <with|par-left|<quote|1tab>|2.4<space|2spc>The nodal interpolant
      <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-9>>

      <with|par-left|<quote|1tab>|2.5<space|2spc>Imposing boundary conditions
      <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-10>>

      <with|par-left|<quote|1tab>|2.6<space|2spc>Computing integrals
      <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-11>>

      <vspace*|1fn><with|font-series|<quote|bold>|math-font-series|<quote|bold>|3<space|2spc>The
      Euler-Bernoulli beam model> <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-12><vspace|0.5fn>

      <with|par-left|<quote|1tab>|3.1<space|2spc>Weak formulation
      <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-13>>

      <with|par-left|<quote|4tab>|Essential boundary conditions
      <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-14><vspace|0.15fn>>

      <with|par-left|<quote|4tab>|Natural boundary conditions
      <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-15><vspace|0.15fn>>

      <with|par-left|<quote|1tab>|3.2<space|2spc>Clamped beam
      <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-16>>

      <with|par-left|<quote|1tab>|3.3<space|2spc>Cantilevered beam
      <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-18>>

      <with|par-left|<quote|1tab>|3.4<space|2spc>Simply supported beam
      <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-20>>

      <vspace*|1fn><with|font-series|<quote|bold>|math-font-series|<quote|bold>|4<space|2spc>The
      biharmonic equation> <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-22><vspace|0.5fn>

      <vspace*|1fn><with|font-series|<quote|bold>|math-font-series|<quote|bold>|5<space|2spc>Discrete
      Kirchhoff Triangles> <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-26><vspace|0.5fn>

      <vspace*|1fn><with|font-series|<quote|bold>|math-font-series|<quote|bold>|6<space|2spc>Discrete
      gradients> <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-27><vspace|0.5fn>

      <with|par-left|<quote|1tab>|6.1<space|2spc>Gradient of a piecewise
      linear function <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-28>>

      <with|par-left|<quote|1tab>|6.2<space|2spc>Discrete gradient for DKT
      <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-29>>

      <vspace*|1fn><with|font-series|<quote|bold>|math-font-series|<quote|bold>|7<space|2spc>Pure
      bending of a linear plate> <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-30><vspace|0.5fn>

      <with|par-left|<quote|1tab>|7.1<space|2spc>Energy minimisation
      <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-31>>

      <vspace*|1fn><with|font-series|<quote|bold>|math-font-series|<quote|bold>|8<space|2spc>Common
      issues with finite element methods for plates>
      <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-32><vspace|0.5fn>

      <vspace*|1fn><with|font-series|<quote|bold>|math-font-series|<quote|bold>|9<space|2spc>Implementation
      details of Hermite elements> <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-35><vspace|0.5fn>

      <with|par-left|<quote|1tab>|9.1<space|2spc><with|font-shape|<quote|small-caps>|FIAT>
      implementation of Hermite elements <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-36>>

      <with|par-left|<quote|1tab>|9.2<space|2spc>Essential boundary
      conditions for Hermite elements <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-37>>

      <with|par-left|<quote|1tab>|9.3<space|2spc>Automatic differentiation
      for nodal interpolation <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-38>>

      <vspace*|1fn><with|font-series|<quote|bold>|math-font-series|<quote|bold>|10<space|2spc>Implementation
      of DKTs in <with|font-shape|<quote|small-caps>|FEniCS>>
      <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-39><vspace|0.5fn>

      <with|par-left|<quote|1tab>|10.1<space|2spc>Discrete gradient operators
      <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-40>>

      <vspace*|1fn><with|font-series|<quote|bold>|math-font-series|<quote|bold>|Bibliography>
      <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-41><vspace|0.5fn>
    </associate>
  </collection>
</auxiliary>