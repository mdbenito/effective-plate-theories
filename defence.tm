<TeXmacs|1.99.10>

<style|<tuple|generic|beamer-footer|old-spacing|extra-math|boring-white>>

<\body>
  <screens|<\shown>
    <\cover>
      \ 

      \;

      \;

      Effective two dimensional theories

      <space|2em>for multi-layered plates

      \;

      \;

      \;
    <|cover>
      \;

      \;

      \;

      Miguel de Benito Delgado

      \;
    </cover|July 2nd, 2019|Universit�t Augsburg>

    \;
  </shown>|<\hidden>
    <tit|(Some) motivation|Introduction|>

    <\itemize>
      <unroll|<\shown>
        <center|Fabrication of <with|font-series|bold|3D micro- and
        nano-structures>>
      </shown>|<\hidden*>
        <item>Exploit mismatching energy wells

        <\wide-tabular>
          <tformat|<cwith|1|-1|1|-1|cell-halign|c>|<cwith|1|-1|1|-1|cell-valign|t>|<table|<row|<\cell>
            <\overlays-phantoms|1|2>
              <\overlay-other|1>
                <image|img/egunov2015-fig1-c.jpg||100pt||>

                Bilayers
              </overlay-other|>
            </overlays-phantoms>
          </cell>|<\cell>
            <overlays-phantoms|1|2|<\overlay-other|1>
              <image|img/egunov2015-fig1-e.jpg||100pt||>

              Large pre-strains
            </overlay-other|>>
          </cell>|<\cell>
            <overlays-phantoms|1|2|<\overlay-other|1>
              <image|img/egunov2015-fig1-d.jpg||101pt||>

              Thick samples

              <htab|5mm><overlay-other|1|<tiny|<hlink|Egunov et al.
              2015|https://doi.org/10.1039/C5SM01139F>>|>
            </overlay-other|>>
          </cell>>>>
        </wide-tabular>
      </hidden*>|<\hidden*>
        <item>Rolled structures for <strong|intracellular microinjections>,
        <strong|nanoreactors>, on-chip <strong|capture and detection of
        micro-organisms>, <text-dots>
      </hidden*>|<\hidden*>
        <item>Temperature driven <strong|release of microparticles and
        cells>, <strong|microfluidics devices>, <text-dots>
      </hidden*>>
    </itemize>
  </hidden>|<\hidden>
    <tit|Goals|Introduction|>

    \;

    \;

    \;

    \;

    <\large>
      <unroll-phantoms|<\shown>
        <htab|5mm>multi-layered or pre-strained plates<htab|5mm>
      </shown>|<\hidden*>
        <htab|5mm>effective, 2D theories<htab|5mm>
      </hidden*>|<\hidden*>
        <htab|5mm>multiple scalings<htab|5mm>
      </hidden*>|<\hidden*>
        <htab|5mm>minimisers<htab|5mm>
      </hidden*>>
    </large>

    <\center>
      <\large>
        \;

        \ 

        \;

        \;
      </large>
    </center>
  </hidden>|<\hidden>
    \;

    \;

    \;

    \;

    \;

    <\cover-title>
      A hierarchy of plate models
    </cover-title>

    \;
  </hidden>|<\hidden>
    <tit|Setting|Introduction|>

    <\itemize>
      <unroll|<\shown>
        <item>Reference <em|plate>:

        <\equation*>
          \<Omega\><rsub|h>=\<omega\>\<times\><around*|(|-h/2,h/2|)>\<subset\>\<bbb-R\><rsup|3>
        </equation*>

        with <em|mid-plane> <math|\<omega\>> and <strong|aspect ratio>
        <math|h/1\<ll\>1>.
      </shown>|<\hidden*>
        <item>Minimise <strong|scaled energy per unit volume> on
        <strong|rescaled domain>

        <\equation*>
          \<cal-I\><rsub|\<alpha\>><rsup|h><around*|(|y|)>=<frac|1|h<rsup|2*\<alpha\>-2>>*<big|int><rsub|\<Omega\><rsub|1>>W<rsub|\<alpha\>><rsup|h><around*|(|x<rsub|3>,<with|color|red|\<nabla\><rsub|h>>
          y<around*|(|x|)>|)>*\<mathd\>x,<application-space|1em>\<alpha\>\<in\><around*|[|2,\<infty\>|)>.
        </equation*>
      </hidden*>|<\hidden*>
        <item>With <strong|energy density>

        <\equation*>
          W<rsub|\<alpha\>><rsup|h><around*|(|<with|color|red|x<rsub|3>>,F|)>=W<rsub|0><around*|(|x<rsub|3>,F*<around*|(|I+h<rsup|\<alpha\>-1>*\<theta\><rsup|\<lambda\>>*<with|color|red|B<rsup|h><around*|(|x<rsub|3>|)>>|)>|)>,<application-space|1em>F\<in\>\<bbb-R\><rsup|3\<times\>3>.
        </equation*>

        and <math|\<lambda\>=<frac|1|2>> if <math|\<alpha\>=3> or <math|0>
        otherwise. <math|B<rsup|h>> models the
        <with|font-series|bold|misfit>.
      </hidden*>|<\hidden*>
        <item>Take the <math|\<Gamma\>>-limit as <math|h\<rightarrow\>0>.
      </hidden*>|<\hidden*>
        <item>Later: investigate minimisers.
      </hidden*>>
    </itemize>

    \;
  </hidden>|<\hidden>
    <tit|Theorem 2.6: A hierarchy of models|A hierarchy of plate models|>

    <\itemize>
      <unroll|<\shown>
        <item>Let <math|X<rsub|\<alpha\>>\<assign\><choice|<tformat|<table|<row|<cell|W<rsup|1,2><around*|(|\<omega\>;\<bbb-R\>|)>>|<cell|<text|if>>|<cell|\<alpha\>\<in\><around*|(|2,3|)>,>>|<row|<cell|W<rsup|1,2><around*|(|\<omega\>;\<bbb-R\><rsup|2>|)>\<times\>W<rsup|1,2><around*|(|\<omega\>;\<bbb-R\>|)>>|<cell|<text|if>>|<cell|\<alpha\>\<geqslant\>3.>>>>>>
      </shown>|<\hidden*>
        <item>Define <math|W<rsup|1,2><around*|(|\<Omega\><rsub|1>;\<bbb-R\><rsup|3>|)>\<ni\><strong|y<rsup|h>\<rightarrow\>w>\<in\>X<rsub|\<alpha\>>>
        iff the averaged and scaled displacements

        <\equation*>
          <\overlays|1|2>
            <overlay-this|1|<around*|{|<tabular|<tformat|<table|<row|<cell|u<rsub|\<alpha\>><rsup|h><around*|(|x<rprime|'>|)>>|<cell|\<assign\>>|<cell|<frac|1|h<rsup|\<gamma\>>>*<big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>><around*|(|y<rsup|h><rprime|'><around*|(|x<rprime|'>,x<rsub|3>|)>-x<rprime|'>|)>*\<mathd\>x<rsub|3>,>>|<row|<cell|v<rsub|\<alpha\>><rsup|h><around*|(|x<rprime|'>|)>>|<cell|\<assign\>>|<cell|<frac|1|h<rsup|\<alpha\>-2>>*<big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>y<rsup|h><rsub|3><around*|(|x<rprime|'>,x<rsub|3>|)>*\<mathd\>x<rsub|3>,>>>>>|\<nobracket\>>|><overlay-this|2|<around*|{|<tabular|<tformat|<table|<row|<cell|u<rsub|\<alpha\>=3><rsup|h><around*|(|x<rprime|'>|)>>|<cell|\<assign\>>|<cell|<frac|1|\<theta\>*h<rsup|\<gamma\>>>*<big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>><around*|(|y<rsup|h><rprime|'><around*|(|x<rprime|'>,x<rsub|3>|)>-x<rprime|'>|)>*\<mathd\>x<rsub|3>,>>|<row|<cell|v<rsub|\<alpha\>=3><rsup|h><around*|(|x<rprime|'>|)>>|<cell|\<assign\>>|<cell|<frac|1|<sqrt|\<theta\>>*h<rsup|\<delta\>>>*<big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>y<rsup|h><rsub|3><around*|(|x<rprime|'>,x<rsub|3>|)>*\<mathd\>x<rsub|3>,>>>>>|\<nobracket\>>|>
          </overlays>
        </equation*>

        converge <em|weakly> in <math|X<rsub|\<alpha\>>> to <math|w>.
        <overlays-compressed|1|2|<overlay-from|2|With
        \P<math|<around*|\||u|\|>\<sim\>\<cal-O\><around*|(|<around*|\||v|\|>/h|)>>\Q|>>
      </hidden*>|<\hidden*>
        <item>Then, under conditions on <math|W<rsub|0>>, the scaled energies

        <\equation*>
          \<cal-I\><rsub|\<alpha\>><rsup|h><around*|(|y|)>=<frac|1|h<rsup|2*\<alpha\>-2>>*<big|int><rsub|\<Omega\><rsub|1>>W<rsub|0><around*|(|x<rsub|3>,F*<around*|(|I+h<rsup|\<alpha\>-1>*\<theta\><rsup|\<lambda\>>*B<rsup|h><around*|(|x<rsub|3>|)>|)>|)>*\<mathd\>x,
        </equation*>

        with <math|\<alpha\>\<in\><around*|(|2,\<infty\>|)>>,
        <math|\<Gamma\>>-converge to<text-dots>
      </hidden*>>
    </itemize>
  </hidden>|<\hidden>
    <tit|Theorem 2.6: A hierarchy of models|A hierarchy of plate models|>

    <unroll|<\shown>
      <\overlay-this|2>
        <\overlays|1|1>
          <alter-colors|<\overlay-until|1>
            <with|color|grey|If <math|<with|color|grey|\<alpha\>=2>>:
            <with|font-series|bold|non-linear Kirchhoff>, pure bending
            (Schmidt, 2007)>

            <\equation*>
              <with|color|grey|\<cal-I\><rsub|K\<nospace\>i><around*|(|v|)>\<assign\><choice|<tformat|<cwith|1|-1|1|1|cell-halign|r>|<table|<row|<cell|<frac|1|2>*<big|int><rsub|\<omega\>><wide|Q|\<wide-bar\>><rsup|\<dagger\>><rsub|2><around*|(|I\<nospace\>I<around*|(|v|)>|)>*\<mathd\>x<rprime|'>>|<cell|<text|
              if >v\<in\>W<rsup|2,2><around*|(|S|)>\<cap\><around*|{|\<nabla\>v\<in\>\<bbb-O\><around*|(|2,3|)>|}>,>>|<row|<cell|\<infty\>>|<cell|<text|
              otherwise>.>>>>>>
            </equation*>
          </overlay-until|>|light grey|black>
        </overlays>
      </overlay-this|>

      If <math|\<alpha\>=2>: <with|font-series|bold|non-linear Kirchhoff>,
      pure bending (Schmidt, 2007)

      <\equation*>
        \<cal-I\><rsub|K\<nospace\>i><around*|(|v|)>\<assign\><choice|<tformat|<cwith|1|-1|1|1|cell-halign|r>|<table|<row|<cell|<frac|1|2>*<big|int><rsub|\<omega\>><wide|Q|\<wide-bar\>><rsup|\<dagger\>><rsub|2><around*|(|I\<nospace\>I<rsub|<around*|(|v|)>><around*|(|x<rprime|'>|)>|)>*\<mathd\>x<rprime|'>>|<cell|<text|
        if >v\<in\>W<rsup|2,2><around*|(|S|)>\<cap\><around*|{|\<nabla\>v\<in\>\<bbb-O\><around*|(|2,3|)>|}>,>>|<row|<cell|\<infty\>>|<cell|<text|
        otherwise>.>>>>>
      </equation*>

      \;
    </shown>|<\hidden*>
      If <math|\<alpha\>\<in\><around*|(|2,3|)>>:
      <with|font-series|bold|Kirchhoff with linearised isometry constraint>,
      pure bending

      <\equation*>
        \<cal-I\><rsub|l\<nospace\>K\<nospace\>i><around*|(|v|)>\<assign\><choice|<tformat|<cwith|1|-1|1|1|cell-halign|r>|<table|<row|<cell|<frac|1|2>*<big|int><rsub|\<omega\>><wide|Q|\<wide-bar\>><rsub|2><rsup|\<star\>><around*|(|-\<nabla\><rsup|2>v<around*|(|x<rprime|'>|)>|)>*\<mathd\>x<rprime|'>>|<cell|<text|
        if >v\<in\>W<rsup|2,2><around*|(|S|)>\<cap\><around*|{|det
        \<nabla\><rsup|2>v=0|}>,>>|<row|<cell|\<infty\>>|<cell|<text|
        otherwise>.>>>>>
      </equation*>
    </hidden*>|<\hidden*>
      If <math|\<alpha\>=3>: <with|font-series|bold|von K�rm�n type>, coupled
      bending and stretching in stress-strain

      <\equation*>
        \<cal-I\><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|u,v|)>\<assign\><frac|1|2>*<big|int><rsub|\<omega\>><wide|Q|\<wide-bar\>><rsub|2><around*|(|<sqrt|\<theta\>>*<around*|(|\<nabla\><rsub|s>u+<tfrac|1|2>*\<nabla\>v\<otimes\>\<nabla\>v|)>,-\<nabla\><rsup|2>
        v|)>*\<mathd\>x<rprime|'>.
      </equation*>
    </hidden*>|<\hidden*>
      If <math|\<alpha\>\<gtr\>3>: <with|font-series|bold|linearised von
      K�rm�n>

      <\equation*>
        \<cal-I\><rsub|l\<nospace\>v\<nospace\>K><around*|(|u,v|)>\<assign\><frac|1|2>*<big|int><rsub|\<omega\>><wide|Q|\<wide-bar\>><rsub|2><around*|(|\<nabla\><rsub|s>u,-\<nabla\><rsup|2>
        v|)>*\<mathd\>x<rprime|'>.
      </equation*>
    </hidden*>>
  </hidden>|<\hidden>
    <tit|Theorem 2.6: A hierarchy of models|A hierarchy of plate models|>

    <\wide-tabular>
      <tformat|<cwith|1|-1|1|-1|cell-halign|c>|<cwith|1|-1|1|-1|cell-valign|c>|<cwith|1|-1|5|5|cell-lsep|0px>|<cwith|1|-1|5|5|cell-rsep|0px>|<cwith|1|-1|5|5|cell-bsep|0px>|<cwith|1|-1|5|5|cell-tsep|0px>|<cwith|1|-1|1|1|cell-halign|c>|<cwith|1|-1|3|3|cell-lsep|0.7em>|<cwith|1|-1|3|3|cell-rsep|0.7em>|<cwith|1|-1|3|3|cell-bsep|0.7em>|<cwith|1|-1|3|3|cell-tsep|0.7em>|<table|<row|<\cell>
        <math|\<alpha\>\<in\><around*|(|2,3|)>>
      </cell>|<\cell>
        <math|\<cal-I\><rsub|\<alpha\>><rsup|h>>
      </cell>|<\cell>
        <draw-over||<with|gr-mode|<tuple|group-edit|move>|gr-geometry|<tuple|geometry|4cm|4cm|center>|gr-grid|<tuple|empty>|gr-grid-old|<tuple|cartesian|<point|0|0>|1>|gr-edit-grid-aspect|<tuple|<tuple|axes|none>|<tuple|1|none>|<tuple|10|none>>|gr-edit-grid|<tuple|empty>|gr-edit-grid-old|<tuple|cartesian|<point|0|0>|1>|gr-text-at-valign|top|<graphics|<with|arrow-end|\<gtr\>|<arrow-with-text|<point|-1.0|0.0>|<point|1.0|0.0>|<math-at|\<Gamma\>>>>|<with|text-at-valign|top|text-at-halign|center|<math-at|<very-small|h\<downarrow\>0>|<point|-0.022539244742858|-0.192700602122506>>>>>|2cm>
      </cell>|<\cell>
        <math|\<cal-I\><rsub|l\<nospace\>K\<nospace\>i>>
      </cell>|<\cell>
        <with|gr-mode|point|gr-frame|<tuple|scale|1cm|<tuple|0.5gw|0.5gh>>|gr-geometry|<tuple|geometry|0.3par|0.15par|center>|||<graphics|>>
      </cell>|<\cell>
        \;
      </cell>>|<row|<\cell>
        \;
      </cell>|<\cell>
        \;
      </cell>|<\cell>
        \;
      </cell>|<\cell>
        <phantom|<draw-over||<with|gr-mode|<tuple|edit|math-at>|gr-geometry|<tuple|geometry|4cm|4cm|center>|gr-grid|<tuple|empty>|gr-grid-old|<tuple|cartesian|<point|0|0>|1>|gr-edit-grid-aspect|<tuple|<tuple|axes|none>|<tuple|1|none>|<tuple|10|none>>|gr-edit-grid|<tuple|empty>|gr-edit-grid-old|<tuple|cartesian|<point|0|0>|1>|<graphics|<with|arrow-end|\<gtr\>|<arrow-with-text|<point|0.0|-0.8>|<point|0.0|0.8>|<math-at|\<Gamma\>>>>|<math-at|<very-small|\<theta\>\<uparrow\>\<infty\>>|<point|0.1|-0.1>>>>|2cm>>
      </cell>|<\cell>
        \;
      </cell>|<\cell>
        \;
      </cell>>|<row|<\cell>
        <math|\<alpha\>=3>
      </cell>|<\cell>
        <math|\<cal-I\><rsub|\<alpha\>><rsup|h>>
      </cell>|<\cell>
        <draw-over||<with|gr-mode|<tuple|group-edit|move>|gr-geometry|<tuple|geometry|4cm|4cm|center>|gr-grid|<tuple|empty>|gr-grid-old|<tuple|cartesian|<point|0|0>|1>|gr-edit-grid-aspect|<tuple|<tuple|axes|none>|<tuple|1|none>|<tuple|10|none>>|gr-edit-grid|<tuple|empty>|gr-edit-grid-old|<tuple|cartesian|<point|0|0>|1>|gr-text-at-valign|top|<graphics|<with|arrow-end|\<gtr\>|<arrow-with-text|<point|-1.0|0.0>|<point|1.0|0.0>|<math-at|\<Gamma\>>>>|<with|text-at-valign|top|text-at-halign|center|<math-at|<very-small|h\<downarrow\>0>|<point|-0.022539244742858|-0.192700602122506>>>>>|2cm>
      </cell>|<\cell>
        <math|\<cal-I\><rsub|v\<nospace\>K><rsup|\<theta\>>>
      </cell>|<\cell>
        <phantom|<image|img/theta-symmetry-c47ffc3_zero_circle_proj.eps|0.3par|||>>
      </cell>|<\cell>
        \;
      </cell>>|<row|<\cell>
        \;
      </cell>|<\cell>
        \;
      </cell>|<\cell>
        \;
      </cell>|<\cell>
        <phantom|<draw-over||<with|gr-mode|<tuple|group-edit|move>|gr-geometry|<tuple|geometry|4cm|4cm|center>|gr-grid|<tuple|empty>|gr-grid-old|<tuple|cartesian|<point|0|0>|1>|gr-edit-grid-aspect|<tuple|<tuple|axes|none>|<tuple|1|none>|<tuple|10|none>>|gr-edit-grid|<tuple|empty>|gr-edit-grid-old|<tuple|cartesian|<point|0|0>|1>|<graphics|<with|arrow-begin|\<less\>|<arrow-with-text|<point|0.0|-0.8>|<point|0.0|0.8>|<math-at|\<Gamma\>>>>|<math-at|<very-small|\<theta\>\<downarrow\>0>|<point|0.1|-0.1>>>>|2cm>>
      </cell>|<\cell>
        \;
      </cell>|<\cell>
        \;
      </cell>>|<row|<\cell>
        <math|\<alpha\>\<gtr\>3>
      </cell>|<\cell>
        <math|\<cal-I\><rsub|\<alpha\>><rsup|h>>
      </cell>|<\cell>
        <draw-over||<with|gr-mode|<tuple|group-edit|move>|gr-geometry|<tuple|geometry|4cm|4cm|center>|gr-grid|<tuple|empty>|gr-grid-old|<tuple|cartesian|<point|0|0>|1>|gr-edit-grid-aspect|<tuple|<tuple|axes|none>|<tuple|1|none>|<tuple|10|none>>|gr-edit-grid|<tuple|empty>|gr-edit-grid-old|<tuple|cartesian|<point|0|0>|1>|gr-text-at-valign|top|<graphics|<with|arrow-end|\<gtr\>|<arrow-with-text|<point|-1.0|0.0>|<point|1.0|0.0>|<math-at|\<Gamma\>>>>|<with|text-at-valign|top|text-at-halign|center|<math-at|<very-small|h\<downarrow\>0>|<point|-0.022539244742858|-0.192700602122506>>>>>|2cm>
      </cell>|<\cell>
        <math|\<cal-I\><rsub|l\<nospace\>v\<nospace\>K>>
      </cell>|<\cell>
        <with|gr-mode|point|gr-frame|<tuple|scale|1cm|<tuple|0.5gw|0.5gh>>|gr-geometry|<tuple|geometry|0.3par|0.15par|center>|||<graphics|>>
      </cell>|<\cell>
        \;
      </cell>>>>
    </wide-tabular>

    \;
  </hidden>|<\hidden>
    <tit|Lower bounds, sketch|A hierarchy of plate models|>

    <\itemize>
      <unroll|<\shown>
        <strong|Goal: >Let <math|y<rsup|h>\<rightarrow\>w\<in\>X<rsub|\<alpha\>>>.
        Show:

        <\equation*>
          <below|linf|h\<rightarrow\>0> \<cal-I\><rsub|\<alpha\>><rsup|h><around*|(|y<rsup|h>|)>\<geqslant\>\<cal-I\><rsub|<around*|(|\<cdot\>|)>><around*|(|w|)><rsup|>.
        </equation*>
      </shown>|<\hidden*>
        <item>Note we have maps <math|R<rsup|h>:\<omega\>\<rightarrow\>SO<around*|(|3|)>>
        s.t.

        <\equation*>
          <around*|\<\|\|\>|\<nabla\><rsub|h>
          y<rsup|h>-R<rsup|h>|\<\|\|\>><rsub|0,2,\<Omega\><rsub|1>>\<lesssim\>h<rsup|\<alpha\>-1>.
        </equation*>
      </hidden*>|<\hidden*>
        <item>Rewrite energy with <math|A<rsup|h>=A<rsup|h><around*|(|\<nabla\><rsub|h>
        y<rsup|h>,B<rsup|h>,R<rsup|h>|)>>:

        <\equation*>
          W<rsub|h><around*|(|x<rsub|3>,\<nabla\><rsub|h>
          y<rsup|h>|)>=W<rsub|0><around*|(|x<rsub|3>,I+h<rsup|\<alpha\>-1>*A<rsup|h>|)>
        </equation*>
      </hidden*>|<\hidden*>
        <item>Use Taylor to lower bound and <math|<with|color|grey|<below|ess
        sup|<frac*|-1|2>\<less\>t\<less\><frac*|1|2>>
        <below|sup|<around*|\||F|\|>\<leqslant\>s>
        <around|\||W<rsub|0><around*|(|t,I+F|)>-<tfrac|1|2>*Q<rsub|3><around*|(|t,F|)>|\|>=o<around*|(|s<rsup|2>|)>>>:

        <\eqnarray*>
          <tformat|<table|<row|<cell|<below|linf|h\<downarrow\>0>
          <frac|1|h<rsup|2*\<alpha\>-2>>*<big|int><rsub|\<Omega\><rsub|1>>W<rsub|0><around*|(|x<rsub|3>,I+h<rsup|\<alpha\>-1>*<value|chi*><rsup|h>*A<rsup|h>|)>>|<cell|\<geqslant\>>|<cell|<below|linf|h\<downarrow\>0>
          <frac|1|2>*<big|int><rsub|\<Omega\><rsub|1>>Q<rsub|3><around*|(|x<rsub|3>,<overlays-compressed|1|2|<alter-colors|<alternate-other|1|<alternate-other|1|<value|chi*><rsup|h>*|>|>|orange|#55557f>>A<rsup|h>|)>+<overlays-compressed|1|2|<alter-colors|<alternate-other|1|<alternate-other|1|o<around*|(|1|)>|>|>|light
          grey|#55557f>>>>|<row|<cell|>|<cell|\<geqslant\>>|<cell|<frac|1|2>*<big|int><rsub|\<Omega\><rsub|1>>Q<rsub|2><around*|(|x<rsub|3>,<overlays-compressed|1|2|<alter-colors|<alternate-other|1|<alternate-other|1|<wide|G|\<check\>>+<wide|<wide|B|~>|\<check\>>|>|>|red|#55557f>>|)>.>>>>
        </eqnarray*>
      </hidden*>>
    </itemize>
  </hidden>|<\hidden>
    <tit|Lower bounds, sketch|A hierarchy of plate models|>

    <\itemize>
      <unroll|<\shown>
        <item>The limit strain <math|<with|color|red|<wide|G|\<check\>>+<wide|<wide|B|~>|\<check\>>>>
        can be identified for <math|\<alpha\>\<geqslant\>3>:

        <\equation*>
          <frac|1|2>*<big|int><rsub|\<Omega\><rsub|1>>Q<rsub|2><around*|(|x<rsub|3>,<with|color|red|<wide|G|\<check\>>+<wide|<wide|B|~>|\<check\>>>|)>=<choice|<tformat|<cwith|1|-1|1|1|cell-halign|r>|<table|<row|<cell|<frac|1|2>*<big|int><rsub|\<omega\>><wide|Q|\<wide-bar\>><rsub|2><around*|(|\<theta\><rsup|<frac*|1|2>>*<around*|(|<value|grs>u+<tfrac|1|2>*\<nabla\>v\<otimes\>\<nabla\>v|)>,-\<nabla\><rsup|2>v|)>>|<cell|<text|if>>|<cell|\<alpha\>=3,>>|<row|<cell|<frac|1|2>*<big|int><rsub|\<omega\>><wide|Q|\<wide-bar\>><rsub|2><around*|(|<value|grs>u,-\<nabla\><rsup|2>v|)>>|<cell|<text|if>>|<cell|\<alpha\>\<gtr\>3.>>>>>
        </equation*>
      </shown>|<\hidden*>
        <item>If <math|\<alpha\>\<in\><around*|(|2,3|)>>, relax
        <math|Q<rsub|2>> to\ 

        <\equation*>
          <wide|Q|\<wide-bar\>><rsup|\<star\>><rsub|2><around*|(|F|)>\<assign\><below|min|E\<in\>\<bbb-R\><rsub|sym><rsup|2\<times\>2>><big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>Q<rsub|2><around*|(|t,E+t*F+<wide|B|\<check\>><around*|(|t|)>|)>*\<mathd\>t
        </equation*>

        and conclude

        <\equation*>
          <frac|1|2>*<big|int><rsub|\<Omega\><rsub|1>>Q<rsub|2><around*|(|x<rsub|3>,<wide|G|\<check\>>+<wide|<wide|B|~>|\<check\>>|)>*\<mathd\>x\<geqslant\><frac|1|2>*<big|int><rsub|\<omega\>><wide|Q|\<wide-bar\>><rsup|\<star\>><rsub|2><around*|(|-\<nabla\><rsup|2>v|)>*\<mathd\>x<rprime|'>.
        </equation*>
      </hidden*>>
    </itemize>

    \;
  </hidden>|<\hidden>
    <tit|Upper bound for <math|\<alpha\>\<in\><around*|(|2,3|)>>, sketch|A
    hierarchy of plate models|>

    <\itemize>
      <unroll|<\shown>
        <strong|Goal: >Let <math|v\<in\>W<rsup|1,2>>. Construct
        <math|y<rsup|h>\<rightarrow\>v> s.t.

        <\equation*>
          <below|lsup|h\<rightarrow\>0> \<cal-I\><rsub|\<alpha\>><rsup|h><around*|(|y<rsup|h>|)>\<leqslant\><frac|1|2>*<big|int><rsub|\<omega\>><wide|Q|\<wide-bar\>><rsub|2><rsup|\<star\>><around*|(|-\<nabla\><rsup|2>v|)><text|
          if >v\<in\>W<rsup|2,2><rsub|s\<nospace\>h><around*|(|\<omega\>|)>,
        </equation*>

        or <math|\<less\>\<infty\>> otherwise.
      </shown>|<\hidden*>
        <strong|Core ideas:>
      </hidden*>|<\hidden*>
        <item>Show density in <math|W<rsup|2,2><rsub|s\<nospace\>h><around*|(|\<omega\>|)>>
        of

        <\equation*>
          \<cal-V\><rsub|0>\<assign\><around|{|v\<in\>C<rsup|\<infty\>><around*|(|<wide|\<omega\>|\<wide-bar\>>|)>:\<exists\>\<eta\>\<gtr\>0<text|
          s.t. >\<eta\>*v=y<rsub|3><text| for some \Pspecial\Q isometry
          >y|}>.
        </equation*>
      </hidden*>|<\hidden*>
        <item><math|\<cal-V\><rsub|0>\<ni\>v> <math|\<rightsquigarrow\>>
        construct isometries [FJM06, Thm. 7].
      </hidden*>|<\hidden*>
        <item>Had to relax <math|Q<rsub|2>> to
        <math|<wide|Q|\<wide-bar\>><rsub|2><rsup|\<star\>>>
        <math|\<rightsquigarrow\>> need <strong|representation theorem for
        symmetric tensors> to attain the minimum.
      </hidden*>>
    </itemize>
  </hidden>|<\hidden>
    <tit|Upper bound for <math|\<alpha\>\<in\><around*|(|2,3|)>>, sketch|A
    hierarchy of plate models|>

    <\itemize>
      <unroll|<\shown>
        <item>Rec. sequence based on <math|\<alpha\>=2> +
        <with|color|orange|terms to attain min> in
        <math|<wide|Q|\<wide-bar\>><rsub|2><rsup|\<star\>>> +
        <with|color|dark green|corrector terms>

        <\eqnarray*>
          <tformat|<table|<row|<cell|y<rsup|h><around*|(|x<rprime|'>,x<rsub|3>|)>>|<cell|\<assign\>>|<cell|<wide|y|\<wide-bar\>><rsub|\<varepsilon\>><around*|(|x<rprime|'>|)>+h*<around*|(|x<rsub|3>-<with|color|orange|a<around*|(|x<rprime|'>|)>>|)>*b<rsub|\<varepsilon\>><around*|(|x<rprime|'>|)>+h<rsup|\<alpha\>-1>*<around*|(|<with|color|orange|g<around*|(|x<rprime|'>|)>>,0|)>>>|<row|<cell|>|<cell|>|<cell|<application-space|1em>+h<rsup|\<alpha\>>*<with|math-display|false|<big|int><rsub|0><rsup|x<rsub|3>>><with|color|dark
          green|d<around*|(|x<rprime|'>,\<xi\>|)>>*\<mathd\>\<xi\>+<with|color|dark
          green|D<rsup|h><around*|(|x<rprime|'>,x<rsub|3>|)>>.>>>>
        </eqnarray*>
      </shown>|<\hidden*>
        <item><strong|Representation theorem> provides optimal tensor in
        <math|<wide|Q|\<wide-bar\>><rsub|2><rsup|\<star\>>> as <math|A=<grs>
        g+a*\<nabla\><rsup|2>v>.
      </hidden*>|<\hidden*>
        <item>Exploit <strong|frame invariance> with rotations

        <\equation*>
          R<rsub|\<varepsilon\>>\<assign\><around*|(|\<nabla\><wide|y|\<wide-bar\>><rsub|\<varepsilon\>>,b<rsub|\<varepsilon\>>|)><text|<space|2em>and<space|2em>>\<mathe\><rsup|-h*<wide|F|~><rsub|a><rsup|h>>,
        </equation*>

        to obtain

        <\equation*>
          W<rsub|0><around*|(|x<rsub|3>,\<nabla\><rsub|h>y<rsup|h>*<around*|(|I+h<rsup|\<alpha\>-1>*B<rsup|h>|)>|)><above|=|<around*|(|\<ldots\>|)>>W<rsub|0><around|(|x<rsub|3>,I+h<rsup|\<alpha\>-1>*<around*|(|A<rsup|h>+B<rsup|h>|)>+o<around*|(|h<rsup|\<alpha\>-1>|)>|)>,
        </equation*>

        where <math|A<rsup|h>\<rightarrow\><around*|(|a-x<rsub|3>|)>*<wide|\<nabla\>|^><rsup|2>v+<wide|\<nabla\>|^>g+d\<otimes\>e<rsub|3>>.
      </hidden*>|<\hidden*>
        <item>Choose <math|d> using the map <math|\<cal-L\>> attaining the
        minimum in <math|Q<rsub|2>>, substitute <math|a<rsub|k>,g<rsub|k>>
        for <math|a,g>.
      </hidden*>|<\hidden*>
        <\equation*>
          \<cal-I\><rsub|\<alpha\>><rsup|h><around*|(|y<rsup|h><rsub|k>|)>\<rightarrow\><frac|1|2>*<big|int><rsub|\<omega\>><wide|Q|\<wide-bar\>><rsup|\<star\>><rsub|2><around*|(|-\<nabla\><rsup|2>v|)>*\<mathd\>x<rprime|'>+o<around*|(|1|)><rsub|k\<rightarrow\>\<infty\>>.
        </equation*>
      </hidden*>>
    </itemize>
  </hidden>|<\hidden>
    <tit|A representation theorem|A hierarchy of plate models|>

    <unroll|<\shown>
      <\render-theorem|Theorem 2.22>
        Assume <math|A\<equiv\>0> in a neighbourhood of
        <math|<around*|{|\<nabla\><rsup|2>v=0|}>>. There exist smooth maps
        <math|a,g<rsub|1>,g<rsub|2>> such that <math|a=g<rsub|i>=0> on
        <math|<around*|{|\<nabla\><rsup|2>v=0|}>> and

        <\equation*>
          A=<grs> g+a*\<nabla\><rsup|2>v.
        </equation*>
      </render-theorem>
    </shown>|<\hidden*>
      Reduce to [Sch07b, Lemma 3.3]
    </hidden*>>

    \;
  </hidden>|<\hidden>
    <tit|The interpolating regime|A hierarchy of plate models|>

    <\wide-tabular>
      <tformat|<cwith|1|-1|1|-1|cell-halign|c>|<cwith|1|-1|1|-1|cell-valign|c>|<cwith|1|-1|5|5|cell-lsep|0px>|<cwith|1|-1|5|5|cell-rsep|0px>|<cwith|1|-1|5|5|cell-bsep|0px>|<cwith|1|-1|5|5|cell-tsep|0px>|<cwith|1|-1|1|1|cell-halign|c>|<cwith|1|-1|3|3|cell-lsep|0.7em>|<cwith|1|-1|3|3|cell-rsep|0.7em>|<cwith|1|-1|3|3|cell-bsep|0.7em>|<cwith|1|-1|3|3|cell-tsep|0.7em>|<table|<row|<\cell>
        <math|\<alpha\>\<in\><around*|(|2,3|)>>
      </cell>|<\cell>
        <math|\<cal-I\><rsub|\<alpha\>><rsup|h>>
      </cell>|<\cell>
        <draw-over||<with|gr-mode|<tuple|group-edit|move>|gr-geometry|<tuple|geometry|4cm|4cm|center>|gr-grid|<tuple|empty>|gr-grid-old|<tuple|cartesian|<point|0|0>|1>|gr-edit-grid-aspect|<tuple|<tuple|axes|none>|<tuple|1|none>|<tuple|10|none>>|gr-edit-grid|<tuple|empty>|gr-edit-grid-old|<tuple|cartesian|<point|0|0>|1>|gr-text-at-valign|top|<graphics|<with|arrow-end|\<gtr\>|<arrow-with-text|<point|-1.0|0.0>|<point|1.0|0.0>|<math-at|\<Gamma\>>>>|<with|text-at-valign|top|text-at-halign|center|<math-at|<very-small|h\<downarrow\>0>|<point|-0.022539244742858|-0.192700602122506>>>>>|2cm>
      </cell>|<\cell>
        <math|\<cal-I\><rsub|l\<nospace\>K\<nospace\>i>>
      </cell>|<\cell>
        <with|gr-mode|point|gr-frame|<tuple|scale|1cm|<tuple|0.5gw|0.5gh>>|gr-geometry|<tuple|geometry|0.3par|0.15par|center>|||<graphics|>>
      </cell>|<\cell>
        \;
      </cell>>|<row|<\cell>
        \;
      </cell>|<\cell>
        \;
      </cell>|<\cell>
        \;
      </cell>|<\cell>
        \ <overlays-compressed|1|2|<overlay-other|1|<draw-over||<with|gr-mode|<tuple|edit|math-at>|gr-geometry|<tuple|geometry|4cm|4cm|center>|gr-grid|<tuple|empty>|gr-grid-old|<tuple|cartesian|<point|0|0>|1>|gr-edit-grid-aspect|<tuple|<tuple|axes|none>|<tuple|1|none>|<tuple|10|none>>|gr-edit-grid|<tuple|empty>|gr-edit-grid-old|<tuple|cartesian|<point|0|0>|1>|<graphics|<with|arrow-end|\<gtr\>|<arrow-with-text|<point|0.0|-0.8>|<point|0.0|0.8>|<math-at|\<Gamma\>>>>|<math-at|<very-small|\<theta\>\<uparrow\>\<infty\>>|<point|0.1|-0.1>>>>|2cm>|>>
      </cell>|<\cell>
        \;
      </cell>|<\cell>
        \;
      </cell>>|<row|<\cell>
        <math|\<alpha\>=3>
      </cell>|<\cell>
        <math|\<cal-I\><rsub|\<alpha\>><rsup|h>>
      </cell>|<\cell>
        <draw-over||<with|gr-mode|<tuple|group-edit|move>|gr-geometry|<tuple|geometry|4cm|4cm|center>|gr-grid|<tuple|empty>|gr-grid-old|<tuple|cartesian|<point|0|0>|1>|gr-edit-grid-aspect|<tuple|<tuple|axes|none>|<tuple|1|none>|<tuple|10|none>>|gr-edit-grid|<tuple|empty>|gr-edit-grid-old|<tuple|cartesian|<point|0|0>|1>|gr-text-at-valign|top|<graphics|<with|arrow-end|\<gtr\>|<arrow-with-text|<point|-1.0|0.0>|<point|1.0|0.0>|<math-at|\<Gamma\>>>>|<with|text-at-valign|top|text-at-halign|center|<math-at|<very-small|h\<downarrow\>0>|<point|-0.022539244742858|-0.192700602122506>>>>>|2cm>
      </cell>|<\cell>
        <math|\<cal-I\><rsub|v\<nospace\>K><rsup|\<theta\>>>
      </cell>|<\cell>
        <phantom|<image|img/theta-symmetry-c47ffc3_zero_circle_proj.eps|0.3par|||>>
      </cell>|<\cell>
        \;
      </cell>>|<row|<\cell>
        \;
      </cell>|<\cell>
        \;
      </cell>|<\cell>
        \;
      </cell>|<\cell>
        \ <overlays-compressed|1|2|<overlay-other|1|<draw-over||<with|gr-mode|<tuple|group-edit|move>|gr-geometry|<tuple|geometry|4cm|4cm|center>|gr-grid|<tuple|empty>|gr-grid-old|<tuple|cartesian|<point|0|0>|1>|gr-edit-grid-aspect|<tuple|<tuple|axes|none>|<tuple|1|none>|<tuple|10|none>>|gr-edit-grid|<tuple|empty>|gr-edit-grid-old|<tuple|cartesian|<point|0|0>|1>|<graphics|<with|arrow-begin|\<less\>|<arrow-with-text|<point|0.0|-0.8>|<point|0.0|0.8>|<math-at|\<Gamma\>>>>|<math-at|<very-small|\<theta\>\<downarrow\>0>|<point|0.1|-0.1>>>>|2cm>|>>
      </cell>|<\cell>
        \;
      </cell>|<\cell>
        \;
      </cell>>|<row|<\cell>
        <math|\<alpha\>\<gtr\>3>
      </cell>|<\cell>
        <math|\<cal-I\><rsub|\<alpha\>><rsup|h>>
      </cell>|<\cell>
        <draw-over||<with|gr-mode|<tuple|group-edit|move>|gr-geometry|<tuple|geometry|4cm|4cm|center>|gr-grid|<tuple|empty>|gr-grid-old|<tuple|cartesian|<point|0|0>|1>|gr-edit-grid-aspect|<tuple|<tuple|axes|none>|<tuple|1|none>|<tuple|10|none>>|gr-edit-grid|<tuple|empty>|gr-edit-grid-old|<tuple|cartesian|<point|0|0>|1>|gr-text-at-valign|top|<graphics|<with|arrow-end|\<gtr\>|<arrow-with-text|<point|-1.0|0.0>|<point|1.0|0.0>|<math-at|\<Gamma\>>>>|<with|text-at-valign|top|text-at-halign|center|<math-at|<very-small|h\<downarrow\>0>|<point|-0.022539244742858|-0.192700602122506>>>>>|2cm>
      </cell>|<\cell>
        <math|\<cal-I\><rsub|l\<nospace\>v\<nospace\>K>>
      </cell>|<\cell>
        <with|gr-mode|point|gr-frame|<tuple|scale|1cm|<tuple|0.5gw|0.5gh>>|gr-geometry|<tuple|geometry|0.3par|0.15par|center>|||<graphics|>>
      </cell>|<\cell>
        \;
      </cell>>>>
    </wide-tabular>
  </hidden>|<\hidden>
    <tit|The interpolating regime|A hierarchy of plate models|>

    <unroll|<\shown>
      <\render-theorem|Theorem 2.7>
        Assume <math|\<omega\>> is convex. The following two
        <math|\<Gamma\>>-limits hold:

        <\equation*>
          \<cal-I\><rsub|v\<nospace\>K><rsup|\<theta\>>
          <above|<below|\<longrightarrow\>|\<theta\>\<uparrow\>\<infty\>>|\<Gamma\>>
          \<cal-I\><rsub|l\<nospace\>K\<nospace\>i>,<application-space|1em><text|and><application-space|1em>\<cal-I\><rsub|v\<nospace\>K><rsup|\<theta\>>
          <above|<below|\<longrightarrow\>|\<theta\>\<downarrow\>0>|\<Gamma\>>
          \<cal-I\><rsub|l\<nospace\>v\<nospace\>K>.
        </equation*>
      </render-theorem>
    </shown>|<\hidden*>
      <\render-theorem|Theorem 2.14>
        Let <math|<around*|(|u<rsub|\<theta\>>,v<rsub|\<theta\>>|)><rsub|\<theta\>\<gtr\>0>>
        be a sequence in <math|X<rsub|w>> with finite energy

        <\equation*>
          <below|sup|\<theta\>\<gtr\>0> \<cal-I\><rsub|v\<nospace\>K><rsup|\<theta\>><around*|(|u<rsub|\<theta\>>,v<rsub|\<theta\>>|)>\<leqslant\>C.
        </equation*>

        Then:

        <\enumerate>
          <item>The sequence <math|<around*|(|v<rsub|\<theta\>>|)><rsub|\<theta\>\<uparrow\>\<infty\>>>
          is weakly precompact in <math|W<rsup|2,2><around*|(|\<omega\>|)>>
          and the weak limit is in <math|X<rsub|v>\<cap\>W<rsup|2,2><rsub|s\<nospace\>h><around*|(|\<omega\>|)>>.
          Additionally <math|<around*|(|u<rsub|\<theta\>>|)><rsub|\<theta\>\<uparrow\>\<infty\>>>
          is weakly precompact in <math|W<rsup|1,2><around*|(|\<omega\>;\<bbb-R\><rsup|2>|)>>.

          <item>The sequence <math|<around*|(|\<theta\><rsup|1/2>*u<rsub|\<theta\>>,v<rsub|\<theta\>>|)><rsub|\<theta\>\<downarrow\>0>>
          is weakly precompact in <math|W<rsup|1,2><around*|(|\<omega\>;\<bbb-R\><rsup|2>|)>\<times\>W<rsup|2,2><around*|(|\<omega\>|)>>
          and the weak limit is in <math|X<rsub|u>\<times\>X<rsub|v>>.
        </enumerate>
      </render-theorem>
    </hidden*>>
  </hidden>|<\hidden>
    \;

    \;

    \;

    \;

    \;

    <\cover-title>
      The structure of minimisers
    </cover-title>

    \;

    \;

    \;

    \;

    \;

    \;

    \;
  </hidden>|<\hidden>
    <tit|Minimisers for <math|\<alpha\>\<in\><around*|(|2,3|)>>|The structure
    of minimisers|>

    <unroll-compressed|<\shown>
      <\render-theorem|Theorem 3.1>
        The minimisers of <math|\<cal-I\><rsub|l\<nospace\>K\<nospace\>i>>
        are of the form

        <\equation*>
          v<around*|(|x<rprime|'>|)>=<frac|1|2>*x<rprime|'><rsup|\<top\>>*F*x,
        </equation*>

        where

        <\equation*>
          F\<in\>\<cal-N\>\<assign\>argmin
          <around*|{|Q<rsub|2><rsup|\<ast\>><around*|(|F-F<rsub|0>|)>:F\<in\>\<bbb-R\><rsup|2\<times\>2><rsub|sym>,det
          F=0|}>
        </equation*>

        and <math|Q<rsub|2><rsup|\<ast\>>,F<rsub|0>> are explicitly computed
        from <math|Q<rsub|2>> and <math|B>.

        <math|v> is unique up to the addition of an affine transformation.
      </render-theorem>
    </shown>|<\hidden*>
      <strong|Ideas: >Compute <math|<wide|Q|\<wide-bar\>><rsup|\<star\>><rsub|2><around*|(|F|)>=Q<rsub|2><rsup|\<ast\>><around*|(|F-F<rsub|0>|)>+a<rsub|0>>
      using the moments of <math|M<around*|(|t|)>> in
      <math|Q<rsub|2><around*|(|t,A|)>=a<rsup|\<top\>>*M<around*|(|t|)>*a>.
    </hidden*>|<\hidden*>
      Use local representation of <math|\<nabla\><rsup|2>v>. Show it is
      constant over <math|\<omega\>>.

      <space|5em><math|\<rightsquigarrow\>> minimisers are cylindrical
    </hidden*>>
  </hidden>|<\hidden>
    <tit|Minimisers for <math|\<alpha\>\<gtr\>3>|The structure of
    minimisers|>

    <unroll-compressed|<\shown>
      <\render-theorem|Theorem 3.2>
        The minimisers of <math|\<cal-I\><rsub|l\<nospace\>v\<nospace\>K>>
        are of the form

        <\equation*>
          u<around*|(|x<rprime|'>|)>=E<rsub|0>*x<rprime|'><text|<space|1em>and<space|1em>>v<around*|(|x<rprime|'>|)>=<frac|1|2>*x<rprime|'><rsup|\<top\>>*F<rsub|0>*x<rprime|'>,
        </equation*>

        where <math|E<rsub|0>,F<rsub|0>\<in\>\<bbb-R\><rsub|sym><rsup|2\<times\>2>>
        are explicitly computed from <math|Q<rsub|2>> and <math|B>.

        <math|u> is unique up to an infinitesimal rigid motion and <math|v>
        up to the addition of an affine transformation.
      </render-theorem>
    </shown>|<\hidden*>
      <strong|Idea: >(Absorb the misfit) Compute constants
      <math|E<rsub|0>,F<rsub|0>\<in\>\<bbb-R\><rsup|2\<times\>2><rsub|sym>>
      and <math|c<rsub|0>\<in\>\<bbb-R\>> depending on <math|B> and
      <math|Q<rsub|2>>, such that

      <\equation*>
        <wide|Q|\<wide-bar\>><rsub|2><around*|(|E-E<rsub|0>,F-F<rsub|0>|)>=<big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>Q<rsub|2><around*|(|t,E+t*F|)>+c<rsub|0>.
      </equation*>
    </hidden*>|<\hidden*>
      Pick <math|<around*|(|u<rsub|0>,v<rsub|0>|)>> such that
      <math|<value|grs>u<rsub|0>=-E<rsub|0>> and
      <math|\<nabla\><rsup|2>v<rsub|0>=F<rsub|0>>. For any
      <math|<around*|(|u,v|)>>:\ 

      <\equation*>
        0\<leqslant\>inf \<cal-I\><rsub|l\<nospace\>v\<nospace\>K><around*|(|u,v|)>=<wide|c|~><rsub|0>+inf
        \<cal-I\><rsup|B\<equiv\>0><rsub|l\<nospace\>v\<nospace\>K><around*|(|u-u<rsub|0>,v-v<rsub|0>|)>.
      </equation*>
    </hidden*>>
  </hidden>|<\hidden>
    <tit|Minimisers for <math|\<alpha\>=3>|The structure of minimisers|>

    <\wide-tabular>
      <tformat|<cwith|1|-1|1|-1|cell-halign|c>|<cwith|1|-1|1|-1|cell-valign|c>|<cwith|1|-1|5|5|cell-lsep|0px>|<cwith|1|-1|5|5|cell-rsep|0px>|<cwith|1|-1|5|5|cell-bsep|0px>|<cwith|1|-1|5|5|cell-tsep|0px>|<cwith|1|-1|1|1|cell-halign|c>|<cwith|1|-1|3|3|cell-lsep|0.7em>|<cwith|1|-1|3|3|cell-rsep|0.7em>|<cwith|1|-1|3|3|cell-bsep|0.7em>|<cwith|1|-1|3|3|cell-tsep|0.7em>|<table|<row|<\cell>
        <math|\<alpha\>\<in\><around*|(|2,3|)>>
      </cell>|<\cell>
        <math|\<cal-I\><rsub|\<alpha\>><rsup|h>>
      </cell>|<\cell>
        <draw-over||<with|gr-mode|<tuple|group-edit|move>|gr-geometry|<tuple|geometry|4cm|4cm|center>|gr-grid|<tuple|empty>|gr-grid-old|<tuple|cartesian|<point|0|0>|1>|gr-edit-grid-aspect|<tuple|<tuple|axes|none>|<tuple|1|none>|<tuple|10|none>>|gr-edit-grid|<tuple|empty>|gr-edit-grid-old|<tuple|cartesian|<point|0|0>|1>|gr-text-at-valign|top|<graphics|<with|arrow-end|\<gtr\>|<arrow-with-text|<point|-1.0|0.0>|<point|1.0|0.0>|<math-at|\<Gamma\>>>>|<with|text-at-valign|top|text-at-halign|center|<math-at|<very-small|h\<downarrow\>0>|<point|-0.022539244742858|-0.192700602122506>>>>>|2cm>
      </cell>|<\cell>
        <math|\<cal-I\><rsub|l\<nospace\>K\<nospace\>i>>
      </cell>|<\cell>
        <image|img/rectangle-cylinder-fake.eps|0.3par|||>
      </cell>|<\cell>
        \;
      </cell>>|<row|<\cell>
        \;
      </cell>|<\cell>
        \;
      </cell>|<\cell>
        \;
      </cell>|<\cell>
        <draw-over||<with|gr-mode|<tuple|edit|math-at>|gr-geometry|<tuple|geometry|4cm|4cm|center>|gr-grid|<tuple|empty>|gr-grid-old|<tuple|cartesian|<point|0|0>|1>|gr-edit-grid-aspect|<tuple|<tuple|axes|none>|<tuple|1|none>|<tuple|10|none>>|gr-edit-grid|<tuple|empty>|gr-edit-grid-old|<tuple|cartesian|<point|0|0>|1>|<graphics|<with|arrow-end|\<gtr\>|<arrow-with-text|<point|0.0|-0.8>|<point|0.0|0.8>|<math-at|\<Gamma\>>>>|<math-at|<very-small|\<theta\>\<uparrow\>\<infty\>>|<point|0.1|-0.1>>>>|2cm>
      </cell>|<\cell>
        \;
      </cell>|<\cell>
        \;
      </cell>>|<row|<\cell>
        <math|\<alpha\>=3>
      </cell>|<\cell>
        <math|\<cal-I\><rsub|\<alpha\>><rsup|h>>
      </cell>|<\cell>
        <draw-over||<with|gr-mode|<tuple|group-edit|move>|gr-geometry|<tuple|geometry|4cm|4cm|center>|gr-grid|<tuple|empty>|gr-grid-old|<tuple|cartesian|<point|0|0>|1>|gr-edit-grid-aspect|<tuple|<tuple|axes|none>|<tuple|1|none>|<tuple|10|none>>|gr-edit-grid|<tuple|empty>|gr-edit-grid-old|<tuple|cartesian|<point|0|0>|1>|gr-text-at-valign|top|<graphics|<with|arrow-end|\<gtr\>|<arrow-with-text|<point|-1.0|0.0>|<point|1.0|0.0>|<math-at|\<Gamma\>>>>|<with|text-at-valign|top|text-at-halign|center|<math-at|<very-small|h\<downarrow\>0>|<point|-0.022539244742858|-0.192700602122506>>>>>|2cm>
      </cell>|<\cell>
        <math|\<cal-I\><rsub|v\<nospace\>K><rsup|\<theta\>>>
      </cell>|<\cell>
        \ <overlays-compressed|1|2|<overlay-this|1|<phantom|<with-opacity|60%|<image|img/bogus.png|0.21par|||>>>|><overlay-other|1|<with-opacity|70%|<image|img/bogus.png|0.21par|||>>|>>
      </cell>|<\cell>
        \;
      </cell>>|<row|<\cell>
        \;
      </cell>|<\cell>
        \;
      </cell>|<\cell>
        \;
      </cell>|<\cell>
        <draw-over||<with|gr-mode|<tuple|group-edit|move>|gr-geometry|<tuple|geometry|4cm|4cm|center>|gr-grid|<tuple|empty>|gr-grid-old|<tuple|cartesian|<point|0|0>|1>|gr-edit-grid-aspect|<tuple|<tuple|axes|none>|<tuple|1|none>|<tuple|10|none>>|gr-edit-grid|<tuple|empty>|gr-edit-grid-old|<tuple|cartesian|<point|0|0>|1>|<graphics|<with|arrow-begin|\<less\>|<arrow-with-text|<point|0.0|-0.8>|<point|0.0|0.8>|<math-at|\<Gamma\>>>>|<math-at|<very-small|\<theta\>\<downarrow\>0>|<point|0.1|-0.1>>>>|2cm>
      </cell>|<\cell>
        \;
      </cell>|<\cell>
        \;
      </cell>>|<row|<\cell>
        <math|\<alpha\>\<gtr\>3>
      </cell>|<\cell>
        <math|\<cal-I\><rsub|\<alpha\>><rsup|h>>
      </cell>|<\cell>
        <draw-over||<with|gr-mode|<tuple|group-edit|move>|gr-geometry|<tuple|geometry|4cm|4cm|center>|gr-grid|<tuple|empty>|gr-grid-old|<tuple|cartesian|<point|0|0>|1>|gr-edit-grid-aspect|<tuple|<tuple|axes|none>|<tuple|1|none>|<tuple|10|none>>|gr-edit-grid|<tuple|empty>|gr-edit-grid-old|<tuple|cartesian|<point|0|0>|1>|gr-text-at-valign|top|<graphics|<with|arrow-end|\<gtr\>|<arrow-with-text|<point|-1.0|0.0>|<point|1.0|0.0>|<math-at|\<Gamma\>>>>|<with|text-at-valign|top|text-at-halign|center|<math-at|<very-small|h\<downarrow\>0>|<point|-0.022539244742858|-0.192700602122506>>>>>|2cm>
      </cell>|<\cell>
        <math|\<cal-I\><rsub|l\<nospace\>v\<nospace\>K>>
      </cell>|<\cell>
        <image|img/rectangle-zero-6644b7b-side-01.eps|0.3par|||>
      </cell>|<\cell>
        \;
      </cell>>>>
    </wide-tabular>
  </hidden>|<\hidden>
    <tit|Minimisers for <math|\<alpha\>=3>|The structure of minimisers|>

    <\equation*>
      \<cal-I\><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|u,v|)>\<assign\><frac|1|2>*<big|int><rsub|\<omega\>><wide|Q|\<wide-bar\>><rsub|2><around*|(|<sqrt|\<theta\>>*<around*|(|\<nabla\><rsub|s>u+<tfrac|1|2>*\<nabla\>v\<otimes\>\<nabla\>v|)>,-\<nabla\><rsup|2>
      v|)>*\<mathd\>x<rprime|'>
    </equation*>

    <\render-theorem|Conjecture>
      There exists a critical value <math|\<theta\><rsub|c>\<gtr\>0> such
      that minimisers of <math|\<cal-I\><rsup|\<theta\>><rsub|v\<nospace\>K>>
      are (roughly):

      <\with|par-left|2tab>
        <\itemize-dot>
          <item>paraboloids for <math|\<theta\>\<less\>\<theta\><rsub|c>>,

          <item>cylinders for <math|\<theta\>\<gtr\>\<theta\><rsub|c>>.
        </itemize-dot>
      </with>
    </render-theorem>

    <\overlays|1|2>
      <\overlay-other|1>
        <\wide-tabular>
          <tformat|<twith|table-halign|l>|<twith|table-width|1par>|<cwith|1|1|3|3|cell-width|0.1par>|<cwith|1|1|3|3|cell-hmode|exact>|<cwith|1|-1|1|-1|cell-halign|c>|<cwith|1|-1|1|1|cell-width|0.1par>|<cwith|1|-1|1|1|cell-hmode|exact>|<cwith|1|-1|5|5|cell-width|0.1par>|<cwith|1|-1|5|5|cell-hmode|exact>|<cwith|1|-1|1|-1|cell-lsep|0px>|<cwith|1|-1|1|-1|cell-rsep|0px>|<cwith|1|-1|1|-1|cell-bsep|0px>|<cwith|1|-1|1|-1|cell-tsep|0px>|<cwith|1|-1|1|-1|cell-valign|t>|<cwith|1|1|4|4|cell-tsep|0.2em>|<table|<row|<\cell>
            \;
          </cell>|<\cell>
            <image|img/egunov2015-fig7.jpg|0.3par|||>
          </cell>|<\cell>
            \;
          </cell>|<\cell>
            <image|img/mansfield1962-fig1.jpg|0.3par|||>
          </cell>|<\cell>
            \;
          </cell>>|<row|<\cell>
            \;
          </cell>|<\cell>
            <\tiny>
              Maximum and minimum curvatures of two square bilayer films with
              layers in each of approximately equal thickness.

              Open / filled triangles: <math|h = 0.8 mm> / <math|1.3 mm>

              <htab|5mm><hlink|Egunov et al.
              2015|https://doi.org/10.1039/C5SM01139F>
            </tiny>
          </cell>|<\cell>
            \;
          </cell>|<\cell>
            <\tiny>
              Variation of principal curvatures with temperature gradient
              through thickness for a lenticular disk.

              \;

              <htab|5mm><hlink|Mansfield 1962|https://doi.org/10.1098/rspa.1962.0143>
            </tiny>
          </cell>|<\cell>
            \;
          </cell>>>>
        </wide-tabular>
      </overlay-other|>
    </overlays>
  </hidden>|<\hidden>
    <tit|Minimisers for <math|\<alpha\>=3>|The structure of minimisers|>

    <unroll|<\shown>
      <\render-theorem|Theorem 3.10>
        There exist <math|<around*|(|u<rsub|0>,v<rsub|0>|)>\<in\>X> and a
        unique <math|\<phi\>:<around*|[|0,\<varepsilon\>|)>\<rightarrow\>X>
        with <math|\<phi\><around*|(|0|)>=<around*|(|u<rsub|0>,v<rsub|0>|)>>,
        such that every <math|\<phi\><around*|(|\<theta\>|)>\<in\>X> is a
        critical point for <math|\<cal-I\><rsup|\<theta\>><rsub|v\<nospace\>K>>
        and viceversa.
      </render-theorem>

      \;
    </shown>|<\hidden*>
      <\render-theorem|Theorem 3.12>
        There exists <math|\<theta\><rsub|c>\<gtr\>0> such that for every
        <math|\<theta\>\<in\><around*|(|0,\<theta\><rsub|c>|)>> every
        critical point of <math|\<cal-I\><rsup|\<theta\>><rsub|v\<nospace\>K>>
        is the global minimiser.
      </render-theorem>

      \;
    </hidden*>|<\hidden*>
      <with|gr-mode|<tuple|group-edit|props>|gr-frame|<tuple|scale|0.840896cm|<tuple|0.474776gw|0.577713gh>>|gr-geometry|<tuple|geometry|0.962815par|0.257028par|center>|gr-grid|<tuple|empty>|gr-grid-old|<tuple|cartesian|<point|0|0>|1>|gr-edit-grid-aspect|<tuple|<tuple|axes|none>|<tuple|1|none>|<tuple|10|none>>|gr-edit-grid|<tuple|empty>|gr-edit-grid-old|<tuple|cartesian|<point|0|0>|1>|gr-fill-color|orange|gr-opacity|30%|gr-line-width|0.5ln|magnify|0.840896415|<graphics||<with|opacity|30%|fill-color|pastel
      yellow|line-width|0.5ln|<carc|<point|-3.5|-0.6>|<point|-0.5|-3.4>|<point|2.5|-0.6>>>|<with|opacity|30%|fill-color|orange|line-width|0.5ln|<carc|<point|0|1>|<point|1.0|0.0>|<point|0.0|-1.0>>>|<point|0|0>|<point|-0.5|-0.6>|<with|dash-style|10|<carc|<point|0|-4>|<point|-4.0|0.0>|<point|0.0|4.0>>>|<point|-0.2|-3>|<with|dash-style|10|line-width|0.5ln|<line|<point|0|0>|<point|3.82323731858297|1.17594915102419>>>|<with|dash-style|10|line-width|0.5ln|<line|<point|-0.5|-0.6>|<point|-3.28454075805271|-1.52830460091433>>>|<with|dash-style|10|line-width|0.5ln|<line|<point|0|0>|<point|-0.771000667087247|0.636834335876308>>>|<with|line-width|0.5ln|<line|<point|-0.5|-0.6>|<point|-0.2|-3.0>>>|<math-at|\<eta\>|<point|2.73555|1.18643>>|<math-at|<frac|2|3>*\<eta\>|<point|-3.09975081227676|-1.09402692485778>>|<math-at|<frac|\<eta\>|3>|<point|-0.327423997878026|0.49334906085461>>|<math-at|<wide|w|~><rsub|0>|<point|0.123710584191031|-0.313880474401376>>|<math-at|<wide|w|~><rsub|\<theta\>>|<point|-0.841645917184813|-0.289158665550999>>|<math-at|w|<point|-0.752216114155312|-3.01676881994973>>|<math-at|\<leqslant\>\<eta\>|<point|-0.260352186016669|-2.10011718878158>>>>
    </hidden*>>

    \;
  </hidden>|<\hidden>
    \;

    \;

    \;

    \;

    \;

    <\cover-title>
      Numerics
    </cover-title>

    \;
  </hidden>|<\hidden>
    <tit|Discretisation|Numerical experiments|>

    <unroll|<\shown>
      <strong|Goal:> investigate minimisers of

      <\equation*>
        \<cal-I\><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|u,v|)>=<frac|\<theta\>|2>*<big|int><rsub|\<omega\>>Q<rsub|2><around*|(|<grs>
        u+<tfrac|1|2>*\<nabla\>v\<otimes\>\<nabla\>v|)>+<frac|1|24>*<big|int><rsub|\<omega\>>Q<rsub|2><around*|(|\<nabla\><rsup|2>v-B|)>.
      </equation*>

      \;

      \;
    </shown>|<\hidden*>
      <strong|Problem:> Find minimisers of

      <\equation*>
        J<rsup|\<theta\>><around*|(|u,z|)>=<frac|\<theta\>|2>*<big|int><rsub|\<omega\>>Q<rsub|2><around*|(|<grs>u+<tfrac|1|2>*z\<otimes\>z|)>+<frac|1|24>*<big|int><rsub|\<omega\>>Q<rsub|2><around*|(|\<nabla\>z-B|)>,
      </equation*>

      with <math|B\<in\>\<bbb-R\><rsup|2\<times\>2><rsub|sym>,u,z\<in\>W<rsup|1,2><around*|(|\<omega\>;\<bbb-R\><rsup|2>|)>>
      and

      <\equation*>
        z\<in\>Z\<assign\><around*|{|\<zeta\>\<in\>W<rsup|1,2><around*|(|\<omega\>;\<bbb-R\><rsup|2>|)>:curl
        \<zeta\>=0|}>.
      </equation*>

      If <math|z\<nin\>Z>, then <math|J<rsup|\<theta\>><around*|(|u,z|)>=+\<infty\>>.
    </hidden*>>

    \;
  </hidden>|<\hidden>
    <tit|Discretisation|Numerical experiments|>

    <strong|Discrete problem: >Let <math|\<mu\><rsub|\<varepsilon\>>\<gtr\>0>.
    Compute minimisers of the discrete energy

    <\eqnarray*>
      <tformat|<table|<row|<cell|J<rsup|\<theta\>><rsub|\<varepsilon\>><around*|(|u<rsub|\<varepsilon\>>,z<rsub|\<varepsilon\>>|)>>|<cell|=>|<cell|<frac|\<theta\>|2>*<big|int><rsub|\<omega\>>Q<rsup|\<varepsilon\>><rsub|2><around*|(|<grs>u<rsub|\<varepsilon\>>+<tfrac|1|2>*z<rsub|\<varepsilon\>>\<otimes\>z<rsub|\<varepsilon\>>|)>+<frac|1|24>*<big|int><rsub|\<omega\>>Q<rsub|2><around*|(|\<nabla\>z<rsub|\<varepsilon\>>-B|)>>>|<row|<cell|>|<cell|>|<cell|<application-space|1em>+\<mu\><rsub|\<varepsilon\>>*<big|int><rsub|\<omega\>><around*|\||curl
      z<rsub|\<varepsilon\>>|\|><rsup|2>,>>>>
    </eqnarray*>

    for <math|<around*|(|u<rsub|\<varepsilon\>>,z<rsub|\<varepsilon\>>|)>\<in\>V<rsub|\<varepsilon\>><rsup|2>>,
    with

    <\equation*>
      V<rsub|\<varepsilon\>>\<assign\><around*|{|v<rsub|\<varepsilon\>>\<in\>C<around*|(|<wide|\<omega\>|\<wide-bar\>>;\<bbb-R\><rsup|2>|)>:v<rsub|\<varepsilon\>\|T>\<in\>P<rsub|1><around*|(|T|)><rsup|2><text|
      for all >T\<in\>\<cal-T\><rsub|\<varepsilon\>>|}>.
    </equation*>

    <\itemize>
      <unroll|<\shown>
        <item>Discrete projected gradient flow:
        <math|w<rsup|j+1><rsub|\<varepsilon\>>\<assign\>w<rsup|j><rsub|\<varepsilon\>>+\<alpha\><rsub|j>*\<pi\><rsub|X<rsub|u>><around*|(|d<rsub|\<varepsilon\>><rsup|j>|)>>
        with <math|d<rsub|\<varepsilon\>><rsup|j>\<in\>V<rsub|\<varepsilon\>>\<times\>V<rsub|\<varepsilon\>>>
        s.t.

        <\equation*>
          <around*|(|d<rsup|j><rsub|\<varepsilon\>>,\<xi\><rsub|\<varepsilon\>>|)>=-D\<nospace\>J<rsup|\<theta\>><rsub|\<varepsilon\>><around*|[|w<rsup|j><rsub|\<varepsilon\>>|]><around*|(|\<xi\><rsub|\<varepsilon\>>|)><text|
          for all >\<xi\><rsub|\<varepsilon\>>\<in\>V<rsub|\<varepsilon\>>\<times\>V<rsub|\<varepsilon\>>
        </equation*>
      </shown>>
    </itemize>
  </hidden>|<\hidden>
    <tit|<samp|><math|\<Gamma\>>-convergence|Numerical experiments|>

    <unroll|<\shown>
      <\render-theorem|Theorem 4.8>
        Assume <math|\<mu\><rsub|\<varepsilon\>>\<rightarrow\>\<infty\>> but
        <math|\<mu\><rsub|\<varepsilon\>>=o<around*|(|\<varepsilon\><rsup|-2>|)>>
        as <math|\<varepsilon\>\<rightarrow\>0>. Then

        <\equation*>
          J<rsup|\<theta\>><rsub|\<varepsilon\>><above|\<longrightarrow\>|\<Gamma\>>J<rsup|\<theta\>>
        </equation*>

        as <math|\<varepsilon\>\<rightarrow\>0> wrt. weak convergence in
        <math|W<rsup|1,2>>.
      </render-theorem>

      \;
    </shown>|<\hidden*>
      <\render-theorem|Theorem 4.9>
        Let <math|<around*|(|u<rsub|\<varepsilon\>>,z<rsub|\<varepsilon\>>|)><rsub|\<varepsilon\>\<gtr\>0>>
        be a sequence in <math|<around*|(|V<rsub|\<varepsilon\>>\<cap\>X<rsub|u>|)><rsup|2>>
        with bounded energy.

        Then there exist <math|u\<in\>W<rsup|1,2>,z\<in\>Z> such that
        <math|u<rsub|\<varepsilon\>>\<rightharpoonup\>u> and
        <math|z<rsub|\<varepsilon\>>\<rightharpoonup\>z>. in
        <math|W<rsup|1,2>>.
      </render-theorem>

      Recall:

      <\equation*>
        X<rsub|u>\<assign\><around*|{|u\<in\>W<rsup|1,2><around*|(|\<omega\>;\<bbb-R\><rsup|2>|)>:<big|int><rsub|\<omega\>><gra>
        u=0<text| and ><big|int><rsub|\<omega\>>u=0|}>.
      </equation*>
    </hidden*>>
  </hidden>|<\hidden>
    \;

    \;

    \;

    \;

    \;

    <\cover-title>
      Results
    </cover-title>

    \;

    \;
  </hidden>|<\hidden>
    <tit|<samp|>Recall: conjecture|Numerical experiments|>

    \;

    There exists a critical value <math|\<theta\><rsub|c>\<gtr\>0> such that
    minimisers of <math|\<cal-I\><rsup|\<theta\>><rsub|v\<nospace\>K>> are
    (roughly):

    <\with|par-left|2tab>
      <\itemize-dot>
        <item>paraboloids for <math|\<theta\>\<less\>\<theta\><rsub|c>>,

        <item>cylinders for <math|\<theta\>\<gtr\>\<theta\><rsub|c>>.
      </itemize-dot>
    </with>

    \;

    <\wide-tabular>
      <tformat|<twith|table-halign|l>|<twith|table-width|1par>|<cwith|1|1|3|3|cell-width|0.1par>|<cwith|1|1|3|3|cell-hmode|exact>|<cwith|1|-1|1|-1|cell-halign|c>|<cwith|1|-1|1|1|cell-width|0.1par>|<cwith|1|-1|1|1|cell-hmode|exact>|<cwith|1|-1|5|5|cell-width|0.1par>|<cwith|1|-1|5|5|cell-hmode|exact>|<cwith|1|-1|1|-1|cell-lsep|0px>|<cwith|1|-1|1|-1|cell-rsep|0px>|<cwith|1|-1|1|-1|cell-bsep|0px>|<cwith|1|-1|1|-1|cell-tsep|0px>|<cwith|1|-1|1|-1|cell-valign|t>|<cwith|1|1|4|4|cell-tsep|0.2em>|<table|<row|<\cell>
        \;
      </cell>|<\cell>
        <image|img/egunov2015-fig7.jpg|0.3par|||>
      </cell>|<\cell>
        \;
      </cell>|<\cell>
        <image|img/mansfield1962-fig1.jpg|0.3par|||>
      </cell>|<\cell>
        \;
      </cell>>|<row|<\cell>
        \;
      </cell>|<\cell>
        <\tiny>
          Maximum and minimum curvatures of two square bilayer films with
          layers in each of approximately equal thickness.

          Open / filled triangles: <math|h = 0.8 mm> / <math|1.3 mm>

          <htab|5mm><hlink|Egunov et al. 2015|https://doi.org/10.1039/C5SM01139F>
        </tiny>
      </cell>|<\cell>
        \;
      </cell>|<\cell>
        <\tiny>
          Variation of principal curvatures with temperature gradient through
          thickness for a lenticular disk.

          \;

          <htab|5mm><hlink|Mansfield 1962|https://doi.org/10.1098/rspa.1962.0143>
        </tiny>
      </cell>|<\cell>
        \;
      </cell>>>>
    </wide-tabular>
  </hidden>|<\hidden>
    <tit|A flat reference state|Numerical experiments|>

    <\wide-tabular>
      <tformat|<cwith|1|1|2|2|cell-valign|c>|<cwith|1|1|2|2|cell-width|0.5par>|<cwith|1|1|2|2|cell-hmode|exact>|<table|<row|<\cell>
        <image|img/circle-60x60.eps|0.5par|||>
      </cell>|<\cell>
        <math|\<sim\>7000> nodes

        No initial deformation

        <math|B\<equiv\>Id>

        Investigate principal bending strains as
        <math|\<theta\>\<uparrow\>\<infty\>>
      </cell>>>>
    </wide-tabular>
  </hidden>|<\hidden>
    <tit|A flat reference state|Numerical experiments|>

    \;

    \;

    \;

    <\wide-tabular>
      <tformat|<cwith|1|-1|1|-1|cell-halign|c>|<cwith|1|-1|1|-1|cell-valign|c>|<cwith|1|-1|1|-1|cell-hyphen|n>|<twith|table-lborder|0px>|<twith|table-rborder|0px>|<twith|table-bborder|0px>|<twith|table-tborder|0px>|<twith|table-lsep|0px>|<twith|table-rsep|0px>|<twith|table-bsep|0px>|<twith|table-tsep|0px>|<table|<row|<cell|Mean
      principal strains>|<cell|Symmetry>>|<row|<cell|<image|img/theta-strains-c47ffc3_zero_circle_proj.eps|0.4par|||>>|<cell|<image|img/theta-symmetry-c47ffc3_zero_circle_proj.eps|0.4par|||>>>>>
    </wide-tabular>

    \;
  </hidden>|<\hidden>
    <tit|A pringle|Numerical experiments|>

    <\wide-tabular>
      <tformat|<cwith|1|1|2|2|cell-valign|c>|<cwith|1|1|2|2|cell-width|0.5par>|<cwith|1|1|2|2|cell-hmode|exact>|<table|<row|<\cell>
        <image|img/circle-60x60.eps|0.5par|||>
      </cell>|<\cell>
        <math|\<sim\>7000> nodes

        Anisotropic initial deformation

        <math|B\<equiv\>Id>

        Investigate principal bending strains as
        <math|\<theta\>\<uparrow\>\<infty\>>
      </cell>>>>
    </wide-tabular>
  </hidden>|<\hidden>
    <tit|A pringle|Numerical experiments|>

    \;

    \;

    \;

    <\wide-tabular>
      <tformat|<cwith|1|-1|1|-1|cell-halign|c>|<cwith|1|-1|1|-1|cell-valign|c>|<cwith|1|-1|1|-1|cell-hyphen|n>|<twith|table-lborder|0px>|<twith|table-rborder|0px>|<twith|table-bborder|0px>|<twith|table-tborder|0px>|<twith|table-lsep|0px>|<twith|table-rsep|0px>|<twith|table-bsep|0px>|<twith|table-tsep|0px>|<table|<row|<cell|Mean
      principal strains>|<cell|Symmetry>>|<row|<cell|<image|img/theta-strains-0b94093_ani_parab_circle_proj.eps|0.5par|||>>|<cell|<image|img/theta-symmetry-0b94093_ani_parab_circle_proj.eps|0.5par|||>>>>>
    </wide-tabular>
  </hidden>|<\hidden>
    \;

    \;

    \;

    \;

    \;

    <\cover-title>
      Questions?
    </cover-title>
  </hidden>|<\hidden>
    <tit|Cheat sheet|Just in case|>

    \PThe spontaneous curvature of solid films gives rise to nontrivial
    effects such as the transition from spherical to elliptical deformation
    modes, which are characterized by the bifurcation of the spontaneous
    curvature when the internal bending moment <with|font-series|bold|or film
    plate size> reaches a critical value\Q <todo|check in numerics>
    <todo|Check triangle plates too!>

    \;

    \PLarge pre-strains in very thin layers tend to cause cylindrical shapes
    whereas smaller pre-strains in thicker layers lead to spherical caps,
    [26, 32, 14, 15, 22, 13]. To explain this observation one argues that
    locally the energy is best released if a spherical shape is assumed. If,
    however, the aspect ratio is very small, i.e., the lateral dimensions are
    very large compared to the thickness, then this leads to geometric
    incompatibilities: non-zero Gau� curvature introduces a change of the
    metric which by far has too high elastic energy. In contrast, cylindrical
    shapes do not lead to such incompatibilities.\Q

    \;

    \PSince \<gamma\> \<gtr\> \<alpha\> \<minus\> 2, the in-plane components
    are indeed much smaller than the out-of-plane component. In his sense,
    the shape is to leading order described by v only\Q
  </hidden>>
</body>

<\initial>
  <\collection>
    <associate|bar-border-color|dark cyan>
    <associate|figure-sep|<macro|>>
    <associate|footer-bar-color|white>
    <associate|footer-color|dark grey>
    <associate|ftr-border-height|0pag>
    <associate|info-flag|short>
    <associate|locus-color|#55557f>
    <associate|math-color|#55557f>
    <associate|ornament-shape|rounded>
    <associate|preamble|false>
    <associate|strong-color|black>
    <associate|tit-border-height|0.001pag>
    <associate|title-bar-color|white>
    <associate|title-color|darker grey>
    <associate|visited-color|#55557f>
  </collection>
</initial>