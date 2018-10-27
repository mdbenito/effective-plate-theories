<TeXmacs|1.99.8>

<style|<tuple|svmono|extra-math|claims|old-spacing>>

<\body>
  <\hide-preamble>
    <assign|render-enunciation|<\macro|which|body>
      <\padded*>
        <surround|<no-indent><arg|which>|<yes-indent*>|<arg|body>>
      </padded*>
    </macro>>

    <assign|render-proof|<\macro|which|body>
      <\surround|<reset-proof-env>|<htab|0.5fn|0><qed>>
        <render-enunciation|<with|font-shape|italic|<arg|which><remark-sep>>|<arg|body>>
      </surround>
    </macro>>

    <assign|proof-of|<\macro|what|body>
      <render-proof|<localize|Proof of ><arg|what>|<arg|body>>
    </macro>>

    <assign|dfn|<macro|body|<strong|<arg|body>>>>

    <assign|label-equation|<macro|lab|<with|mode|text|font-shape|right|<set-binding|<arg|lab>>(<arg|lab>)>>>

    <new-theorem|assumptions|Assumptions>

    <assign|dueto|<macro|name|<strong|<em|(<arg|name>) >> >>

    <assign|table-of-contents-text|<macro|<localize|Contents>>>

    <assign|intbar|<macro|<superpose|<big|int>|<hspace|0.32fn><math-ss|\U>>>>

    <assign|quotation|<\macro|body>
      <\padded>
        <\indent-both|<value|quote-left-indentation>|<value|quote-right-indentation>>
          <surround|<yes-indent>||<em|<arg|body>>>
        </indent-both>
      </padded>
    </macro>>

    <assign|toc-3|<value|toc-2>>

    <assign|toc-4|<value|toc-3>>

    <assign|qed|\<box\>>

    <assign|paragraph*|<macro|title|<assign|paragraph-numbered|false><assign|paragraph-prefix|<macro|>><compound|paragraph-clean><compound|paragraph-header|<arg|title>><compound|paragraph-toc|<arg|title>><strong|<compound|paragraph-title|<arg|title>:
    >>>>

    <assign|python-code|<\macro|body>
      <\small>
        <\pseudo-code>
          <python|<arg|body>>
        </pseudo-code>
      </small>
    </macro>>

    <assign|bib-list|<\macro|largest|body>
      <\with|bibitem-width|<box-info|<transform-bibitem|<arg|largest>>|w.>|render-list|<value|render-bib-list>|par-par-sep|0.5fn|bibitem-nr|0>
        <\description>
          <arg|body>
        </description>
      </with>
    </macro>>

    <assign|bibitem*|<macro|text|<render-bibitem|<transform-bibitem|<strong|<arg|text>>>><set-binding|<arg|text>>>>

    <assign|problem|<\macro|body>
      <surround|<compound|next-problem>||<compound|render-exercise|<compound|problem-numbered|<compound|problem-text>|<compound|the-problem>>|<em|<arg|body>>>>
    </macro>>
  </hide-preamble>

  <set-this-page-header|>

  \;

  \;

  \;

  \;

  \;

  \;

  <\quotation>
    \SAll models are wrong, but some are useful.\T

    \;

    <htab|5mm><small|Box, G. E. P. (1979),<next-line> <htab|5mm>\PRobustness
    in the strategy of scientific model building\Q>
  </quotation>

  \;

  <\table-of-contents|toc>
    <vspace*|1em><tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|20pt|par-first|<quote|<tmlen|-42507.2>>|par-mode|left>
        <yes-indent><with|font-series|bold|math-font-series|bold|<resize|1|||20pt|>Lower
        dimensional models in elasticity>
        <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-1>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|90327.8>>|par-first|<quote|<tmlen|-47820.6>>|par-mode|left>
        <yes-indent><resize|1.1|||22.5pt|>Elasticity, in a rush
        <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-2>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|155151>>|par-first|<quote|<tmlen|-64823.5>>|par-mode|left>
        <yes-indent><resize|1.1.1|||30.5pt|>Some remarks on the energy
        density <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-3>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|90327.8>>|par-first|<quote|<tmlen|-47820.6>>|par-mode|left>
        <yes-indent><resize|1.2|||22.5pt|>Dimension reduction
        <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-5>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|155151>>|par-first|<quote|<tmlen|-64823.5>>|par-mode|left>
        <yes-indent><resize|1.2.1|||30.5pt|>Fundamental questions for
        low-dimensional models <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-6>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|90327.8>>|par-first|<quote|<tmlen|-47820.6>>|par-mode|left>
        <yes-indent><resize|1.3|||22.5pt|>Justifying lower dimensional
        theories <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-7>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|155151>>|par-first|<quote|<tmlen|-64823.5>>|par-mode|left>
        <yes-indent><resize|1.3.1|||30.5pt|>Previous work
        <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-8>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|155151>>|par-first|<quote|<tmlen|-64823.5>>|par-mode|left>
        <yes-indent><resize|1.3.1.1|||38pt|>Linear models
        <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-9>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|155151>>|par-first|<quote|<tmlen|-64823.5>>|par-mode|left>
        <yes-indent><resize|1.3.1.2|||38pt|>Nonlinear models
        <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-10>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|155151>>|par-first|<quote|<tmlen|-64823.5>>|par-mode|left>
        <yes-indent><resize|1.3.1.3|||38pt|>Prestrained models
        <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-11>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|155151>>|par-first|<quote|<tmlen|-64823.5>>|par-mode|left>
        <yes-indent><resize|1.3.2|||30.5pt|>A remark on shell theories
        <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-13>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|90327.8>>|par-first|<quote|<tmlen|-47820.6>>|par-mode|left>
        <yes-indent><resize|1.4|||22.5pt|>Outline
        <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-14>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|90327.8>>|par-first|<quote|<tmlen|-47820.6>>|par-mode|left>
        <yes-indent><resize|1.5|||22.5pt|>Acknowledgements
        <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-15>>>>>>

    <vspace*|1em><tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|20pt|par-first|<quote|<tmlen|-42507.2>>|par-mode|left>
        <yes-indent><with|font-series|bold|math-font-series|bold|<resize|2|||20pt|>A
        hierarchy of multilayered plate models>
        <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-16>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|90327.8>>|par-first|<quote|<tmlen|-47820.6>>|par-mode|left>
        <yes-indent><resize|2.1|||22.5pt|>The setting
        <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-17>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|90327.8>>|par-first|<quote|<tmlen|-47820.6>>|par-mode|left>
        <yes-indent><resize|2.2|||22.5pt|>Main results
        <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-18>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|155151>>|par-first|<quote|<tmlen|-64823.5>>|par-mode|left>
        <yes-indent><resize|2.2.1|||30.5pt|>The limit energies for a linear
        internal mismatch <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-19>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|90327.8>>|par-first|<quote|<tmlen|-47820.6>>|par-mode|left>
        <yes-indent><resize|2.3|||22.5pt|><with|mode|math|\<Gamma\>>-convergence
        of the hierarchy <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-20>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|90327.8>>|par-first|<quote|<tmlen|-47820.6>>|par-mode|left>
        <yes-indent><resize|2.4|||22.5pt|><with|mode|math|\<Gamma\>>-convergence
        of the interpolating theory <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-21>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|90327.8>>|par-first|<quote|<tmlen|-47820.6>>|par-mode|left>
        <yes-indent><resize|2.5|||22.5pt|>Approximation and representation
        theorems <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-22>>>>>>

    <vspace*|1em><tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|20pt|par-first|<quote|<tmlen|-42507.2>>|par-mode|left>
        <yes-indent><with|font-series|bold|math-font-series|bold|<resize|3|||20pt|>Properties
        and characterisation of minimisers>
        <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-24>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|90327.8>>|par-first|<quote|<tmlen|-47820.6>>|par-mode|left>
        <yes-indent><resize|3.1|||22.5pt|>Optimal configurations in the
        linearised regimes <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-25>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|90327.8>>|par-first|<quote|<tmlen|-47820.6>>|par-mode|left>
        <yes-indent><resize|3.2|||22.5pt|>The structure of minimisers for
        <with|mode|math|\<cal-I\><rsup|\<theta\>><rsub|v\<nospace\>K>>
        <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-27>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|155151>>|par-first|<quote|<tmlen|-64823.5>>|par-mode|left>
        <yes-indent><resize|3.2.1|||30.5pt|>Existence and uniqueness for
        <with|mode|math|\<theta\>\<ll\>1>
        <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-28>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|155151>>|par-first|<quote|<tmlen|-64823.5>>|par-mode|left>
        <yes-indent><resize|3.2.2|||30.5pt|>Local minimisers are global
        <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-29>>>>>>

    <vspace*|1em><tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|20pt|par-first|<quote|<tmlen|-42507.2>>|par-mode|left>
        <yes-indent><with|font-series|bold|math-font-series|bold|<resize|4|||20pt|>Discretisation
        of the interpolating theory> <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-31>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|90327.8>>|par-first|<quote|<tmlen|-47820.6>>|par-mode|left>
        <yes-indent><resize|4.1|||22.5pt|>Discretisation
        <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-32>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|90327.8>>|par-first|<quote|<tmlen|-47820.6>>|par-mode|left>
        <yes-indent><resize|4.2|||22.5pt|><with|mode|math|\<Gamma\>>-convergence
        of the discrete energies <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-33>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|90327.8>>|par-first|<quote|<tmlen|-47820.6>>|par-mode|left>
        <yes-indent><resize|4.3|||22.5pt|>Discrete gradient flow
        <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-34>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|90327.8>>|par-first|<quote|<tmlen|-47820.6>>|par-mode|left>
        <yes-indent><resize|4.4|||22.5pt|>Experimental results
        <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-35>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|155151>>|par-first|<quote|<tmlen|-64823.5>>|par-mode|left>
        <yes-indent><resize|4.4.1|||30.5pt|>An exploration of symmetry as a
        function of <with|mode|math|\<theta\>>
        <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-39>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|90327.8>>|par-first|<quote|<tmlen|-47820.6>>|par-mode|left>
        <yes-indent><resize|4.5|||22.5pt|>Common issues with finite element
        methods for plates <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-42>>>>>>

    <vspace*|1em><tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|20pt|par-first|<quote|<tmlen|-42507.2>>|par-mode|left>
        <yes-indent><with|font-series|bold|math-font-series|bold|Appendix
        A<space|5pt>Coda: Discretization of classical beam and plate models>
        <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-44>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|90327.8>>|par-first|<quote|<tmlen|-47820.6>>|par-mode|left>
        <yes-indent><resize|A.1|||22.5pt|>Setting
        <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-45>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|90327.8>>|par-first|<quote|<tmlen|-47820.6>>|par-mode|left>
        <yes-indent><resize|A.2|||22.5pt|>Cubic Hermite elements in 2D
        <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-46>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|155151>>|par-first|<quote|<tmlen|-64823.5>>|par-mode|left>
        <yes-indent><resize|A.2.1|||30.5pt|>The reference simplex and shape
        functions <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-47>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|155151>>|par-first|<quote|<tmlen|-64823.5>>|par-mode|left>
        <yes-indent><resize|A.2.2|||30.5pt|>The local basis over a physical
        element <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-50>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|155151>>|par-first|<quote|<tmlen|-64823.5>>|par-mode|left>
        <yes-indent><resize|A.2.3|||30.5pt|>The global basis for
        <with|mode|math|V<rsub|\<varepsilon\>>>
        <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-51>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|155151>>|par-first|<quote|<tmlen|-64823.5>>|par-mode|left>
        <yes-indent><resize|A.2.4|||30.5pt|>The nodal interpolant
        <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-52>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|155151>>|par-first|<quote|<tmlen|-64823.5>>|par-mode|left>
        <yes-indent><resize|A.2.5|||30.5pt|>Imposing boundary conditions
        <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-53>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|155151>>|par-first|<quote|<tmlen|-64823.5>>|par-mode|left>
        <yes-indent><resize|A.2.6|||30.5pt|>Computing integrals
        <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-54>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|90327.8>>|par-first|<quote|<tmlen|-47820.6>>|par-mode|left>
        <yes-indent><resize|A.3|||22.5pt|>The Euler-Bernoulli beam model
        <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-55>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|155151>>|par-first|<quote|<tmlen|-64823.5>>|par-mode|left>
        <yes-indent><resize|A.3.1|||30.5pt|>Weak formulation
        <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-56>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|155151>>|par-first|<quote|<tmlen|-64823.5>>|par-mode|left>
        <yes-indent><resize|A.3.2|||30.5pt|>Clamped beam
        <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-57>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|155151>>|par-first|<quote|<tmlen|-64823.5>>|par-mode|left>
        <yes-indent><resize|A.3.3|||30.5pt|>Cantilevered beam
        <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-59>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|155151>>|par-first|<quote|<tmlen|-64823.5>>|par-mode|left>
        <yes-indent><resize|A.3.4|||30.5pt|>Simply supported beam
        <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-61>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|90327.8>>|par-first|<quote|<tmlen|-47820.6>>|par-mode|left>
        <yes-indent><resize|A.4|||22.5pt|>The biharmonic equation
        <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-63>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|90327.8>>|par-first|<quote|<tmlen|-47820.6>>|par-mode|left>
        <yes-indent><resize|A.5|||22.5pt|>Discrete Kirchhoff Triangles
        <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-67>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|90327.8>>|par-first|<quote|<tmlen|-47820.6>>|par-mode|left>
        <yes-indent><resize|A.6|||22.5pt|>Discrete gradients
        <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-68>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|155151>>|par-first|<quote|<tmlen|-64823.5>>|par-mode|left>
        <yes-indent><resize|A.6.1|||30.5pt|>Gradient of a piecewise linear
        function <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-69>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|155151>>|par-first|<quote|<tmlen|-64823.5>>|par-mode|left>
        <yes-indent><resize|A.6.2|||30.5pt|>Discrete gradient for DKT
        <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-70>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|90327.8>>|par-first|<quote|<tmlen|-47820.6>>|par-mode|left>
        <yes-indent><resize|A.7|||22.5pt|>Pure bending of a linear plate
        <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-71>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|155151>>|par-first|<quote|<tmlen|-64823.5>>|par-mode|left>
        <yes-indent><resize|A.7.1|||30.5pt|>Energy minimisation
        <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-72>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|90327.8>>|par-first|<quote|<tmlen|-47820.6>>|par-mode|left>
        <yes-indent><resize|A.8|||22.5pt|>Implementation details of Hermite
        elements <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-73>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|155151>>|par-first|<quote|<tmlen|-64823.5>>|par-mode|left>
        <yes-indent><resize|A.8.1|||30.5pt|><with|font-shape|small-caps|FIAT>
        implementation of Hermite elements
        <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-74>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|155151>>|par-first|<quote|<tmlen|-64823.5>>|par-mode|left>
        <yes-indent><resize|A.8.2|||30.5pt|>Essential boundary conditions for
        Hermite elements <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-75>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|155151>>|par-first|<quote|<tmlen|-64823.5>>|par-mode|left>
        <yes-indent><resize|A.8.3|||30.5pt|>Automatic differentiation for
        nodal interpolation <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-76>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|90327.8>>|par-first|<quote|<tmlen|-47820.6>>|par-mode|left>
        <yes-indent><resize|A.9|||22.5pt|>Implementation of DKTs in
        <with|font-shape|small-caps|FEniCS>
        <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-77>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|155151>>|par-first|<quote|<tmlen|-64823.5>>|par-mode|left>
        <yes-indent><resize|A.9.1|||30.5pt|>Discrete gradient operators
        <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-78>>>>>>

    <vspace*|1em><tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|20pt|par-first|<quote|<tmlen|-42507.2>>|par-mode|left>
        <yes-indent><with|font-series|bold|math-font-series|bold|Appendix
        B<space|5pt>Auxiliary results> <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-79>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|90327.8>>|par-first|<quote|<tmlen|-47820.6>>|par-mode|left>
        <yes-indent><resize|B.1|||22.5pt|>Some elementary matrix properties
        <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-80>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|155151>>|par-first|<quote|<tmlen|-64823.5>>|par-mode|left>
        <yes-indent><resize|B.1.1|||30.5pt|>The norm of a real matrix
        <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-81>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|155151>>|par-first|<quote|<tmlen|-64823.5>>|par-mode|left>
        <yes-indent><resize|B.1.2|||30.5pt|>Some matrix groups
        <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-82>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|155151>>|par-first|<quote|<tmlen|-64823.5>>|par-mode|left>
        <yes-indent><resize|B.1.2.1|||38pt|>A linearisation at the identity
        <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-83>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|155151>>|par-first|<quote|<tmlen|-64823.5>>|par-mode|left>
        <yes-indent><resize|B.1.2.2|||38pt|>The tangent space to
        <with|mode|math|SO<around*|(|n|)>>
        <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-84>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|90327.8>>|par-first|<quote|<tmlen|-47820.6>>|par-mode|left>
        <yes-indent><resize|B.2|||22.5pt|>On quadratic forms
        <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-85>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|90327.8>>|par-first|<quote|<tmlen|-47820.6>>|par-mode|left>
        <yes-indent><resize|B.3|||22.5pt|>On geometric rigidity and Korn's
        inequality <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-87>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|90327.8>>|par-first|<quote|<tmlen|-47820.6>>|par-mode|left>
        <yes-indent><resize|B.4|||22.5pt|>Convergence boundedly in measure
        <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-88>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|90327.8>>|par-first|<quote|<tmlen|-47820.6>>|par-mode|left>
        <yes-indent><resize|B.5|||22.5pt|><with|mode|math|\<Gamma\>>-convergence
        via maps <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-89>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|90327.8>>|par-first|<quote|<tmlen|-47820.6>>|par-mode|left>
        <yes-indent><resize|B.6|||22.5pt|>Compactness and identification of
        limiting strain <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-90>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|90327.8>>|par-first|<quote|<tmlen|-47820.6>>|par-mode|left>
        <yes-indent><resize|B.7|||22.5pt|>Derivatives galore
        <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-91>>>>>>

    <tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|<quote|<tmlen|155151>>|par-first|<quote|<tmlen|-64823.5>>|par-mode|left>
        <yes-indent><resize|B.7.1|||30.5pt|>A few computations
        <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-92>>>>>>

    <vspace*|1em><tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|20pt|par-first|<quote|<tmlen|-42507.2>>|par-mode|left>
        <yes-indent><with|font-series|bold|math-font-series|bold|Appendix
        C<space|5pt>Notation> <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-93>>>>>>

    <vspace*|1em><tformat|<tformat|<twith|table-width|1par>|<cwith|1|1|1|1|cell-hpart|1>|<cwith|1|1|1|1|cell-hyphen|t>|<cwith|1|1|2|2|cell-valign|b>|<cwith|1|1|2|2|cell-halign|r>|<cwith|1|1|2|2|cell-width|1.8em>|<cwith|1|-1|1|-1|cell-lsep|0cm>|<cwith|1|-1|1|-1|cell-rsep|0cm>|<cwith|1|1|1|1|cell-halign|L>|<table|<row|<\cell>
      <\with|par-left|20pt|par-first|<quote|<tmlen|-42507.2>>|par-mode|left>
        <yes-indent><with|font-series|bold|math-font-series|bold|References>
        <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      </with>
    </cell>|<cell|<pageref|auto-94>>>>>>
  </table-of-contents>

  <chapter|Lower dimensional models in elasticity><label|chap:lower>

  With the purpose of fixing notation and nomenclature, we begin by quickly
  reviewing some fundamental notions in elasticity.<\footnote>
    A thorough introduction to elasticity can be found in
    <cite|ciarlet_mathematical_1988>, a gentle one from the perspective of
    differential geometry by <cite|ciarlet_introduction_2005> and a deeper
    one by <cite|marsden_mathematical_1994>. For a very good exposition of
    continuum mechanics with elasticity as an application see
    <cite|temam_mathematical_2005>.
  </footnote> We then discuss dimension reduction in elasticity and its
  mathematical justification. We continue with a brief review of the
  literature using <math|\<Gamma\>>-convergence for this purpose, to conclude
  with an outline of the present work and some aknowledgements.

  <section|Elasticity, in a rush><label|sec:elasticity>

  The object of study is a three dimensional <dfn|body> identified with an
  open, bounded and Lipschitz set <math|\<Omega\>\<subset\>\<bbb-R\><rsup|3>>
  and its <dfn|deformation> <math|y:\<Omega\>\<rightarrow\>\<bbb-R\><rsup|3>>
  under external forces or boundary conditions. When deformations can be
  assumed to be very small it is more convenient to use instead
  <dfn|displacements> <math|w:\<Omega\>\<rightarrow\>\<bbb-R\><rsup|3>>,
  defined by <math|y<around*|(|x|)>=x+w<around*|(|x|)>>. Throughout we employ
  so-called <dfn|Lagrangian coordinates>, i.e. we track the deformations of
  material points wrt. the fixed domain <math|\<Omega\>>.<\footnote>
    As opposed to the Eulerian description which instead tracks locations in
    space.
  </footnote>

  Subject to external forces or boundary conditions, bodies deform. The
  fundamental assumption is that any deformation which is not a <dfn|rigid
  body motion> (the composition of a translation and a rotation) stores
  <dfn|elastic energy> into the body which can be released after the
  extraneous conditions disappear and this release will bring the body back
  to its <dfn|reference configuration> <math|\<Omega\>>, without inducing any
  permanent alteration. If this does not hold, that is, in case the
  properties of the body are changed after the forces disappear, one can have
  <dfn|viscoelastic> or <dfn|plastic> behaviour, but we will not concern
  ourselves with these at all. If the reference configuration has zero
  elastic energy, we speak of a <dfn|natural state>. The elastic energy can
  be computed as the integral over <math|\<Omega\>> of a <dfn|stored energy
  density> <math|W>, which under mild assumptions turns out to be a function
  only of the position <math|x\<in\>\<Omega\>> and the <dfn|deformation
  gradient> <math|\<nabla\>y<around*|(|x|)>>. When this is the case we speak
  of a <dfn|hyperelastic> material. The function <math|W> expresses the
  relationship between <dfn|strains> (local elongations and compressions in
  each direction) and <dfn|stresses> (internal forces induced by the
  strains). By our fundamental assumption above, <math|W> is non-negative and
  vanishes for rigid motions, or <math|W<around*|(|x,\<nabla\>y|)>=0> for all
  <math|\<nabla\>y\<in\>SO<around*|(|3|)>>.

  We model the strain by the change in metric induced by the map <math|y> in
  the body wrt. the flat metric, via the so-called <dfn|Green - St.Venant's
  tensor> <math|E<around*|(|y|)>=<frac|1|2>*<around*|(|\<nabla\><rsup|\<top\>>y*\<nabla\>y-I|)>>.
  In terms of displacements this is <math|E<around*|(|w|)>=<frac|1|2>*<around*|(|\<nabla\><rsup|\<top\>>w+\<nabla\>w+\<nabla\><rsup|\<top\>>w*\<nabla\>w|)>>.
  Now we can (re)define <dfn|rigid motion> or <dfn|rigid body movement> to be
  a deformation <math|y> such that <math|E<around*|(|y|)>=0>, i.e.
  <math|\<nabla\><rsup|\<top\>>y*\<nabla\>y=I>, since there is no change in
  the distance between deformed points. The set of all rigid motions consists
  of all maps <math|x\<mapsto\>Q*x+c> with
  <math|Q\<in\>SO<around*|(|3|)>,c\<in\>\<bbb-R\><rsup|3>>. Under the
  assumptions that displacements are \Pinfinitesimally smaller\Q than the
  characteristic dimensions of the body, <math|E> is approximated by the
  <dfn|linear strain tensor> <math|e<around*|(|w|)>=<value|grs>w=<around*|(|\<nabla\><rsup|\<top\>>w+\<nabla\>w|)>/2>
  and one speaks of <dfn|geometrically linear> elasticity.

  Assuming a smooth energy density and a small displacement gradient
  <math|<around*|\<\|\|\>|\<nabla\>w|\<\|\|\>>\<ll\>1> with <math|y=id+w>,
  one can linearise the energy around the identity

  <\eqnarray*>
    <tformat|<table|<row|<cell|W<around*|(|\<nabla\>y|)>>|<cell|=>|<cell|W<around*|(|I|)>+D
    W<around*|(|I|)><around*|[|\<nabla\>w|]>+<tfrac|1|2>*D<rsup|2>W<around*|(|I|)><around*|[|\<nabla\>w,\<nabla\>w|]>+h.o.t.>>|<row|<cell|>|<cell|\<approx\>>|<cell|<tfrac|1|2>*D<rsup|2>
    W<around*|(|I|)><around*|[|\<nabla\>w,\<nabla\>w|]>>>|<row|<cell|>|<cell|=:>|<cell|Q<rsub|3><around*|(|\<nabla\>w|)>,>>>>
  </eqnarray*>

  where we used that <math|W> vanishes on rigid motions so, in particular
  <math|W<around*|(|I|)>> and <math|D W<around*|(|I|)>> are zero, and
  <math|Q<rsub|3>> is the <dfn|quadratic form of linear elasticity>. In this
  setting we speak of <dfn|linearly elastic> materials. The form
  <math|Q<rsub|3>> vanishes exactly over the set of <dfn|linearised rigid
  motions><\footnote>
    In the setting of very small displacements, one must exclude symmetries
    (large displacements) from rigid motions, which means that the rotation
    matrices <math|Q> do not have the eigenvalue <math|-1> and the maps
    <math|I+Q> are invertible. Then we can define
    <math|R\<assign\><around*|(|I-Q|)>*<around*|(|I+Q|)><rsup|-1>> and
    recover <math|Q> with <dfn|Cayley's transform>
    <math|R\<mapsto\><around*|(|I-R|)>*<around*|(|I+R|)><rsup|-1>=Q>. This
    bijection allows the identification of matrices <math|Q> with matrices
    <math|R>, so we can focus on maps <math|x\<mapsto\>R*x+b> with
    <math|R\<in\>so<around*|(|3|)>>. Additionally, each <math|R> is
    determined by just 3 coefficients, so there exists a vector
    <math|r\<in\>\<bbb-R\><rsup|3>> such that <math|R*x+b=r\<times\>x+b>.
  </footnote>

  <\equation*>
    \<cal-R\>\<assign\><around*|{|x\<mapsto\>R*x+b:R\<in\>so<around*|(|3|)>,b\<in\>\<bbb-R\><rsup|3>|}>=<around*|{|x\<mapsto\>r\<times\>x+b:r,b\<in\>\<bbb-R\><rsup|3>|}>.
  </equation*>

  In order to define <math|Q<rsub|3>> in terms of the gradients
  <math|\<nabla\>w> one needs so-called <dfn|constitutive relations> between
  stresses and strains, which may take into account properties like
  <dfn|isotropy> (the body exhibits no \Ppreferred direction\Q along which
  responses are different) and <dfn|homogeneity> (the body has the same
  behaviour at any material point <math|x\<in\>\<Omega\>>). The symmetries
  arising in isotropic, homogeneous materials imply that <math|Q<rsub|3>> has
  the form

  <\equation*>
    Q<rsub|3><around*|(|F|)>=\<lambda\>*tr<rsup|2>
    F+2*\<mu\>*<around*|\||F|\|><rsup|2>
  </equation*>

  where <math|F=F<around*|(|\<nabla\>w|)>\<in\>\<bbb-R\><rsub|sym><rsup|3\<times\>3>>
  is a strain tensor and <math|\<lambda\>,\<mu\>> are the <dfn|Lam�
  constants> of the material.

  There are several other couples of physically meaningful magnitudes related
  to these two constants, among which we mention <dfn|Young's modulus>
  <math|E> and <dfn|Poisson's ratio> <math|\<nu\>> since we use them in the
  discretisations. <math|E> is a measure of how the body extends or contracts
  in response to tensile or compressive stresses. <math|\<nu\>> measures the
  tendency of materials to compress in directions perpendicular to the
  direction of elongation.<\footnote>
    <math|E> is defined as the quotients of stresses over strains along each
    direction, which reduces to a number for isotropic materials. Since
    strains are dimensionless, it has units of pressure <math|N/m<rsup|2>> or
    <math|Pa>, with typical values in the mega- and gigapascal range.
    <math|\<nu\>> is the quotient of transverse strain to axial strain, with
    a sign, for each direction. Again, for isotropic materials this is only a
    number. Typical values range from 0 for materials with insignificant
    transversal expansion when compressed (e.g. cork) to 0.5 for
    incompressible ones (e.g. rubber), but materials have been designed
    beyond this range (<em|auxetic metamaterials>).
  </footnote>

  <subsection|Some remarks on the energy density>

  Stored elastic energies require additional conditions to be physically
  relevant. An essential one is <dfn|frame invariance>, which expresses the
  fundamental idea that properties of physical processes should not depend on
  the observer. It is encoded as an invariance of the energy under maps in
  <math|SO<around*|(|3|)>>

  <\equation*>
    W<around*|(|F|)>=W<around*|(|R*F|)><text| for all
    >R\<in\>SO<around*|(|3|)>.
  </equation*>

  Note that frame invariance implies that <math|W> cannot be
  convex,<\footnote>
    See e.g. <cite-detail|ciarlet_mathematical_1988|Ex 3.7 and Thm 4.8-1>.
  </footnote> so that the problem of minimising the energy under, say,
  Dirichlet boundary conditions, may have no solution. This is however not an
  issue for the process of deriving limiting theories using
  <math|\<Gamma\>>-convergence because in the proofs it is only required that
  we have a \Pdiagonally infimizing sequence\Q, which is one very convenient
  feature of the method.

  A second condition common in all of continuum mechanics is that of
  <dfn|non-interpenetration> of matter, encoded as the requirement that the
  energy be infinite whenever the <em|deformation gradient> <math|F> inverts
  the orientation of a region. In order to also avoid infinite compression of
  volumes it is actually required that<\footnote>
    One family of densities satisfying this condition while retaining other
    necessary technical properties (lower semicontinuity) consists of
    <dfn|polyconvex> functions.
  </footnote>

  <\equation*>
    W<around*|(|F|)>=\<infty\><text| if >det F\<leqslant\>0<text| and
    >W<around*|(|F|)>\<rightarrow\>\<infty\><text| as >det F\<rightarrow\>0.
  </equation*>

  The simplest family of nonlinear hyperelastic models are the so-called
  <strong|Green - St.Venant> materials. In these models the strain law is not
  linearised (geometrically non-linear), so that one uses Green - St.Venant's
  tensor, but the stress-strain relations are kept linear (linearly elastic).
  For the isotropic case in particular, this means a stored energy density

  <\equation*>
    W<around*|(|\<nabla\>y|)>=\<lambda\>*tr<rsup|2>
    E*<around*|(|y|)>+2*\<mu\>*<around*|\||E<around*|(|y|)>|\|><rsup|2>.
  </equation*>

  This choice of <math|W> has the ugly property of violating
  non-interpenetration but has instead the desirable one of satisfying
  natural (from the technical point of view) <dfn|<math|p>-growth conditions>
  (for <math|p=2>):

  <\equation>
    <label|eq:p-growth><choice|<tformat|<table|<row|<cell|W<around*|(|F|)>>|<cell|\<geqslant\>>|<cell|\<alpha\>*<around*|\||F|\|><rsup|p>-\<beta\>,>>|<row|<cell|W<around*|(|F|)>>|<cell|\<leqslant\>>|<cell|C*<around*|(|1+<around*|\||F|\|><rsup|p>|)>.>>>>>
  </equation>

  These provide (pre-)compactness of minimising sequences and are essential
  in many proofs of existence so they have been assumed throughout the
  literature. However they fail to be satisfied in other very important cases
  <cite-detail|ciarlet_mathematical_1997|p. 349>.<\footnote>
    Ciarlet mentions coercivity, which is <em|not> satisfied for <math|p=2>
    by the energy density of a linearly elastic, isotropic and homogeneous
    material. <todo|In the nonlinear setting, Neohookean materials might be
    the example we need.>
  </footnote> It is therefore of interest to relax conditions
  <eqref|eq:p-growth> in some way \ <cite|dalmaso_linearized_2002>.

  Our framework essentially requires the (inhomogeneous) energy to be frame
  invariant and bounded below by the distance to
  <math|SO<around*|(|3|)>>:<\footnote>
    This lower bound also implies that <math|W<rsub|0><around*|(|t,\<cdot\>|)>>
    cannot be convex: take for instance <math|A=<matrix|<tformat|<table|<row|<cell|0>|<cell|-1>|<cell|0>>|<row|<cell|1>|<cell|0>|<cell|0>>|<row|<cell|0>|<cell|0>|<cell|1>>>>>>
    and <math|B=<matrix|<tformat|<table|<row|<cell|0>|<cell|1>|<cell|0>>|<row|<cell|-1>|<cell|0>|<cell|0>>|<row|<cell|0>|<cell|0>|<cell|1>>>>>>.
    Both are rotations but <math|\<lambda\>*A+<around*|(|1-\<lambda\>|)>*B\<nin\>SO<around*|(|3|)>>.
    By the lower bound we have <math|W<rsub|0><around*|(|t,\<lambda\>*A+<around*|(|1-\<lambda\>|)>*B|)>\<gtr\>0=\<lambda\>*W<rsub|0><around*|(|t,A|)>+<around*|(|1-\<lambda\>|)>*W<rsub|0><around*|(|t,B|)>>,
    that is: <math|W<rsub|0><around*|(|t,\<cdot\>|)>> is not
    convex.<no-page-break>

    <big-figure|<with|gr-mode|<tuple|group-edit|move>|gr-frame|<tuple|scale|1.00006cm|<tuple|0.519999gw|0.536935gh>>|gr-geometry|<tuple|geometry|0.63448par|0.243861par|center>|gr-grid|<tuple|empty>|gr-grid-old|<tuple|cartesian|<point|0|0>|1>|gr-edit-grid-aspect|<tuple|<tuple|axes|none>|<tuple|1|none>|<tuple|10|none>>|gr-edit-grid|<tuple|empty>|gr-edit-grid-old|<tuple|cartesian|<point|0|0>|1>|gr-fill-color|black|gr-line-width|0.5ln|<graphics||<carc|<point|-3|0>|<point|-2.0|1.0>|<point|-1.0|0.0>>|<with|arrow-end|\<gtr\>|<line|<point|1|-1>|<point|1.0|1.2>>>|<with|arrow-end|\<gtr\>|<line|<point|1|-1>|<point|3.2|-1.0>>>|<spline|<point|1.2014805887022|0.94984502592936>|<point|1.37741434052123|-0.708559333245138>|<point|2.05159303743881|-0.567022284561449>|<point|2.83503|-0.733710999999999>|<point|3.13506968778939|0.83316292512237>>|<with|magnify|0.642860315877864|fill-color|black|<carc|<point|2.58968548031153|-1.00178412820755>|<point|2.64106548967851|-1.00178487980308>|<point|2.60479729837076|-0.968539037770991>>>|<with|fill-color|black|<line|<point|-2.40222|0.915543>|<point|-1.06565822543894|-0.356378237705518>>>|<with|magnify|0.62845101683064|fill-color|black|<carc|<point|-2.43408866810617|0.906725243248239>|<point|-2.38386030848601|0.906724508499239>|<point|-2.41931557169484|0.939225166440659>>>|<with|magnify|0.62845101683064|fill-color|black|<carc|<point|1.50609473874157|-1.00000084837492>|<point|1.55632309836173|-1.00000158312392>|<point|1.5208678351529|-0.9675009251825>>>|<with|magnify|0.62845101683064|fill-color|black|<carc|<point|-1.0885893944303|-0.366500162680381>|<point|-1.03836103481014|-0.366500897429381>|<point|-1.07381629801897|-0.334000239487963>>>|<math-at|A|<point|-1.01541092525961|-0.53487151471658>>|<math-at|B|<point|-2.71552449169919|0.98189350849924>>|<math-at|A|<point|1.35962275547325|-1.35029807989946>>|<math-at|B|<point|2.48747567762418|-1.36696807989946>>|<math-at|+|<point|-2.19881848138104|-0.168182197301409>>|<math-at|+|<point|-3.71559|0.465193>>|<math-at|W<rsub|\|SO<around*|(|3|)>>\<equiv\>0|<point|-3.88226034459951|-1.38493713406971>>|<math-at|W<rsub|0>|<point|0.551359166346981|0.998561272372511>>|<with|fill-color|black|line-width|0.5ln|<line|<point|-3.23460546332429|-1.08861366492493>|<point|-2.91553674184801|-0.734886566571863>>>>>|Non
    convexity of <math|W<rsub|0><around*|(|t,\<cdot\>|)>>.>
  </footnote>

  <\equation*>
    W<around*|(|x<rsub|3>,F|)>\<geqslant\>C*dist<rsup|2>
    <around*|(|F,SO<around*|(|3|)>|)>,
  </equation*>

  plus some other technical conditions related to the fact that <math|W>
  depends on the third spatial component. This places us in the non-convex
  setting, but with the potential to model physically relevant constraints
  like e.g. non-interpenetration.<\footnote>
    <todo|Can our plates model small slope + large global deformations?
    Otherwise non-interpenetration might be irrelevant. Also: what would it
    mean for a minimiser to be a cylinder if we had small deformations?>.
  </footnote>

  <section|Dimension reduction>

  Three-dimensional, non linearly elastic bodies under particular boundary
  conditions can be governed by complicated equations with no known analytic
  solutions. It is therefore fortunate that many physical applications
  exhibit a particularly simple structure, with one or two of the dimensions
  of the domain being relatively much larger than the other, or where the
  internal characteristics of the bodies (isotropy, orthotropy, ...) or the
  loads they are subjected to (planar, compressive, ...) are such that
  kinematical and structural assumptions can be made which greatly simplify
  the problem without sacrificing too much accuracy. This reduced complexity
  can be translated to the equations, providing both ease of
  <em|interpretation> and <em|computation>: often, applications require not
  exact models, but <em|effective> ones, in the sense that they allow
  predicting how materials and structures behave under load, within
  acceptable error margins, with as little computation as possible and with a
  reasonable understanding of what failure modes can be and why. For
  centuries analytically simple models were employed, for which analytic
  (approximate) solutions could be computed. Nowadays, even with vast
  computing resources available (by today's standards anyway), many problems
  remain technically unmanageable if their dimension is not
  reduced.<\footnote>
    <todo|note to self>Think e.g. of fully three dimensional multiscale
    problems in CFD or electromagnetics which are need to be tackled with
    sophisticated multiresolution (wavelet) / multigrid methods.
  </footnote> Examples of two dimensional models in elasticity are
  <em|plates> and <em|shells>, whereas <em|ribbons> and <em|rods> are typical
  one-dimensional models.

  Given a true (physical, three dimensional) problem, the goal is to design a
  model, or <dfn|approximate problem> in a one- or two-dimensional setting,
  which within some parameter range and given accuracy approximates the
  original problem in the sense that any approximate solution retains the
  characteristics of the true one which are relevant to the application.

  An important mathematical feature of dimension reduction is that questions
  like existence and regularity, or characterisations of minimal energy
  configurations are often possible in situations in which the three
  dimensional counterparts have proven to be intractable. Take for instance
  nonlinearly elastic, clamped, St-Venant - Kirchhoff materials: because of
  the lack of convexity, minimisers are not known to exist in the general
  case, whereas in the 2D limit of e.g. elastic membranes, existence can be
  shown. A related difficulty is the derivation of sufficient conditions for
  minimisers to fulfill the Euler-Lagrange equations, again often easier in
  2D than in 3D.<\footnote>
    <todo|One alleged reason behind this phenomenon is that lower dimensional
    models typically exhibit non-linearities in lower order terms (they are
    <em|semi-linear>), whereas 3D models do in higher order ones
    (<em|quasi-linear>)>.
  </footnote>

  There are of course drawbacks to lower dimensional models. Obviously they
  provide only approximations to the real problems and there are generally no
  rigorous estimates of the error made, nor rigorous procedures to assess
  their validity in specific applications. Also numerical methods, which in
  principle greatly benefit from the reduced number of degrees of freedom,
  need to be adapted to avoid issues like <em|shear> and <em|membrane
  locking> or lack of convergence due to bogus boundary conditions or
  singularities in the solutions. We briefly discuss some of these in Section
  <reference|sec:fem-common-issues>.

  <subsection|Fundamental questions for low-dimensional models>

  From the standpoint of applications, the first question to address is that
  of designing the right model for any given problem, i.e. of choosing the
  right set of equations and boundary conditions for some set of loadings on
  an elastic object of given properties. This is of course a problem
  pervasive to all of mathematical modeling, but it is certainly acute for
  plate theories, where choices abound and application domains have to be
  determined with complicated heuristics: <em|how thin is this plate>,
  <em|what kinds of loads is it subjected to>, <em|what are the maximal
  deformations expected>, <em|can we assume that the strain-stress law is
  linear>, etc.<\footnote>
    Furthermore, even when the models are assumed given and one must only
    choose, many of the same questions arise, for instance if determining the
    validity of linear elastic approximations (as opposed to nonlinear or
    elastoplastic). For just one example of this in the context of linearly
    elastic plate theories, see <cite|arnold_range_2002>.
  </footnote>

  There are essentially two methods to arrive at lower dimensional theories.
  At the core of both classical and current engineering approaches is the
  technique of making principled a priori kinematical assumptions defining
  the structure of admissible displacement and stress fields. Through great
  physical intuition, theories like e.g. Bernoulli and Timoshenko beams,
  (linear / nonlinear) Kirchhoff-Love, Reissner and Midlin and von K�rm�n
  plate theories were developed and have been in use for over a century.

  The other approach, perhaps more natural from a mathematician's point of
  view is to derive the theories from the classical equations of continuum
  mechanics. Within this mindset two classical techniqes for plates have been
  used <cite|ciarlet_mathematical_1997>:

  <\itemize-dot>
    <item>Direct estimation of the difference between 3D solutions and some
    given 2D solution by means of embeddings or restrictions. This was done
    in the context of linear elasticity around the 1950-1970s.

    <item>Formal asymptotic method: starting from an Ansatz based on physical
    intuition or existing theories in engineering, a (formal) series
    expansion of 3D displacements in terms of the (dimensionless) thickness
    of the plate <math|h> is made. Higher order terms are discarded and
    <math|h> is sent to <math|0>. Then convergence of the \Pleading term of
    the expansion\Q <math|u<rsub|h>\<rightarrow\>u> is proved.
  </itemize-dot>

  An obvious mathematical question is that of rigorous justification of
  models obtained in such ways from first principles. Typically this means
  starting with the most general variational principle possible (minimisation
  of the stored energy density of a general hyperelastic material under
  physically realistic conditions) and arriving at the lower dimensional
  theories by some notion of variational convergence.<\footnote>
    Note that this considers the classical equations of continuum mechanics
    as first principle. Another, perhaps more \Pfundamental\Q, approach is to
    descend to atomic interactions and their structural arrangements under
    given potentials. From this discrete setting limits are computed which
    directly lead to many continuous theories. For a linear example see
    <cite|schmidt_derivation_2009>.
  </footnote> This is the path followed in the recent literature and here as
  well.

  <section|Justifying lower dimensional theories>

  At a high level, the task can be expressed as follows:

  <\named-algorithm|(big picture)>
    Given an approximate, lower dimensional problem <math|P<rsub|0>>
    construct a sequence of problems <math|<around*|(|P<rsub|h>|)><rsub|h\<rightarrow\>0>>,
    converging to <math|P<rsub|0>>, such that the solutions <math|u<rsub|h>>
    of <math|P<rsub|h>> converge to the solution <math|u<rsub|0>> of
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
  <math|u<rsub|h>> to the miminiser <math|u<rsub|0>>. Note however that, if
  <math|P<rsub|0>> is an approximation to some \Preal\Q problem
  <math|P<rsub|r>>, this method does not provide any fine estimates on the
  proximity of <math|u<rsub|0>> to <math|u<rsub|r>> (or of <math|P<rsub|0>>
  to <math|P<rsub|r>> for that matter).<\footnote>
    Other than the following \Ptrivial\Q one: if the real problem
    <math|P<rsub|r>> is included in the sequence
    <math|<around*|(|P<rsub|h>|)><rsub|h\<rightarrow\>0>>, \ i.e.
    <math|r=h<rsup|<around*|(|r|)>>> for some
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

  We now set some basic nomenclature and notation and review relevant prior
  art and how it relates to our contributions. The literature on the
  derivation of effective theories via <math|\<Gamma\>>-convergence is vast,
  so we will focus on a few cornerstone papers related to plate theories,
  while briefly mentioniong related ones.

  <subsection|Previous work><label|sec:previous-work>

  <\footnote>
    The following two paragraphs follow �20.2 of the course \PAdvanced Finite
    Element Methods for solids, plates and shells\Q
  </footnote>A <dfn|plate> is a three-dimensional elastic body with two
  special geometric features: <dfn|flatness> (the middle layer of the body is
  a plane) and <dfn|thinness> (one of its dimensions is \Pmuch smaller\Q than
  the other two).<\footnote>
    But not too much: extremely thin materials, like fabrics, are not
    modelled by the thin plate models.
  </footnote> Because these features are pervasive in engineering (e.g. in
  roofs, ship decks and bridges to cite a few applications), it is of great
  practical interest to learn how these bodies behave under different types
  of loads and conditions.<\footnote>
    \ As already mentioned, in this work we focus on the elastic regime for
    multilayered plates, leaving aside plastic, viscoelastic or any other
    effects.
  </footnote>

  If external loads act exclusively on the midplane, one talks of <dfn|plane
  stress>: the stresses and strains remain planar and are uniformly
  distributed. When the strain / stress relation remains linear under the
  loads considered, so called <dfn|membrane models> are applicable. If
  however, loads are transversal to the midplane, in particular normal to it,
  the strains and stresses cease to be uniform across the midplane and so
  called <dfn|bending phenomena> become relevant. The resulting bending can
  occur without extension, i.e. no stretching or contraction of the midplane
  (<dfn|pure bending>) or with it (<dfn|membrane bending> or <dfn|shell-like>
  behaviour). An inmediate step further is to consider both in-plane and
  out-of-plane loads, leading to mixed membrane and bending behaviour,
  present e.g. in von K�rm�n models, which we will focus upon in the coming
  chapters.

  A domain <math|\<Omega\><rsub|h>=\<omega\>\<times\><around*|(|-h/2,h/2|)>\<subset\>\<bbb-R\><rsup|3>>,
  the <dfn|physical plate>, is identified with a hyperelastic body of height
  <math|h> \Pmuch smaller\Q than the lengths of the sides of
  <math|\<omega\>>.<\footnote>
    Typical values here are <math|h=10<rsup|-2>> or <math|h=10<rsup|-3>>,
    depending on the application.
  </footnote> The plane domain <math|\<omega\>\<times\><around*|{|0|}>\<subset\>\<bbb-R\><rsup|2>>
  constitutes the <dfn|mid-layer> of the plate. In order to avoid working on
  a changing domain, a rescaling <math|x<rsub|3>=z<rsub|3>/h> is performed to
  obtain a fixed <math|\<Omega\><rsub|1>>. We set
  <math|z<rsub|h><around*|(|x<rsub|1>,x<rsub|2>,x<rsub|3>|)>=<around*|(|x<rsub|1>,x<rsub|2>,h*x<rsub|3>|)>>
  and we consider instead of a deformation
  <math|<wide|y|~>:\<Omega\><rsub|h>\<rightarrow\>\<bbb-R\><rsup|3>>, the
  <dfn|rescaled> one <math|y<rsub|h>:\<Omega\><rsub|1>\<rightarrow\>\<bbb-R\><rsup|3>,y<rsub|h><around*|(|x|)>=<wide|y|~><around*|(|z<rsub|h><around*|(|x|)>|)>>.
  We assume that the body has a (possibly non-homogeneous) stored energy
  density <math|W> (precise conditions on <math|W> will be specified later)
  and total <strong|elastic energy> given by
  <math|E<rsub|h><around*|(|<wide|y|~>|)>=<big|int><rsub|\<Omega\><rsub|h>>W<around*|(|z,\<nabla\><wide|y|~><around*|(|z|)>|)>*\<mathd\>z>.
  We define the \ <dfn|energy per unit volume> as
  <math|J<rsub|h>=<frac|1|h>*E<rsub|h>>, which after a change of variables
  can be seen to be

  <\equation*>
    J<rsub|h><around*|(|y|)>=<big|int><rsub|\<Omega\><rsub|1>>W<around*|(|x,\<nabla\><rsub|h>y|)>*\<mathd\>x,
  </equation*>

  where <math|\<nabla\><rsub|h>=<around*|(|\<partial\><rsub|1>,\<partial\><rsub|2>,\<partial\><rsub|3>/h|)>>.<\footnote>
    One computes first <math|\<nabla\><rsub|x>y<rsub|h><around*|(|x|)>=\<nabla\><rsub|z><wide|y|~><around*|(|z<rsub|h><around*|(|x|)>|)>*\<nabla\><rsub|x>z<rsub|h><around*|(|x|)>>
    and rearranges to obtain <math|\<nabla\><rsub|z><wide|y|~><around*|(|z<rsub|h><around*|(|x|)>|)>=\<nabla\><rsub|x>
    y<rsub|h><around*|(|x|)>*<around*|(|\<nabla\><rsub|x>
    z<rsub|h><around*|(|x|)>|)><rsup|-1>=<around*|(|\<partial\><rsub|1>,\<partial\><rsub|2>,h<rsup|-1>*\<partial\><rsub|3>|)>
    y<rsub|h><around*|(|x|)>=\<nabla\><rsub|h>y<around*|(|x|)>>. Then
    <math|E<rsub|h><around*|(|<wide|y|~>|)>=<big|int><rsub|\<Omega\><rsub|h>>W<around*|(|z<rsub|h><around*|(|x|)>,\<nabla\><rsub|z><wide|y|~><around*|(|z<rsub|h><around*|(|x|)>|)>|)>*<around*|\||J
    z<rsub|h><around*|(|x|)>|\|>*\<mathd\>x=h*<big|int><rsub|\<Omega\><rsub|1>>W<around*|(|x,\<nabla\><rsub|h>y<rsub|h><around*|(|x|)>|)>*\<mathd\>x=h*J<rsub|h><around*|(|y<rsub|h>|)>>.
  </footnote> We are interested in minimal energy deformations for
  <math|J<rsub|h>> and their properties. The goal is to recover a lower
  dimensional functional in the <math|\<Gamma\>>-limit
  <math|h\<rightarrow\>0> whose minimisers solve the equations of known or
  novel models. We will not be considering body forces for simplicity.

  <subsubsection|Linear models>

  One of the first papers to apply <math|\<Gamma\>>-convergence to limit
  theories in linear elasticity was <cite|acerbi_thin_1988>, where the
  authors obtain theories for linearly elastic plates embedded in elastic
  bodies under a range of scalings of the plate's energy. However, because
  they assume convex stored energy densities (and therefore not frame
  indifferent) and consider energies particular to the embedding problem with
  an additional term for the surrounding body, they do not recover the
  classical Kirchhoff-Love limits nor strong convergence of solutions
  <cite-detail|ciarlet_mathematical_1997|�1.11>.

  Some of those issues were addressed later in
  <cite|anzellotti_dimension_1994>. Jumping to more recent results in the
  linearly elastic field, we find e.g. justifications of Timoshenko's beam
  theory <cite|falach_justification_2015>, of Reissner-Mindling plates
  <cite|paroni_justification_2007> and of some polymer gel models
  <cite|paroni_linear_2017>.

  Finally, although not an example of lower dimensional theory,
  <cite|dalmaso_linearized_2002> is interesting for obtaining 3D linear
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
    J<rsup|\<beta\>><rsub|h><around*|(|y|)>=<frac|1|h<rsup|\<beta\>>>*<big|int><rsub|\<Omega\><rsub|1>>W<around*|(|\<nabla\><rsub|h>
    y|)>.
  </equation*>

  <paragraph*|<math|\<beta\>=0>><cite|ledret_nonlinear_1995> is the first
  derivation of a nonlinear plate theory, inspired on the work in
  <cite|acerbi_variational_1991>: a <dfn|large deformation>,<\footnote>
    After de-scaling deformations are <math|\<cal-O\><around*|(|1|)>>.
  </footnote> <dfn|frame-indifferent>,<\footnote>
    Note that, as we do later, they define frame indifference as the property
    that for every <math|F>, <math|W<around*|(|R*F|)>=W<around*|(|F|)>> holds
    for all <math|R\<in\>SO<around*|(|3|)>>, the group of real orthogonal
    matrices with positive determinant. We do not allow for the weaker
    condition <math|R\<in\>O<around*|(|3|)>>, since models invariant under
    this group violate the lower bound <math|W<around*|(|F|)>\<geqslant\>C*dist<rsup|2><around*|(|F,SO<around*|(|3|)>|)>>
    (take <math|F=-I>).
  </footnote> <dfn|non-linear membrane theory>, whose characteristic property
  is that \Pnonlinear membranes offer no resistance to crumpling\Q. This is
  proved by characterising a subset of deformations corresponding to
  crumpling in the kernel of the limit stored energy function.

  <paragraph*|<math|\<beta\>\<in\><around*|(|0,1|)>>>This is the so-called
  <dfn|constrained membrane> regime, analysed in detail in
  <cite|conti_lowenergy_2004>.

  <paragraph*|<math|\<beta\>\<in\><around*|[|1,2|)>>>To the best of our
  knowledge, this regime remains not very well explored, except under certain
  kinds of boundary conditions or assumed admissible deformations, exactly as
  already stated in <cite|friesecke_hierarchy_2006> back in 2006. For
  instance <math|\<beta\>=1> is the scaling for thin sheets under compressive
  Dirichlet conditions <cite|belgacem_energy_2002>. Following some
  investigation in the physics literature of characteristic modes of
  <dfn|crumpling> (concentration of energy at singular regions due to the
  confinement of elastic sheets to small domains),
  <cite|conti_confining_2008> find the <math|\<Gamma\>>-limit for
  <math|\<beta\>\<in\><around*|(|0,5/3|)>> under confinement to be trivial
  using approximations by piecewise affine, isometric maps (modeling folding,
  hence \Porigami\Q). For the limiting case <math|\<beta\>=5/3> which is
  conjectured to be the proper scaling for crumpling under confinement, they
  prove an upper bound as well as a lower bound, albeit the latter for
  specific maps.

  <paragraph*|<math|\<beta\>=2>><cite|friesecke_theorem_2002> prove the
  fundamental <strong|geometric rigidity> estimate which carries Korn's
  inequality to the nonlinear setting and utilize it to obtain the non-linear
  Kirchhoff theory of pure bending under an isometry constraint. See Appendix
  <reference|sec:geometric-rigidity-korn> for the details. This estimate is
  at the core of most of the later developments in this area.

  <paragraph*|<math|\<beta\>\<in\><around*|[|2,\<infty\>|)>>>In their seminal
  paper <cite|friesecke_hierarchy_2006>, the authors exploit the quantitative
  geometric rigidity estimate of <cite|friesecke_theorem_2002> in a
  systematic investigation of limits for the whole range of scalings
  <math|\<beta\>\<in\><around*|[|2,\<infty\>|)>>, deriving to the first
  <strong|hierarchy> of limit models. They also provide a thorough (albeit
  succinct) overview of the state of the art around 2006. The lecture
  <cite-detail|dacorogna_vectorvalued_2017|Chapter 2> by M�ller, provides a
  nice waltkthrough of this paper, as well as abundant references and open
  problems, updated to 2017.

  <subsubsection|Prestrained models>

  The focus in this thesis is on materials whose reference configuration is
  subjected to stresses (one speaks of <dfn|prestrained> or <dfn|prestressed>
  bodies) and whose energy density exhibits a dependence on the out-of-plane
  direction (modeling <dfn|multilayered> plates). Examples of these
  situations are heated materials, crystallisations on top of a substrate and
  multilayered plates. Some of the previous work, again sorted by scaling
  regime follows:

  <paragraph*|<math|\<beta\>=2>>The study of prestrained plates in this
  regime begins in <cite|schmidt_minimal_2007> using the techniques in
  <cite|friesecke_hierarchy_2006|pakzad_sobolev_2004>. The essential Ans�tze
  are that the stored energies are given either as

  <\equation*>
    W<around*|(|x<rsub|3>,F|)>=W<rsub|0><around*|(|a<rsub|0><around*|(|x<rsub|3>|)><rsup|-1>*F|)>
  </equation*>

  or as

  <\equation*>
    W<around*|(|x<rsub|3>,F|)>=W<rsub|0><around*|(|<around*|(|1+h<rsup|\<alpha\>>*f<around*|(|x<rsub|3>/h|)>|)><rsup|-1>*F|)>
  </equation*>

  with <math|\<alpha\>=1> (the full range <math|\<alpha\>\<gtr\>0> with
  adequate energy scalings is partially studied in
  <cite|vestner_effective_2012>), which can be thought to model respectively
  thermal stress on a single material and stresses in multilayered films due
  to mismatching energy wells but homogeneously changing elastic constants:
  notice that the second energy is minimal whenever
  <math|F\<in\><around*|(|1+h<rsup|\<alpha\>>*f<around*|(|x<rsub|3>|)>|)>*SO<around*|(|3|)>>
  and <math|W<rsub|0>> does not depend on the out-of-plane coordinate so that
  the elastic constants only experience first order changes (the energy well
  <math|SO<around*|(|3|)>> is shifted by vanishing perturbations of the
  identity). Because of this, the model does not allow for different
  materials stacked on top of one another, since that requires abrupt changes
  to the energy wells. One can see how minimisers are modified in the
  <math|\<Gamma\>>-limit

  <\equation*>
    I<rsup|0><around*|(|y|)>\<equallim\><with|math-font|Bbb|1><rsub|\<cal-A\>><around*|(|y|)>*<frac|1|24>*<big|int><rsub|S>Q<rsub|2><around*|(|II-a<rsub|1>*Id|)>-a<rsub|2>*\<mathd\>x,<space|1em><with|math-font|Bbb|1><rsub|\<cal-A\>><around*|(|y|)>=<choice|<tformat|<table|<row|<cell|1,>|<cell|y\<in\>\<cal-A\>,>>|<row|<cell|\<infty\>,>|<cell|<text|else>,>>>>>
  </equation*>

  where <math|a<rsub|1>=a<rsub|1><around*|(|f|)>,a<rsub|2>=a<rsub|2><around*|(|f|)>>
  can be explicitly computed. This is a \Pspherical\Q or isotropic
  perturbation of the shape tensor <math|II> (the second fundamental form of
  <math|y>) in the bending energy <math|<big|int>Q<rsub|2><around*|(|II|)>>,
  which is determined by the <math|x<rsub|3>> dependency in the argument of
  <math|W<rsub|0>>.

  One application is modeling stationary heating of a single material from
  below using a monotone <math|f>. The top layer would have a smaller factor
  inducing it to contract, while the lower layer would tend to expand (both
  with a scaling of <math|h<rsup|\<alpha\>>>). This would induce a curving of
  the material into a slightly U-shaped figure.

  <big-figure|<with|gr-mode|<tuple|group-edit|move>|gr-frame|<tuple|scale|1.00002cm|<tuple|53111tmpt|130624tmpt>>|gr-geometry|<tuple|geometry|0.540428par|0.390322par|center>|gr-grid|<tuple|empty>|gr-grid-old|<tuple|cartesian|<point|0|0>|1>|gr-edit-grid-aspect|<tuple|<tuple|axes|none>|<tuple|1|none>|<tuple|10|none>>|gr-edit-grid|<tuple|empty>|gr-edit-grid-old|<tuple|cartesian|<point|0|0>|1>|gr-transformation|<tuple|<tuple|1.0|0.0|0.0|0.0>|<tuple|0.0|0.980066577841242|-0.198669330795061|0.0>|<tuple|0.0|0.198669330795061|0.980066577841242|0.0>|<tuple|0.0|0.0|0.0|1.0>>|gr-arrow-end|\<gtr\>|gr-line-width|0.5ln|<graphics||<with|arrow-end|\<gtr\>|<line|<point|4.7|0.6>|<point|4.0|0.6>>>|<with|arrow-end|\<gtr\>|<line|<point|0.3|0.6>|<point|1.0|0.6>>>|<with|arrow-end|\<gtr\>|<line|<point|1|-0.7>|<point|0.3|-0.7>>>|<with|arrow-end|\<gtr\>|<line|<point|4|-0.7>|<point|4.7|-0.7>>>|<line|<point|-0.1|0>|<point|0.1|0.0>>|<math-at|0|<point|-0.36273|-0.12161>>|<math-at|<frac*|-h|2>|<point|-0.7908353571842|-1.1187620127991>>|<math-at|<frac*|h|2>|<point|-0.558426986557584|0.88547784774618>>|<math-at|x<rsub|3>|<point|0.10562299907395|2.05530376372536>>|<cline|<point|0|1>|<point|0.0|-1.0>|<point|5.0|-1.0>|<point|5.0|1.0>>|<with|dash-style|10|<line|<point|0|-2>|<point|0.0|-1.0>>>|<with|arrow-end|\<gtr\>|dash-style|10|<line|<point|0|1>|<point|0.0|2.0>>>|<math-at|\<Omega\>|<point|2.45749|-0.150034>>|<math-at|\<sim\>h<rsup|\<alpha\>>|<point|4.45771711954095|1.70732687210821>>|<with|arrow-end|\<gtr\>|dash-style|10|line-width|0.5ln|<spline|<point|4.32965|1.57927>|<point|4.23547698973095|1.26282803895954>|<point|4.27874268924024|0.6>>>|<with|arrow-end|\<gtr\>|dash-style|10|line-width|0.5ln|<spline|<point|4.32965|1.57927>|<point|3.71160683280142|0.135713458899013>|<point|4.29529302443778|-0.7>>>|<with|arrow-end|\<gtr\>|line-width|0.5ln|<spline|<point|1|-2>|<point|0.9|-1.8>|<point|1.1|-1.4>|<point|1.0|-1.1>>>|<with|arrow-end|\<gtr\>|line-width|0.5ln|<spline|<point|2.0|-2.0>|<point|1.9|-1.8>|<point|2.1|-1.4>|<point|2.0|-1.1>>>|<with|arrow-end|\<gtr\>|line-width|0.5ln|<spline|<point|3.0|-2.0>|<point|2.9|-1.8>|<point|3.1|-1.4>|<point|3.0|-1.1>>>|<with|arrow-end|\<gtr\>|line-width|0.5ln|<spline|<point|4.0|-2.0>|<point|3.9|-1.8>|<point|4.1|-1.4>|<point|4.0|-1.1>>>>>|<label|fig:thermal-stress>Thermal
  stresses (decreasing <math|f<around*|(|x<rsub|3>|)>>) induce displacements
  of order <math|\<cal-O\><around*|(|h<rsup|\<alpha\>>|)>>.>

  In this situation the ground state <math|y<around*|(|x|)>=x> has
  non-vanishing energy and <math|\<nabla\>y=Id,II<around*|(|y|)>=0
  \<Rightarrow\><around*|(|\<ldots\>|)>\<Rightarrow\>
  Q<rsub|2><around*|(|II-a<rsub|1>*Id|)>-a<rsub|2>\<neq\>0>.

  <cite|schmidt_plate_2007> is a natural continuation of this work, with
  stored energy densities depending on the out-of-plane coordinate
  <math|W<around*|(|x<rsub|3>,F|)>=W<around*|(|x<rsub|3>,F*<around*|(|I+h*B<rsup|h><around*|(|x<rsub|3>|)>|)>|)>>,
  thus enabling models of heterogeneous multilayered materials. This is the
  approach we follow in Chapter <reference|chap:hierarchy>, although we later
  leave the heterogeneous setting.

  <paragraph*|<math|\<beta\>=4>>Very closely related to our work in an
  interpolating theory (see Chapter <reference|chap:hierarchy>),
  <cite|lewicka_fopplvon_2011> derive the von K�rm�n equations for
  prestressed plates. They assume the domains <math|\<Omega\><rsub|h>> to
  \Pundergo a growth process\Q, described by a smooth tensor <math|a<rsub|h>>
  with <math|det a<rsub|h><around*|(|x|)>\<gtr\>0>. This tensor is postulated
  to be one of the factors in a multiplicative decomposition of the
  deformation gradient: <math|\<nabla\>y=F*a<rsub|h>> and to have the
  decomposition <math|a<rsub|h><around*|(|x<rprime|'>,x<rsub|3>|)>=Id+h<rsup|2>*\<epsilon\><rsub|g><around*|(|x<rprime|'>|)>+h*x<rsub|3>*\<kappa\><rsub|g><around*|(|x<rprime|'>|)>>,
  with the scalings relevant for the von K�rm�n regime: <math|h<rsup|2>> for
  in-plane and <math|h> for out-of-plane displacements. The stored energy
  density <math|W<around*|(|\<cdot\>|)>> is then taken to depend only on
  <math|F=\<nabla\>y*<around*|(|a<rsub|h>|)><rsup|-1>>. Note that this
  generalizes our setting in the case <math|\<alpha\>=3,\<beta\>=4> for a
  particular form of dependence on <math|x<rsub|3>> since we take
  <math|F=\<nabla\>y*Z<rsup|h>>, with <math|Z<rsup|h>=I+h<rsup|\<alpha\>-1>*B<rsup|h><around*|(|x<rsub|3>|)>>,
  <math|<around*|\<\|\|\>|B<rsup|h>|\<\|\|\>><rsub|\<infty\>>\<leqslant\>C>
  and for <math|h> small enough there exists
  <math|a<rsub|h>\<assign\><around*|(|Z<rsup|h>|)><rsup|-1>>. Considering a
  more general dependence on <math|x<rsub|3>> introduces additional technical
  difficulties, as will be seen below.

  <subsection|A remark on shell theories>

  Although we will always work with flat reference configurations, it is
  noteworthy that the prestressed reference state that we consider, which is
  due to an energy well for the stored energy density which shifts with the
  out-of-plane coordinate, can be considered in the framework of
  non-euclidean reference metrics for <dfn|shells>.

  Shell models assume a reference state with curved geometry. They have
  attracted enormous attention and as a matter of fact, most of the program
  described above has been carried through for them as well. A complete
  reference in the spirit of <cite|friesecke_hierarchy_2006>, is
  <cite|lewicka_infinite_2009>, which gathers known results for
  <math|\<beta\>\<geqslant\>2>. Closer to our interpolating theory,
  <cite|lewicka_models_2014> continue the work in
  <cite|lewicka_fopplvon_2011> that we mentioned above and obtain a family of
  theories for residually strained thin shells parametrized by an additional
  \Pshallowness parameter\Q also in the von K�rm�n regime.

  <section|Outline>

  In Chapter <reference|chap:hierarchy> we present the main contribution of
  this thesis, which is an extension of <cite|schmidt_plate_2007> to the
  whole hierarchy of models for <math|\<beta\>\<geqslant\>2>, \ built upon
  the core results in <cite|friesecke_hierarchy_2006>. There we also prove
  the existence of an intermediate von K�rm�n regime at <math|\<beta\>=4>
  parametrised by a scalar <math|\<theta\>\<geqslant\>0> interpolating the
  neighbouring ones <math|\<beta\>\<less\>4> (linearised Kirchhoff) and
  <math|\<beta\>\<gtr\>4> (linearised von K�rm�n). In the simplest case of
  <math|x<rsub|3>>-independent stored energy density and linear internal
  mismatch, the functional obtained is (see Appendix <reference|app:notation>
  for notation)

  <equation-lab|<label|eq:intro:interpolating-functional>\<cal-I\><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|u,v|)>=<frac|\<theta\>|2>*<big|int><rsub|\<omega\>>Q<rsub|2><around|(|<grs>
  u+<tfrac|1|2>*\<nabla\>v\<otimes\>\<nabla\>v|)>*\<mathd\>x+<frac|1|24><big|int><rsub|\<omega\>>Q<rsub|2><around*|(|\<nabla\><rsup|2>v-I|)>*\<mathd\>x,|<math|\<star\>>>

  where <math|Q<rsub|2>> is the quadratic form of linear
  elasticity.<\footnote>
    For instance in an isotropic material this can be the Frobenius norm for
    adequately chosen Lam� constants.
  </footnote> As can be seen, this incorporates both membrane and bending
  energy terms so that one expects the parameter <math|\<theta\>> to
  \Pswitch\Q between minimising configurations for one and the other at some
  critical value <math|\<theta\><rsub|c>\<gtr\>0>. In Chapter
  <reference|chap:minimisers> we characterise minimisers for
  <math|\<beta\>\<less\>4> and <math|\<beta\>\<gtr\>4> and are able to prove
  uniqueness in the case <math|\<beta\>=4> under the assumption that we are
  \Pclose\Q (<math|\<theta\>\<ll\>1>) to the linearised regime
  <math|\<beta\>\<gtr\>4>.

  Finally, Chapter <reference|chap:numerics> seeks to provide some empirical
  evidence of this switching behaviour via numerical experiments. We
  implement a non-conforming discretisation with penalty and prove its
  <math|\<Gamma\>>-convergence to the continuous interpolating energy
  <eqref|eq:intro:interpolating-functional>. To compute (local) minimisers we
  use a standard discrete gradient flow <cite|bartels_numerical_2015>.

  <section|Acknowledgements>

  It is hard to show due gratitude without being cheesy, bear with me in
  these few paragraphs.

  First and foremost, I am deeply indebted to the lower and upper bounds, who
  have provided floor and roof all this time. They kept me warm and cozy
  during the winter days and cool during summer. Also, to the mollifier, for
  being so smooth. Only with its constant patience (equal to 1) and
  increasing focus has it been possible to flatten the wrinkles in this work.

  Then of course, I owe my advisor a great debt of gratitude: for his
  unrelenting confidence since he welcomed me in his department, for
  proposing such an interesting problem, for his unassuming guidance and the
  many hours he has spent holding my mathematical hand through this tortuous
  path, thank you. This is a debt that I will never be able to repay. So I
  won't try, ha!

  Many of the hard moments and feelings of despondency have also dissipated
  thanks to the cheerfulness and healthy outlook on life of my colleagues, to
  whom I am grateful for so many good moments and such an enjoyable
  workplace.

  But it has been the unyielding support, the companionship and intellectual
  crutches of Ana, my partner in life and everything which have kept me on
  track, no matter what.

  And special thanks to the nice folks at the <name|DFG>, who paid my bills
  for two years. <todo|Maybe this should be more formal...>

  Last but not least: this document was entirely prepared using the
  friction-free, high quality scientific editor for the 21st century,
  <TeXmacs>. Decades of man-hours have been invested in making it the best
  tool available for mathematical editing, and for that I am grateful to all
  of its developers. Use it now, or regret it later!

  <chapter|A hierarchy of multilayered plate models><label|chap:hierarchy>

  The focus of this section is the derivation via
  <math|\<Gamma\>>-convergence of a complete hierarchy of effective plate
  models with a <em|prestrained> ground state and inhomogeneous energy
  density, for scalings ranging from the non-linear Kirchhoff regime to
  linearised von K�rm�n. As mentioned in the introduction, with some
  simplifications the prototypical limit functional is of von K�rm�n type:

  <equation-lab|<label|eq:simple-interpolating-functional>\<cal-I\><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|u,v|)>=<frac|\<theta\>|2>*<big|int><rsub|\<omega\>>Q<rsub|2><around|(|<grs>
  u+<tfrac|1|2>*\<nabla\>v\<otimes\>\<nabla\>v|)>*\<mathd\>x+<frac|1|24><big|int><rsub|\<omega\>>Q<rsub|2><around*|(|\<nabla\><rsup|2>v-I|)>*\<mathd\>x.|<math|\<star\>>>

  In Section <reference|sec:main-results> we present our main results. Proofs
  of lower and upper bounds are collected in Section
  <reference|sec:gamma-convergence-hierarchy>, where we obtain
  <eqref|eq:simple-interpolating-functional> and more general functionals. In
  Section <reference|sec:gamma-convergence-interpolation> we show how the von
  K�rm�n functional interpolates between different theories: in the limit
  <math|\<theta\>\<rightarrow\>\<infty\>> one obtains a functional with only
  bending energy and Kirchhoff's isometry constraint, whereas in the limit
  <math|\<theta\>\<rightarrow\>0> the limit is an unconstrained, linear
  version of von K�rm�n theory. Finally, in Section
  <reference|sec:approximation-and-representation> we prove some density and
  matrix representation theorems essential for the construction of recovery
  sequences and identification of minimisers in the linearised Kirchhoff
  regime.

  <section|The setting><label|sec:the-setting>

  <\note*>
    See Appendix <reference|app:notation> for
    <with|font-series|bold|notation>.
  </note*>

  As described in Section <reference|sec:previous-work>, we consider a
  sequence of increasingly thin domains <math|\<Omega\><rsub|h>\<assign\>\<omega\>\<times\><around*|(|-h/2,h/2|)>\<in\>\<bbb-R\><rsup|3>>
  and rescale them to

  <\equation*>
    \<Omega\><rsub|1>\<assign\>\<omega\>\<times\><around*|(|-1/2,1/2|)>\<subset\>\<bbb-R\><rsup|3>
  </equation*>

  where <math|\<omega\>> fulfills:

  <\assumptions>
    <label|domain-assumptions>The domain <math|\<omega\>\<subset\>\<bbb-R\><rsup|2>>
    is bounded with Lipschitz boundary.
  </assumptions>

  As a consequence of the rescaling, instead of maps
  <math|y:\<Omega\><rsub|h>\<rightarrow\>\<bbb-R\><rsup|3>>, we consider the
  <dfn|rescaled deformations>

  <\equation*>
    y<rsub|h>:\<Omega\><rsub|1>\<rightarrow\>\<bbb-R\><rsup|3>,x\<mapsto\>y<rsub|h><around*|(|x|)>=y<around*|(|x<rsub|1>,x<rsub|2>,h*x<rsub|3>|)>,
  </equation*>

  belonging to the space

  <\equation*>
    Y\<assign\>W<rsup|1,2><around*|(|\<Omega\><rsub|1>;\<bbb-R\><rsup|3>|)>.
  </equation*>

  For each <dfn|scaling><\footnote>
    In the notation of Chapter <reference|chap:lower> we have
    <math|\<beta\>=2*\<alpha\>-2> .
  </footnote>

  <\equation*>
    \<alpha\>\<in\><around*|(|2,\<infty\>|)>,
  </equation*>

  and for all deformations <math|y\<in\>Y>, define the <dfn|scaled elastic
  energy> per unit volume<\footnote>
    If we start with the energy per unit volume

    <\equation*>
      J<rsub|\<alpha\>><rsup|h><around*|(|y<rsup|h>|)>\<assign\><frac|1|h>*<big|int><rsub|\<Omega\><rsub|h>>W<rsup|h><rsub|\<alpha\>><around*|(|z<rsub|3>,\<nabla\>y<rsup|h><around*|(|z|)>|)>*\<mathd\>z,
    </equation*>

    then we have defined, after a coordinate transformation
    <math|x<rsub|3>=z<rsub|3>/h> in the integral:

    <\equation*>
      \<cal-I\><rsub|\<alpha\>><rsup|h><around*|(|y|)>=<frac|1|h<rsup|2*\<alpha\>-2>>*E<rsub|\<alpha\>><rsup|h><around*|(|y<rsup|h>|)>.
    </equation*>
  </footnote>:

  <\equation>
    <label|eq:scaled-elastic-energy>\<cal-I\><rsub|\<alpha\>><rsup|h><around*|(|y|)>=<frac|1|h<rsup|2*\<alpha\>-2>>*<big|int><rsub|\<Omega\><rsub|1>>W<rsub|\<alpha\>><rsup|h><around*|(|x<rsub|3>,\<nabla\><rsub|h>
    y<around*|(|x|)>|)>*\<mathd\>x,
  </equation>

  where <math|\<nabla\><rsub|h>=<around*|(|\<partial\><rsub|1>,\<partial\><rsub|2>,\<partial\><rsub|3>/h|)><rsup|\<top\>>>
  is the gradient operator resulting after the change of coordinates
  described in Section <reference|sec:previous-work>. For the sake of
  conciseness, we will present most results below for all scalings
  simultaneously, adding the parameter <math|\<alpha\>> to much of the
  notation. The energy density for <math|\<alpha\>\<neq\>3> is given by

  <\equation>
    <label|eq:stored-energy-density>W<rsub|\<alpha\>><rsup|h><around*|(|x<rsub|3>,F|)>=W<rsub|0><around*|(|x<rsub|3>,F*<around*|(|I+h<rsup|\<alpha\>-1>*B<rsup|h><around*|(|x<rsub|3>|)>|)>|)>,<application-space|1em>F\<in\>\<bbb-R\><rsup|3\<times\>3>.
  </equation>

  where <math|B<rsup|h>:<around*|(|<frac*|-1|2>,<frac*|1|2>|)>\<rightarrow\>\<bbb-R\><rsup|3\<times\>3>>
  describes the <dfn|internal misfit> and <math|W<rsub|0>> the stored energy
  density of the reference configuration. In the regime <math|\<alpha\>=3> we
  include an additional parameter <math|\<theta\>\<gtr\>0> controlling
  further the amount of misfit in the model:

  <\equation*>
    W<rsub|\<alpha\>=3><rsup|h><around*|(|x<rsub|3>,F|)>=W<rsub|0><around*|(|x<rsub|3>,F*<around*|(|I+h<rsup|2>*<sqrt|\<theta\>>*B<rsup|h><around*|(|x<rsub|3>|)>|)>|)>,<application-space|1em>F\<in\>\<bbb-R\><rsup|3\<times\>3>,
  </equation*>

  and we later write <math|<wide|B|~><rsup|h>=<sqrt|\<theta\>>*B<rsup|h>>.
  Note that given the choice <math|h<rsup|\<alpha\>-1>> for the scaling of
  the misfit, the fact that in the limit it will be again scaled
  quadratically forces the choice of a scaling of
  <math|h<rsup|-2*<around*|(|\<alpha\>-1|)>>> for the energy, since otherwise
  one would compute trivial (vanishing or infinite) energies in the limits.
  This will become apparent in the computation of the lower bounds in Theorem
  <reference|thm:lower-bound>. Our assumptions for <math|B<rsup|h>> and
  <math|W<rsub|0>> are those of <cite-detail|schmidt_plate_2007|Assumption
  1.1>:

  <\assumptions>
    <label|main-assumptions>
  </assumptions>

  <\enumerate-alpha>
    <item><label|assumption:W0-smooth>For a.e.
    <math|t\<in\><around*|(|<frac*|-1|2>,<frac*|1|2>|)>>,
    <math|W<rsub|0><around*|(|t,\<cdot\>|)>> is continuous on
    <math|\<bbb-R\><rsup|3\<times\>3>> and <math|C<rsup|2>> in a
    neighbourhood of <math|SO<around*|(|3|)>> which does not depend on
    <math|t>.

    <item>For all <math|F\<in\>\<bbb-R\><rsup|3\<times\>3>>,
    <math|W<rsub|0><around*|(|\<cdot\>,F|)>\<in\>L<rsup|\<infty\>><around*|(|<around*|(|<frac*|-1|2>,<frac*|1|2>|)>;\<bbb-R\>|)>>.
    <todo|needed?>

    <item><label|assumption:Q3-ess-bounded>The quadratic form
    <math|Q<rsub|3><around*|(|t,\<cdot\>|)>=D<rsup|2>
    W<rsub|0><around*|(|t,I|)><around*|[|\<cdot\>,\<cdot\>|]>> is in
    <math|L<rsup|\<infty\>><around*|(|<around*|(|<frac*|-1|2>,<frac*|1|2>|)>;\<bbb-R\><rsup|9\<times\>9>|)>>.

    <item><label|assumption:modulus>The map

    <\equation*>
      \<omega\><around*|(|s|)>\<assign\><below|ess
      sup|<frac*|-1|2>\<less\>t\<less\><frac*|1|2>>
      <below|sup|<around*|\||F|\|>\<leqslant\>s>
      <around|\||W<rsub|0><around*|(|t,I+F|)>-<tfrac|1|2>*Q<rsub|3><around*|(|t,F|)>|\|>
    </equation*>

    shall satisfy <math|\<omega\><around*|(|s|)>=o<around*|(|s<rsup|2>|)>> as
    <math|s\<rightarrow\>0>.

    <item><label|property:frame invariance>For all
    <math|F\<in\>\<bbb-R\><rsup|3\<times\>3>> and all
    <math|R\<in\>SO<around*|(|3|)>>

    <\equation*>
      W<rsub|0><around*|(|t,F|)>=W<rsub|0><around*|(|t,R*F|)>.
    </equation*>

    <item><label|property:energy-well-growth-below>For a.e.
    <math|t\<in\><around*|(|<frac*|-1|2>,<frac*|1|2>|)>,W<rsub|0><around*|(|t,F|)>=0>
    if <math|F\<in\>SO<around*|(|3|)>> and

    <\equation*>
      <below|ess inf|<frac*|-1|2>\<less\>t\<less\><frac*|1|2>>
      W<rsub|0><around*|(|t,F|)>\<geqslant\>C*dist<rsup|2>
      <around*|(|F,SO<around*|(|3|)>|)>,
    </equation*>

    for all <math|F\<in\>\<bbb-R\><rsup|3\<times\>3>> and some
    <math|C\<gtr\>0>.

    <item><math|B<rsup|h>\<rightarrow\>B> in
    <math|L<rsup|\<infty\>><around*|(|<around*|(|<frac*|-1|2>,<frac*|1|2>|)>;\<bbb-R\><rsup|3\<times\>3>|)>>.
  </enumerate-alpha>

  We note in passing two consequences of these conditions. First, frame
  invariance (Assumption <reference|main-assumptions>.<reference|property:frame
  invariance>) extends to the second derivative where defined,
  i.e.<\footnote>
    To see this, let <math|\<varepsilon\>\<gtr\>0> so that the following
    derivatives are defined and compute

    <\equation*>
      <frac|\<mathd\><rsup|2>|\<mathd\>\<varepsilon\><rsup|2>><move|\|<rsub|\<varepsilon\>=0>||-1.4spc>W<rsub|0><around*|(|t,I+\<varepsilon\>*F|)>=D<rsup|2>
      W<rsub|0><around*|(|t,I|)><around*|[|F,F|]>,
    </equation*>

    which by assumption is equal to:

    <\equation*>
      <frac|\<mathd\><rsup|2>|\<mathd\>\<varepsilon\><rsup|2>><move|\|<rsub|\<varepsilon\>=0>||-1.4spc>W<rsub|0><around*|(|t,R*<around*|(|I+\<varepsilon\>*F|)>|)>=D<rsup|2>
      W<rsub|0><around*|(|t,R|)><around*|[|R*F,R*F|]>.
    </equation*>
  </footnote>

  <\equation*>
    D<rsup|2> W<rsub|0><around*|(|t,R|)><around*|[|F*R,F*R|]>=D<rsup|2>
    W<rsub|0><around*|(|t,I|)><around*|[|F,F|]>=Q<rsub|3><around*|(|t,F|)>.
  </equation*>

  Second, the energy <math|W<rsub|0>> grows at most quadratically in a
  neighbourhood of <math|SO<around*|(|3|)>>, i.e. for small
  <math|<around*|\||F|\|>> it holds that:<\footnote>
    Let <math|G=I+F> and let <math|P> be its projection onto the rotations
    <math|P=P<rsub|SO<around*|(|3|)>> G>. Then we have
    <math|dist<rsup|2><around*|(|I+F,SO<around*|(|3|)>|)>=<around*|\||G-P|\|><rsup|2>>.
    If <math|<around*|\||F|\|>> is small enough for <math|I+F> to be in the
    set where <math|W<rsub|0>> is twice differentiable (Assumption
    <reference|main-assumptions>.<reference|assumption:W0-smooth>) we can
    consider the Taylor expansion

    <\eqnarray*>
      <tformat|<table|<row|<cell|W<rsub|0><around*|(|t,G|)>>|<cell|=>|<cell|W<rsub|0><around*|(|t,P|)>+D
      W<rsub|0><around*|(|t,P|)><around*|[|G-P|]>+<tfrac|1|2>*D<rsup|2>
      W<rsub|0><around*|(|t,P|)><around*|[|G-P,G-P|]>+o<around*|(|<around*|\||G-P|\|><rsup|2>|)>>>|<row|<cell|>|<cell|=>|<cell|<tfrac|1|2>*D<rsup|2>
      W<rsub|0><around*|(|t,P|)><around*|[|G-P,G-P|]>+o<around*|(|<around*|\||G-P|\|><rsup|2>|)>,>>>>
    </eqnarray*>

    <no-indent>where the first and second terms vanish because of Assumption
    <reference|main-assumptions>.<reference|property:energy-well-growth-below>.
    Now, by frame indifference we have <math|D<rsup|2>
    W<rsub|0><around*|(|t,P|)><around*|[|G-P,G-P|]>=Q<rsub|3><around*|(|t,<around*|(|G-P|)>*P<rsup|-1>|)>>,
    and by Assumption <reference|main-assumptions>.<reference|assumption:Q3-ess-bounded>,
    we have for a.e. <math|t> the bound <math|Q<rsub|3><around*|(|t,A*P<rsup|-1>|)>\<leqslant\>C*<around*|\||A*P<rsup|-1>|\|><rsup|2>=C*<around*|\||A|\|><rsup|2>>,
    where the last equality follows from <math|P<rsup|-1>> being orthogonal
    (Lemma <reference|lem:some-properties-frobenius-norm>). But then

    <\equation*>
      W<rsub|0><around*|(|t,I+F|)>\<leqslant\>C*<around*|\||G-P|\|><rsup|2>+o<around*|(|<around*|\||G-P|\|><rsup|2>|)>\<leqslant\>C*dist<rsup|2><around*|(|I+F,SO<around*|(|3|)>|)>.
    </equation*>
  </footnote>

  <\equation>
    <label|eq:quadratic-growth>W<rsub|0><around*|(|t,I+F|)>\<leqslant\>C*dist<rsup|2><around*|(|I+F,SO<around*|(|3|)>|)>.
  </equation>

  The Hessian

  <\equation*>
    Q<rsub|3><around*|(|t,F|)>\<assign\>D<rsup|2>
    W<rsub|0><around*|(|t,I|)><around*|[|F,F|]>=<frac|\<partial\><rsup|2>
    W<rsub|0><around*|(|t,I|)>|\<partial\>
    F<rsub|i\<nocomma\>j>*\<partial\>*F<rsub|i\<nocomma\>j>>
    F<rsub|i\<nocomma\>j>*F\<nocomma\><rsub|i\<nocomma\>j>,
  </equation*>

  for <math|t\<in\><around*|(|<frac*|-1|2>,<frac*|1|2>|)>,F\<in\>\<bbb-R\><rsup|3\<times\>3>>
  is twice the quadratic form of linear elasticity theory, which results
  after a linearisation of <math|W<rsub|0>> around the identity.<\footnote>
    As explained in Section <reference|sec:elasticity>, for geometrically
    linear materials, its argument <math|F> would be the linear strain tensor
    <math|e<around*|(|w|)>\<assign\><value|grs> w>.
  </footnote> Define <math|Q<rsub|2>> to be the quadratic form on
  <math|\<bbb-R\><rsup|2\<times\>2>> obtained by relaxation of
  <math|Q<rsub|3>> among stretches in the <math|x<rsub|3>> direction:

  <\equation*>
    Q<rsub|2><around*|(|t,G|)>\<assign\><below|min|c\<in\>\<bbb-R\><rsup|3>>
    Q<rsub|3><around*|(|t,<wide|G|^>+c\<otimes\>e<rsub|3>|)><text|, for
    >t\<in\><around*|(|<frac*|-1|2>,<frac*|1|2>|)>,G\<in\>\<bbb-R\><rsup|2\<times\>2>,
  </equation*>

  where <math|e<rsub|3>=<around*|(|0,0,1|)>\<in\>\<bbb-R\><rsup|3>>. This
  process effectively minimises away the effect of transversal
  strain.<\footnote>
    Indeed, with <math|F=\<nabla\>u> the components minimised away are
    <math|<around*|(|F<rsub|13>,F<rsub|23>,F<rsub|33>|)>=<around*|(|\<partial\><rsub|z>
    u<rsub|1>,\<partial\><rsub|z> u<rsub|2>,\<partial\><rsub|z>
    u<rsub|3>|)>>.
  </footnote> The maps <math|Q<rsub|2><around*|(|t,\<cdot\>|)>> are positive
  semidefinite, convex and vanish on antisymmetric matrices (Lemma
  <reference|lem:Q3-Q2-psd-conv-anti>) and there exists a map
  <math|\<cal-L\>:I\<times\>\<bbb-R\><rsup|2\<times\>2>\<rightarrow\>\<bbb-R\><rsup|3>>,
  linear in its second argument, which attains the minimum (Lemma
  <reference|lem:relaxation-Q3>):

  <\equation*>
    Q<rsub|2><around*|(|t,G|)>=Q<rsub|3><around*|(|t,<wide|G|^>+\<cal-L\><around*|(|t,G|)>\<otimes\>e<rsub|3>|)>.
  </equation*>

  For the regimes <math|\<alpha\>\<geqslant\>3>, we define the effective form

  <\equation>
    <label|def:Q-bar><wide|Q|\<wide-bar\>><rsub|2><around*|(|E,F|)>\<assign\><big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>Q<rsub|2><around*|(|t,E+t*F+<wide|B|\<check\>><around*|(|t|)>|)>*\<mathd\>t,
  </equation>

  with <math|E,F\<in\>\<bbb-R\><rsup|2\<times\>2>> and for
  <math|\<alpha\>\<in\><around*|(|2,3|)>> its relaxation

  <\equation>
    <label|eq:q2bar><wide|Q|\<wide-bar\>><rsup|\<star\>><rsub|2><around*|(|F|)>\<assign\><below|min|E\<in\>\<bbb-R\><rsup|2\<times\>2>>
    <wide|Q|\<wide-bar\>><rsub|2><around*|(|E,F|)>=<below|min|E\<in\>\<bbb-R\><rsub|sym><rsup|2\<times\>2>><big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>Q<rsub|2><around*|(|t,E+t*F+<wide|B|\<check\>><around*|(|t|)>|)>*\<mathd\>t.
  </equation>

  For the case <math|\<alpha\>=3>, we include as discussed an additional
  parameter <math|\<theta\>\<gtr\>0> and later write
  <math|<wide|B|~>=<sqrt|\<theta\>>*B>.

  <\remark>
    <label|rem:integrability-effective-forms>Note that
    <math|<wide|Q|\<wide-bar\>><rsub|2>> and
    <math|<wide|Q|\<wide-bar\>><rsub|2><rsup|\<star\>>> are convex
    polynomials of degree 2 and <math|<wide|Q|\<wide-bar\>><rsub|2><around*|(|E,F|)>,<wide|Q|\<wide-bar\>><rsup|\<star\>><rsub|2><around*|(|F|)>>
    are in <math|L<rsup|1><around*|(|\<omega\>|)>> for all
    <math|E,F\<in\>L<rsup|p><around*|(|\<omega\>;\<bbb-R\><rsup|2\<times\>2>|)>>,
    <math|p\<geqslant\>2>.<nocite|fonseca_modern_2007>
  </remark>

  An essential ingredient in arguments with <math|\<Gamma\>>-convergence is
  the choice of sequential convergence to obtain (pre-)compactness. For fixed
  <math|\<alpha\>\<in\><around*|(|2,\<infty\>|)>> we say that a sequence
  <math|<around*|(|y<rsup|h>|)><rsub|h\<gtr\>0>\<subset\>Y> has <dfn|finite
  scaled energy> if there exists some constant <math|C\<gtr\>0> such that

  <\equation>
    <label|def:finite-scaled-energy-lki><below|lsup|h\<rightarrow\>0>
    \<cal-I\><rsub|\<alpha\>><rsup|h><around*|(|y<rsup|h>|)>\<leqslant\>C.
  </equation>

  This definition will be central for many of the arguments below. After some
  corrections we will have precompactness of such sequences, thus essentially
  proving that the family <math|\<cal-I\><rsup|h><rsub|\<alpha\>>> is
  equicoercive, the essential condition for the fundamental theorem of
  <math|\<Gamma\>>-convergence showing convergence of minimisers and
  energies, cf. <cite|braides_handbook_2006> and Section
  <reference|sec:gamma-convergence-maps>. <todo|This is at the origin of all
  the crap with <math|P<rsup|h>>: the fact that the sequences
  <math|y<rsup|h>> are first corrected then averaged out and scaled. i.e. it
  is the transformation <math|y\<mapsto\><wide|y|~>\<mapsto\><around*|(|u<rsup|h>,v<rsup|h>|)>>
  that got me completely confused in the first place.>

  This compactness takes place in adequate <dfn|target ambient spaces>

  <\equation*>
    X<rsub|\<alpha\>>=<choice|<tformat|<table|<row|<cell|W<rsup|1,2><around*|(|\<omega\>;\<bbb-R\>|)>>|<cell|<text|if
    >\<alpha\>\<in\><around*|(|2,3|)>,>>|<row|<cell|W<rsup|1,2><around*|(|\<omega\>;\<bbb-R\><rsup|2>|)>\<times\>W<rsup|1,2><around*|(|\<omega\>;\<bbb-R\>|)>>|<cell|<text|if
    >\<alpha\>\<geqslant\>3,>>>>>
  </equation*>

  equipped the <strong|weak topology>.<\footnote>
    Because the weak topology is not 1<rsup|st> countable, for
    <math|\<Gamma\>>-convergence one argues that one may consider bounded
    sets, where it is metrisable.
  </footnote>

  By Remark <reference|rem:assume-bounded-energy>, for the lower bounds we
  may suppose that a sequence <math|<around*|(|y<rsup|h>|)><rsub|h\<gtr\>0>>
  has finite scaled energy. This enables Lemma
  <reference|lem:approx-rotations> for the identification of the limits,
  which leads us to work instead with corrected deformations

  <\equation*>
    <wide|y|~><rsup|h>\<assign\><around*|(|<wide|R|\<wide-bar\>><rsup|h>|)><rsup|\<top\>>*y<rsup|h>-c<rsup|h>,
  </equation*>

  for specific constants <math|<wide|R|\<wide-bar\>><rsup|h>\<in\>SO<around*|(|3|)>>
  and <math|c<rsup|h>\<in\>\<bbb-R\><rsup|3>> (notice that the energy is not
  affected by this change because it is frame invariant by Assumption
  <reference|main-assumptions>.<reference|property:frame invariance>). In the
  theorems below we choose to encode this transformation into maps
  <math|P<rsup|h><rsub|\<alpha\>>>, which will basically be variations of the
  following <dfn|scaled and averaged (corrected) in-plane> and
  <dfn|out-of-plane (corrected) displacements>: for <math|\<alpha\>\<neq\>3>
  and <math|x<rprime|'>\<in\>\<omega\>>, we set

  <\equation>
    <label|def:scaled-in-out-of-plane-displacements><around*|{|<tabular|<tformat|<table|<row|<cell|u<rsub|\<alpha\>><rsup|h><around*|(|x<rprime|'>|)>>|<cell|\<assign\>>|<cell|<frac|1|h<rsup|\<gamma\>>>*<big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>><around*|(|<around*|(|<wide|y|~><rsup|h>|)><rprime|'><around*|(|x<rprime|'>,x<rsub|3>|)>-x<rprime|'>|)>*\<mathd\>x<rsub|3>,>>|<row|<cell|v<rsub|\<alpha\>><rsup|h><around*|(|x<rprime|'>|)>>|<cell|\<assign\>>|<cell|<frac|1|h<rsup|\<alpha\>-2>>*<big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>><wide|y|~><rsup|h><rsub|3><around*|(|x<rprime|'>,x<rsub|3>|)>*\<mathd\>x<rsub|3>,>>>>>|\<nobracket\>>
  </equation>

  (notice that we use the corrected deformation <math|<wide|y|~>>), where

  <\equation*>
    \<gamma\>=<choice|<tformat|<cwith|1|-1|1|1|cell-halign|r>|<table|<row|<cell|2*<around*|(|\<alpha\>-2|)>>|<cell|<text|if>>|<cell|\<alpha\>\<in\><around*|(|2,3|)>,>>|<row|<cell|\<alpha\>-1>|<cell|<text|if>>|<cell|\<alpha\>\<gtr\>3.>>>>>
  </equation*>

  For <math|\<alpha\>=3,x<rprime|'>\<in\>\<omega\>> we introduce again the
  additional parameter <math|\<theta\>\<gtr\>0> and define, again for the
  corrected deformation:

  <\equation>
    <label|def:scaled-in-out-of-plane-displacements-theta><around*|{|<tabular|<tformat|<table|<row|<cell|u<rsub|\<theta\>><rsup|h><around*|(|x<rprime|'>|)>>|<cell|\<assign\>>|<cell|<frac|1|\<theta\>*h<rsup|2>>*<big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>><around*|[|<around*|(|<wide|y|~><rsup|h>|)><rprime|'><around*|(|x<rprime|'>,x<rsub|3>|)>-x<rprime|'>|]>*\<mathd\>x<rsub|3>>>|<row|<cell|v<rsub|\<theta\>><rsup|h><around*|(|x<rprime|'>|)>>|<cell|\<assign\>>|<cell|<frac|1|<sqrt|\<theta\>>*h>*<big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>><wide|y|~><rsup|h><rsub|3><around*|(|x<rprime|'>,x<rsub|3>|)>*\<mathd\>x<rsub|3>.>>>>>|\<nobracket\>>
  </equation>

  We can now define the maps <math|P<rsup|h><rsub|\<alpha\>>> required for
  our Definition <reference|def:gamma-convergence-via-maps> of
  <math|\<Gamma\>>-convergence:

  <\lemma>
    <label|lem:ph-continuous>Let <math|Y\<assign\>W<rsup|1,2><around*|(|\<Omega\><rsub|1>;\<bbb-R\><rsup|3>|)>>
    and

    <\equation*>
      X<rsub|\<alpha\>>\<assign\><choice|<tformat|<table|<row|<cell|W<rsup|1,2><around*|(|\<omega\>;\<bbb-R\>|)>>|<cell|<text|if>>|<cell|\<alpha\>\<in\><around*|(|2,3|)>,>>|<row|<cell|W<rsup|1,2><around*|(|\<omega\>;\<bbb-R\><rsup|2>|)>\<times\>W<rsup|1,2><around*|(|\<omega\>;\<bbb-R\>|)>>|<cell|<text|if>>|<cell|\<alpha\>\<geqslant\>3,>>>>>
    </equation*>

    Define

    <\equation*>
      P<rsup|h><rsub|\<alpha\>>:Y\<rightarrow\>X<rsub|\<alpha\>>,y<rsup|h>\<mapsto\><choice|<tformat|<table|<row|<cell|v<rsub|\<alpha\>><rsup|h>,>|<cell|<application-space|1em><text|if
      >\<alpha\>\<in\><around*|(|2,3|)>,>>|<row|<cell|w<rsup|h>\<assign\><around*|(|u<rsup|h>,v<rsup|h>|)>,>|<cell|<application-space|1em><text|if
      >\<alpha\>\<gtr\>3,>>>>>
    </equation*>

    and, for <math|\<alpha\>=3>,

    <\equation*>
      P<rsub|\<theta\>><rsup|h>:Y\<rightarrow\>X<rsub|\<alpha\>=3>,y<rsup|h>\<mapsto\>w<rsub|\<theta\>><rsup|h>\<assign\><around*|(|u<rsub|\<theta\>><rsup|h>,v<rsub|\<theta\>><rsup|h>|)>.
    </equation*>

    The maps <math|P<rsup|h><rsub|\<alpha\>>> and
    <math|P<rsup|h><rsub|\<theta\>>> are continuous.
  </lemma>

  Note that <math|P<rsub|\<alpha\>><rsup|h>> is not defined for
  <math|\<alpha\>=3>. In particular it is <strong|not>
  <math|P<rsub|\<theta\>=3><rsup|h>>. <todo|sloppy?>

  <\proof>
    The integrals in <eqref|def:scaled-in-out-of-plane-displacements> and
    <eqref|def:scaled-in-out-of-plane-displacements-theta> clearly being
    continuous transformations, we need only show that the mapping

    <\equation*>
      y\<mapsto\><wide|y|~>\<assign\><around*|(|<wide|R|\<wide-bar\>><rsup|h>|)><rsup|\<top\>>*y<rsup|h>-c<rsup|h>
    </equation*>

    defined in Lemma <reference|lem:approx-rotations> is continuous in
    <math|Y>.

    To see this we show that <math|<wide|R|\<wide-bar\>><rsup|h>=<frac|1|<around*|\||\<Omega\><rsub|1>|\|>>*<big|int><rsub|\<Omega\><rsub|1>>\<nabla\>y<rsup|h>>.
    <todo|But where in that Lemma is this done? Why can I project onto
    constants / SO(3) and assume I get the same
    <math|<wide|R|\<wide-bar\>><rsup|h>>? Or is this just another way of
    obtaining the rotation?>
  </proof>

  Finally, we identify what the space of <dfn|admissible displacements> for
  the limit theories will be:

  <\equation*>
    X<rsup|0><rsub|\<alpha\>>\<assign\><choice|<tformat|<table|<row|<cell|W<rsup|2,2><rsub|s\<nospace\>h><around*|(|\<omega\>;\<bbb-R\>|)>>|<cell|<text|if>>|<cell|\<alpha\>\<in\><around*|(|2,3|)>,>>|<row|<cell|W<rsup|1,2><around*|(|\<omega\>;\<bbb-R\><rsup|2>|)>\<times\>W<rsup|2,2><around*|(|\<omega\>;\<bbb-R\>|)>>|<cell|<text|if>>|<cell|\<alpha\>\<geqslant\>3,>>>>>
  </equation*>

  where the space of out-of-plane displacements with singular Hessian

  <\equation*>
    W<rsup|2,2><rsub|s\<nospace\>h><around*|(|\<omega\>|)>\<assign\><around*|{|v\<in\>W<rsup|2,2><around*|(|\<omega\>,\<bbb-R\>|)>:det
    \<nabla\><rsup|2>v=0<text| a.e.>|}>,
  </equation*>

  will be central in the linearised Kirchhoff theory. We will define the
  functionals to be <math|+\<infty\>> for inadmissible displacements in
  <math|X<rsub|\<alpha\>>\<backslash\>X<rsub|\<alpha\>><rsup|0>>.

  <section|Main results><label|sec:main-results>

  Our first goal is to prove that in the prestrained setting described above
  one has a hierarchy of plate models <em|� la>
  <cite|friesecke_hierarchy_2006>. The proof is split into several theorems
  in Section <reference|sec:gamma-convergence-hierarchy>. For notation and
  details on <em|<math|\<Gamma\>>-convergence via maps>, see Appendix
  <reference|sec:gamma-convergence-maps>.

  <\theorem>
    <label|thm:gamma-hierarchy>Let

    <\equation*>
      \<cal-I\><rsub|\<alpha\>><rsup|h><around*|(|y|)>=<frac|1|h<rsup|2*\<alpha\>-2>>*<big|int><rsub|\<Omega\><rsub|1>>W<rsub|\<alpha\>><rsup|h><around*|(|x<rsub|3>,\<nabla\><rsub|h>
      y<around*|(|x|)>|)>*\<mathd\>x.
    </equation*>

    If <math|\<alpha\>\<in\><around*|(|2,3|)>> and <math|\<omega\>> is
    convex, then the elastic energies <math|\<cal-I\><rsub|\<alpha\>><rsup|h>>
    <math|\<Gamma\>>-converge to the limiting <dfn|linearised Kirchhoff>
    energy<\footnote>
      Note that in the numerical analysis literature, the denomination
      <em|linear Kirchhoff> is sometimes used for a pure bending regime
      without constraints.
    </footnote>

    <\equation>
      <label|eq:energy-lki>\<cal-I\><rsub|l\<nospace\>K\<nospace\>i><around*|(|v|)>\<assign\><choice|<tformat|<cwith|1|-1|1|1|cell-halign|r>|<table|<row|<cell|<frac|1|2>*<big|int><rsub|\<omega\>><wide|Q|\<wide-bar\>><rsub|2><rsup|\<star\>><around*|(|\<nabla\><rsup|2>v|)>>|<cell|<text|
      if >v\<in\>W<rsup|2,2><rsub|s\<space\>h><around*|(|\<omega\>|)>,>>|<row|<cell|\<infty\>>|<cell|<text|
      otherwise>,>>>>>
    </equation>

    where <math|<wide|Q|\<wide-bar\>><rsup|\<star\>><rsub|2>> is defined in
    <eqref|eq:q2bar>. See Theorems <reference|thm:lower-bound> and
    <reference|thm:upper-bound-lki>.

    If <math|\<alpha\>=3> and <math|\<theta\>\<gtr\>0> then the energies
    <math|\<cal-I\><rsub|\<theta\>><rsup|h>\<assign\><frac|1|\<theta\>>*\<cal-I\><rsub|\<alpha\>=3><rsup|h>>
    <math|\<Gamma\>>-converge to the <dfn|von K�rm�n type energy>

    <\equation>
      <label|eq:energy-vk>\<cal-I\><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|u,v|)>\<assign\><choice|<tformat|<table|<row|<cell|<frac|1|2>*<big|int><rsub|\<omega\>><wide|Q|\<wide-bar\>><rsub|2><around|(|\<theta\><rsup|1/2>*<around|(|<grs>
      u+<tfrac|1|2>*\<nabla\>v\<otimes\>\<nabla\>v|)>,-\<nabla\><rsup|2>
      v|)>>>|<row|<cell|<text|<space|5em>if
      ><around*|(|u,v|)>\<in\>W<rsup|1,2><around*|(|\<omega\>,\<bbb-R\><rsup|2>|)>\<times\>W<rsup|2,2><around*|(|\<omega\>,\<bbb-R\>|)>,>>|<row|<cell|\<infty\>,<text|
      otherwise>,>>>>>
    </equation>

    where <math|<wide|Q|\<wide-bar\>><rsub|2>> is defined in
    <eqref|def:Q-bar>. See Theorems <reference|thm:lower-bound> and
    <reference|thm:upper-bound-vk>.

    Finally, if <math|\<alpha\>\<gtr\>3> then
    <math|\<cal-I\><rsub|\<alpha\>><rsup|h>> <math|\<Gamma\>>-converges to
    the <dfn|linearised von K�rm�n energy>

    <\equation>
      <label|eq:energy-lvk>\<cal-I\><rsub|l\<nospace\>v\<nospace\>K><around*|(|u,v|)>\<assign\><choice|<tformat|<table|<row|<cell|<frac|1|2>*<big|int><rsub|\<omega\>><wide|Q|\<wide-bar\>><rsub|2><around*|(|<grs>
      u,-\<nabla\><rsup|2> v|)>,>>|<row|<cell|<text|<space|5em>if
      ><around*|(|u,v|)>\<in\>W<rsup|1,2><around*|(|\<omega\>,\<bbb-R\><rsup|2>|)>\<times\>W<rsup|2,2><around*|(|\<omega\>,\<bbb-R\>|)>>>|<row|<cell|\<infty\>,<text|
      otherwise>.>>>>>
    </equation>

    See Theorems <reference|thm:lower-bound> and
    <reference|thm:upper-bound-lvk>.
  </theorem>

  The functional <math|\<cal-I\><rsub|l\<nospace\>K\<nospace\>i>> is said to
  model a <strong|linearised Kirchhof> regime because the isometry condition
  <math|\<nabla\><rsup|\<top\>>y*\<nabla\>y=I> of the Kirchhoff model is
  replaced by <math|det \<nabla\><rsup|2>v=0>, a necessary and sufficient
  condition for the existence of an in-plane displacement <math|u> such that
  <math|\<nabla\>u+\<nabla\><rsup|\<top\>>u+\<nabla\>v\<otimes\>\<nabla\>v=0>.
  This condition is to leading order equivalent to
  <math|\<nabla\><rsup|\<top\>>y*\<nabla\>y=I> for deformations
  <math|y=<around*|(|h<rsup|2*\<alpha\>-4>*u,h<rsup|\<alpha\>-2>*v|)>>. The
  functional <math|\<cal-I\><rsup|\<theta\>><rsub|v\<nospace\>K>> is a
  <dfn|von K�rm�n> type functional with in-plane and out-of-plane strains
  interacting in a membrane energy term, and a bending energy term. For
  simple choices of <math|Q<rsub|2>> and <math|B<rsup|h>>, one recovers the
  classical functional <eqref|eq:simple-interpolating-functional>. Finally,
  we say that the third limit <math|\<cal-I\><rsub|l\<nospace\>v\<nospace\>K>>,
  models a <dfn|linearised von K�rm�n> regime by analogy with the classical
  equivalent, but it is of a different kind than the one expected from the
  hierarchy derived in <cite|friesecke_hierarchy_2006>, since it again
  features an interplay between in-plane and out-of-plane
  components.<\footnote>
    This is in contrast to <cite|friesecke_hierarchy_2006>. In our setting
    with the additional dependence on the <math|x<rsub|3>> coordinate, it is
    not possible to simply drop terms while bounding below the energy in the
    proof of the lower bound as is done in
    <cite-detail|friesecke_hierarchy_2006|p. 211> because of the difficulty
    in building recovery sequences later. For
    <math|\<alpha\>\<in\><around*|(|2,3|)>> we introduce an additional
    relaxation and make use of representation Theorem
    <reference|thm:representation-matrix> to construct them, but for
    <math|\<alpha\>\<gtr\>3>, no such result is available. One could think
    that minimising globally, <math|inf<rsub|<grs>
    u><big|int>Q<rsub|2><around*|(|t,<grs> u+\<ldots\>|)>>, might be a way of
    discarding in-plane displacements to recover the standard theory, but
    this yields a functional which is not local and therefore lacks an
    integral representation (see e.g. <cite-detail|braides_homogenization_1998|Chapter
    9>). Note that even if we pick <math|Q<rsub|2>> independent of <math|t>
    and <math|B=0>, we do not recover the functional of
    <cite|friesecke_hierarchy_2006> because ours keeps track of both in-plane
    and out-of-plane displacements.
  </footnote>

  Our second goal is to show that the limiting energy
  <math|\<cal-I\><rsup|\<theta\>><rsub|v\<nospace\>K>> interpolates between
  <math|\<cal-I\><rsub|l\<nospace\>K\<nospace\>i>> and
  <math|\<cal-I\><rsub|l\<nospace\>v\<nospace\>K>> as the parameter
  <math|\<theta\>> moves from <math|\<infty\>> to <math|0>, so that one can
  say that the theory of von K�rm�n type bridges the other two. More
  precisely, in Section <reference|sec:gamma-convergence-interpolation> we
  prove:

  <\theorem>
    <label|thm:gamma-interpolating><dueto|Interpolating regime>The following
    two <math|\<Gamma\>>-limits hold:

    <\equation*>
      \<cal-I\><rsub|v\<nospace\>K><rsup|\<theta\>>
      <above|<below|\<longrightarrow\>|\<theta\>\<uparrow\>\<infty\>>|\<Gamma\>>
      \<cal-I\><rsub|l\<nospace\>K\<nospace\>i>
    </equation*>

    via maps <math|P<rsup|\<theta\>>,Q<rsup|\<theta\>>> given in Theorems
    <reference|thm:lower-bound-vk-to-lki> and
    <reference|thm:upper-bound-vk-to-lki>, and:

    <\equation*>
      \<cal-I\><rsub|v\<nospace\>K><rsup|\<theta\>>
      <above|<below|\<longrightarrow\>|\<theta\>\<downarrow\>0>|\<Gamma\>>
      \<cal-I\><rsub|l\<nospace\>v\<nospace\>K>
    </equation*>

    via maps <math|P<rsup|\<theta\>>,Q<rsup|\<theta\>>> given in Theorems
    <reference|thm:lower-bound-vk-to-lvk> and
    <reference|thm:upper-bound-vk-to-lvk>.

    Furthermore, sequences <math|<around*|(|u<rsub|\<theta\>>,v<rsub|\<theta\>>|)><rsub|\<theta\>\<gtr\>0>>
    of bounded energy <math|\<cal-I\><rsup|\<theta\>><rsub|v\<nospace\>K>>
    are precompact in suitable spaces as <math|\<theta\>\<uparrow\>\<infty\>>
    or <math|\<theta\>\<downarrow\>0> (Theorem
    <reference|thm:compactness-interpolating>).
  </theorem>

  <subsection|The limit energies for a linear internal
  mismatch><label|sec:linear-misfit-interpolating>

  To fix some concrete examples of how the functionals in Theorem
  <reference|thm:gamma-hierarchy> look like, we choose now a linear internal
  misfit

  <\equation>
    <label|eq:linear-internal-stresses>B<around*|(|t|)>\<assign\>t*I<rsub|3>\<in\>\<bbb-R\><rsup|3\<times\>3>,
  </equation>

  and consider two different choices for <math|Q<rsub|2><around*|(|t,\<cdot\>|)>>.

  <paragraph*|Separate variables in <math|Q<rsub|2>>>If we \ assume that
  <math|Q<rsub|2><around*|(|t,A|)>=f<around*|(|t|)>*<wide|Q|~><rsub|2><around*|(|A|)>>
  for some <em|even> function <math|f>. Then, using the definition of
  <math|<wide|Q|\<wide-bar\>><rsub|2>> from <eqref|def:Q-bar> we can compute

  <\eqnarray*>
    <tformat|<table|<row|<cell|<wide|Q|\<wide-bar\>><rsub|2><around*|(|E,F|)>>|<cell|=>|<cell|<big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>f<around*|(|t|)>*<wide|Q|~><rsub|2><around*|(|E+t*<around*|(|F+I|)>|)>*\<mathd\>t>>|<row|<cell|>|<cell|=>|<cell|<big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>f<around*|(|t|)>*<wide|Q|~><rsub|2><around*|(|E|)>*\<mathd\>t+<big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>f<around*|(|t|)>*t<rsup|2>*<wide|Q|~><rsub|2><around*|(|F+I|)>*\<mathd\>t>>|<row|<cell|>|<cell|>|<cell|<space|1em>+<wide*|<big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>2*f<around*|(|t|)>*t|\<wide-squnderbrace\>><rsub|=0>**<wide|Q|~><rsub|2><around*|[|E,F+I|]>*\<mathd\>t>>|<row|<cell|>|<cell|=>|<cell|C<rsub|1>*<wide|Q|~><rsub|2><around*|(|E|)>+C<rsub|2>*<wide|Q|~><rsub|2><around*|(|F+I|)>.>>>>
  </eqnarray*>

  And the limit energy is then

  <\equation*>
    \<cal-I\><rsub|v\<nospace\>K><rsup|\<theta\>><around*|(|u,v|)>=<frac|C<rsub|1>*\<theta\>|2>*<big|int><rsub|\<omega\>><wide|Q|~><rsub|2><around|(|<value|grs>
    u+<tfrac|1|2>*\<nabla\>v\<otimes\>\<nabla\>v|)>+<frac|C<rsub|2>|2>*<big|int><rsub|\<omega\>><wide|Q|~><rsub|2><around*|(|\<nabla\><rsup|2>
    v-I|)>.
  </equation*>

  One particular instance is having <em|<math|Q<rsub|2>> independent of
  <math|t>>, i.e. the <strong|homogeneous case>
  <math|<wide|Q|~><rsub|2><around*|(|A|)>=Q<rsub|2><around*|(|A|)>>, and
  <math|f\<equiv\>1>. Then

  <\equation>
    <label|eq:energy-btI>\<cal-I\><rsub|v\<nospace\>K><rsup|\<theta\>><around*|(|u,v|)>=<frac|\<theta\>|2>*<big|int><rsub|\<omega\>>Q<rsub|2><around|(|<value|grs>
    u+<tfrac|1|2>*\<nabla\>v\<otimes\>\<nabla\>v|)>+<frac|1|24>*<big|int><rsub|\<omega\>>Q<rsub|2><around*|(|\<nabla\><rsup|2>
    v-I|)>.
  </equation>

  Analogously, in this setting:

  <\equation*>
    \<cal-I\><rsub|l\<nospace\>v\<nospace\>K><around*|(|u,v|)>=<frac|1|2>*<big|int><rsub|\<omega\>>Q<rsub|2><around|(|<value|grs>
    u|)>+<frac|1|24>*<big|int><rsub|\<omega\>>Q<rsub|2><around*|(|\<nabla\><rsup|2>
    v-I|)>.
  </equation*>

  These functionals, where the elastic coefficients do not depend on the
  out-of-plane component, can model for instance a single-layer material
  under thermal stress, see Figure <reference|fig:thermal-stress> and the
  discussion leading to it. We will be mostly studying the energy
  <eqref|eq:energy-btI> as a function of <math|\<theta\>>, in particular in
  Chapters <reference|chap:minimisers> and <reference|chap:numerics> when we
  investigate minimal configurations analytically and numerically.

  <paragraph*|General <math|Q<rsub|2><around*|(|t,\<cdot\>|)>>>If we do not
  assume anything about the dependency of <math|Q<rsub|2>> on <math|t>, all
  we can say is:

  <\eqnarray*>
    <tformat|<table|<row|<cell|<wide|Q|\<wide-bar\>><rsub|2><around*|(|E,F|)>>|<cell|=>|<cell|<big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>Q<rsub|2><around*|(|t,E+t*<around*|(|F+I|)>|)>*\<mathd\>t>>|<row|<cell|>|<cell|=>|<cell|<big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>Q<rsub|2><around*|(|t,E|)>*\<mathd\>t+<big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>t<rsup|2>*Q<rsub|2><around*|(|t,F+I|)>*\<mathd\>t>>|<row|<cell|>|<cell|>|<cell|<space|1em>+<big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>2*t*Q<rsub|2><around*|[|t,E,F+I|]>*\<mathd\>t.>>>>
  </eqnarray*>

  So that the limit energy for <math|\<alpha\>=3> is

  <\eqnarray*>
    <tformat|<table|<row|<cell|\<cal-I\><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|u,v|)>>|<cell|=>|<cell|<frac|\<theta\>|2>*<big|int><rsub|\<Omega\><rsub|1>>Q<rsub|2><around|(|x<rsub|3>,<value|grs>
    u+<tfrac|1|2>*\<nabla\>v\<otimes\>\<nabla\>v|)>*\<mathd\>x+<frac|1|2>*<big|int><rsub|\<Omega\><rsub|1>>x<rsub|3><rsup|2>*Q<rsub|2><around*|(|x<rsub|3>,\<nabla\><rsup|2>
    v-I|)>*\<mathd\>x>>|<row|<cell|>|<cell|>|<cell|<space|1em>-<sqrt|\<theta\>>*<big|int><rsub|\<Omega\><rsub|1>>x<rsub|3>*Q<rsub|2><around*|[|x<rsub|3>,<value|grs>
    u+<tfrac|1|2>*\<nabla\>v\<otimes\>\<nabla\>v,\<nabla\><rsup|2>
    v-I|]>*\<mathd\>x.>>>>
  </eqnarray*>

  And if <math|\<alpha\>\<gtr\>3>:

  <\eqnarray*>
    <tformat|<table|<row|<cell|\<cal-I\><rsub|l\<nospace\>v\<nospace\>K><around*|(|u,v|)>>|<cell|=>|<cell|<frac|1|2>*<big|int><rsub|\<Omega\><rsub|1>>Q<rsub|2><around|(|x<rsub|3>,<value|grs>
    u|)>*\<mathd\>x+<frac|1|2>*<big|int><rsub|\<Omega\><rsub|1>>x<rsub|3><rsup|2>*Q<rsub|2><around*|(|x<rsub|3>,\<nabla\><rsup|2>
    v-I|)>*\<mathd\>x>>|<row|<cell|>|<cell|>|<cell|<space|1em>-<big|int><rsub|\<Omega\><rsub|1>>x<rsub|3>*Q<rsub|2><around*|[|x<rsub|3>,<value|grs>
    u,\<nabla\><rsup|2> v-I|]>*\<mathd\>x.>>>>
  </eqnarray*>

  A particular case of this situation is a bundle of plates modelled by a
  piecewise constant (wrt. <math|t>) form
  <math|Q<rsub|2><around*|(|t,A|)>=<big|sum><rsub|j=1><rsup|m><value|chi*><rsub|<around*|[|a<rsub|j-1>,a<rsub|j>|)>><around*|(|t|)>*Q<rsub|2><rsup|j><around*|(|A|)>>.
  By the previous computation the limit energy for <math|\<alpha\>=3> will be

  <\eqnarray*>
    <tformat|<table|<row|<cell|\<cal-I\><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|u,v|)>>|<cell|=>|<cell|<frac|\<theta\>|2>*<big|sum><rsub|j=1><rsup|m><big|int><rsub|\<omega\>><around*|(|a<rsub|j>-a<rsub|j-1>|)>*Q<rsup|j><rsub|2><around|(|<value|grs>
    u+<tfrac|1|2>*\<nabla\>v\<otimes\>\<nabla\>v|)>*\<mathd\>x<rprime|'>>>|<row|<cell|>|<cell|>|<cell|<space|1em>+<frac|1|2>*<big|sum><rsub|j=1><rsup|m><big|int><rsub|\<omega\>>\<alpha\><rsub|j>*Q<rsub|2><rsup|j><around*|(|\<nabla\><rsup|2>
    v-I|)>*\<mathd\>x<rprime|'>>>|<row|<cell|>|<cell|>|<cell|<space|1em>-<sqrt|\<theta\>>*<big|sum><rsub|j=1><rsup|m><big|int><rsub|\<omega\>>\<beta\><rsub|j>*Q<rsub|2><rsup|j><around*|[|<value|grs>
    u+<tfrac|1|2>*\<nabla\>v\<otimes\>\<nabla\>v,\<nabla\><rsup|2>
    v-I|]>*\<mathd\>x<rprime|'>,>>>>
  </eqnarray*>

  where <math|\<alpha\><rsub|j>=<around*|(|a<rsup|3><rsub|j>-a<rsub|j-1><rsup|3>|)>/3>
  and <math|\<beta\><rsub|j>=<around*|(|a<rsup|2><rsub|j>-a<rsup|2><rsub|j-1>|)>/2>.
  For <math|\<alpha\>\<gtr\>3> we obtain an analogous functional with the
  membrane strain lacking the nonlinearity
  <math|<tfrac|1|2>*\<nabla\>v\<otimes\>\<nabla\>v>. Notice however the third
  sum of mixed terms. Their presence makes establishing lower bounds
  difficult without additional assumptions, thus precluding us from showing
  e.g. uniqueness of minimisers in any range of <math|\<theta\>> (cf. Chapter
  <reference|chap:minimisers>).

  <section|<math|\<Gamma\>>-convergence of the
  hierarchy><label|sec:gamma-convergence-hierarchy>

  This subsection proves the lower (Theorem <reference|thm:lower-bound>) and
  upper bounds (Theorems <reference|thm:upper-bound-lki>,
  <reference|thm:upper-bound-vk> and <reference|thm:upper-bound-lvk>)
  required for deriving the hierarchy of models in Theorem
  <reference|thm:gamma-hierarchy>.

  An important result of <cite|friesecke_hierarchy_2006> is that for small
  <math|h\<gtr\>0> deformations <math|y<rsup|h>> of finite scaled energy are,
  up to rigid motions, roughly the trivial map
  <math|<around*|(|x<rprime|'>,x<rsub|3>|)>\<mapsto\><around*|(|x<rprime|'>,h*x<rsub|3>|)>>.
  The factor by which they fail to (almost) be the identity is essential for
  the linearisation step in the proof below as well as for the identification
  of the limiting strains of weakly convergent sequences of scaled
  displacements. We must account for these rigid motions if compactness is to
  be achieved, in particular because deformations might \Pwander to
  infinity\Q without altering the elastic energy. Lemmas
  <reference|lem:approx-rotations> and <reference|lem:identification-limiting-strain>
  gather these ideas more precisely. In particular, the last statement of
  <reference|lem:approx-rotations> provides the required compactness.

  Recall that we are always using weak convergence in the spaces
  <math|X<rsub|\<alpha\>>>.

  <\theorem>
    <label|thm:lower-bound><dueto|Lower bounds>Let
    <math|\<alpha\>\<in\><around*|(|2,3|)>>. if
    <math|<around*|(|y<rsup|h>|)><rsub|h\<gtr\>0>\<subset\>Y> is a sequence
    <math|P<rsup|h><rsub|\<alpha\>>>-converging to
    <math|v\<in\>X<rsub|\<alpha\>>>, then

    <\equation*>
      <below|linf|h\<rightarrow\>0> \<cal-I\><rsub|\<alpha\>><rsup|h><around*|(|y<rsup|h>|)>\<geqslant\>\<cal-I\><rsub|l\<nospace\>K\<nospace\>i><around*|(|v|)><rsup|>.
    </equation*>

    Now let <math|\<alpha\>=3> . If <math|<around*|(|y<rsup|h>|)><rsub|h\<gtr\>0>\<subset\>Y>
    is a sequence <math|P<rsup|h><rsub|\<theta\>>>-converging to
    <math|<around*|(|u,v|)>\<in\>X<rsub|\<alpha\>>>, then for all
    <math|\<theta\>\<gtr\>0>

    <\equation*>
      <below|linf|h\<rightarrow\>0> <frac|1|\<theta\>>*\<cal-I\><rsub|\<alpha\>><rsup|h><around*|(|y<rsup|h>|)>\<geqslant\>\<cal-I\><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|u,v|)><rsup|>.
    </equation*>

    Finally, let <math|\<alpha\>\<gtr\>3>. If
    <math|<around*|(|y<rsup|h>|)><rsub|h\<gtr\>0>\<subset\>Y> is a sequence
    <math|P<rsup|h><rsub|\<alpha\>>>-converging to
    <math|<around*|(|u,v|)>\<in\>X<rsub|\<alpha\>>>, then

    <\equation*>
      <below|linf|h\<rightarrow\>0> \<cal-I\><rsub|\<alpha\>><rsup|h><around*|(|y<rsup|h>|)>\<geqslant\>\<cal-I\><rsub|l\<nospace\>v\<nospace\>K><around*|(|u,v|)><rsup|>.
    </equation*>
  </theorem>

  <\proof>
    If <math|\<alpha\>=3>, we define <math|<wide|B|~><rsup|h>\<assign\><sqrt|\<theta\>>*B<rsup|h>>
    and <math|<wide|B|~>=<sqrt|\<theta\>>*B>, otherwise
    <math|<wide|B|~>\<assign\>B> and <math|<wide|B|~><rsup|h>\<assign\>B<rsup|h>>.
    Following closely the techniques in <cite|friesecke_theorem_2002|friesecke_hierarchy_2006|schmidt_minimal_2007|schmidt_plate_2007>
    we use a Taylor expansion of the energy around the identity (which allows
    us to cancel or identify its lower order terms). For this we must an
    approximation by rotations and work in adequate sets where there is
    control over higher order terms.

    <\step|Approximation by rotations>
      Recall that, as seen in Lemma <reference|lem:ph-continuous> we are
      working with the corrected deformations

      <\equation*>
        <wide|y|~><rsup|h>\<assign\><around*|(|<wide|R|\<wide-bar\>><rsup|h>|)><rsup|\<top\>>*y<rsup|h>-c<rsup|h>.
      </equation*>

      which we do not relabel. Instead we use again <math|y<rsup|h>> for
      these functions. By Lemma <reference|lem:approx-rotations> there exist
      rotations <math|R<rsup|h>:\<omega\>\<rightarrow\>SO<around*|(|3|)>>
      (extended constantly along <math|x<rsub|3>> to all of
      <math|\<Omega\><rsub|1>> outside <math|\<omega\>\<times\><around*|{|0|}>>)
      which approximate <math|\<nabla\><rsub|h> y<rsup|h>> in
      <math|L<rsup|2><around*|(|\<Omega\><rsub|1>|)>> and are close to the
      identity, as required for the identification of the limiting strain in
      Lemma <reference|lem:identification-limiting-strain>.
    </step>

    <\step|Rewriting of the deformation gradient>
      The functions

      <\equation*>
        G<rsup|h>\<assign\><frac|<around*|(|R<rsup|h>|)><rsup|\<top\>>*\<nabla\><rsub|h>
        y<rsup|h>-I|h<rsup|\<alpha\>-1>>
      </equation*>

      are uniformly bounded in <math|L<rsup|2>> by invariance of the norm by
      rotations:

      <\eqnarray*>
        <tformat|<table|<row|<cell|<around*|\<\|\|\>|G<rsup|h>|\<\|\|\>><rsub|0,2,\<Omega\><rsub|1>>>|<cell|=>|<cell|h<rsup|1-\<alpha\>>*<around*|\<\|\|\>|<around*|(|R<rsup|h>|)><rsup|\<top\>>*\<nabla\><rsub|h>
        y<rsup|h>-I|\<\|\|\>><rsub|0,2,\<Omega\><rsub|1>>>>|<row|<cell|>|<cell|=>|<cell|h<rsup|1-\<alpha\>>*<around*|\<\|\|\>|\<nabla\><rsub|h>
        y<rsup|h>-R<rsup|h>|\<\|\|\>><rsub|0,2,\<Omega\><rsub|1>>\<leqslant\>C.<eq-number><label|eq:Gh-bounded>>>>>
      </eqnarray*>

      \ Now, by the frame invariance of <math|W<rsup|h><around*|(|x<rsub|3>,\<cdot\>|)>>

      <\eqnarray*>
        <tformat|<table|<row|<cell|W<rsup|h><around*|(|x<rsub|3>,\<nabla\><rsub|h>
        y<rsup|h>|)>>|<cell|=>|<cell|W<rsup|h><around*|(|x<rsub|3>,<around*|(|R<rsup|h>|)><rsup|\<top\>>*\<nabla\><rsub|h>
        y<rsup|h>|)>>>|<row|<cell|>|<cell|=>|<cell|W<rsub|0><around*|(|x<rsub|3>,<around*|(|R<rsup|h>|)><rsup|\<top\>>*\<nabla\><rsub|h>
        y<rsup|h>*<around*|(|I+h<rsup|\<alpha\>-1>*<wide|B|~><rsup|h><around*|(|x<rsub|3>|)>|)>|)>>>|<row|<cell|>|<cell|=>|<cell|W<rsub|0><around*|(|x<rsub|3>,I+h<rsup|\<alpha\>-1>*A<rsup|h>|)>,<eq-number><label|eq:Ah-introduced>>>>>
      </eqnarray*>

      where we have set

      <\eqnarray*>
        <tformat|<table|<row|<cell|A<rsup|h><around*|(|x|)>>|<cell|\<assign\>>|<cell|<frac|<around*|(|R<rsup|h>|)><rsup|\<top\>>*\<nabla\><rsub|h>*y<rsup|h><around*|(|x|)>-I|h<rsup|\<alpha\>-1>>+<around*|(|R<rsup|h>|)><rsup|\<top\>>*\<nabla\><rsub|h>
        y<rsup|h><around*|(|x|)>*<wide|B|~><rsup|h><around*|(|x<rsub|3>|)>>>|<row|<cell|>|<cell|=>|<cell|G<rsup|h>+<around*|(|R<rsup|h>|)><rsup|\<top\>>*\<nabla\><rsub|h>
        y<rsup|h>*<wide|B|~><rsup|h>.>>>>
      </eqnarray*>
    </step>

    <\step|Cutoff function>
      We will be expanding <math|W<rsub|0><around*|(|x<rsub|3>,I+h<rsup|\<alpha\>-1>*A<rsup|h>|)>>
      around <math|I>, but in order to apply the Taylor expansion
      successfully we need to stay where <math|W<rsub|0>> is twice
      differentiable, that is we must control <math|dist
      <around*|(|I+h<rsup|\<alpha\>-1>*A<rsup|h>,SO<around*|(|3|)>|)>>. We
      achieve this by multiplying with a cutoff function
      <math|<value|chi*><rsup|h>>, defined as the characteristic function of
      the \Pgood set\Q <math|<around*|{|x\<in\>\<Omega\><rsub|1>:<around*|\||G<rsup|h>|\|>\<leqslant\>h<rsup|<frac*|-1|2>>|}>>.
      Here we have:

      <\equation*>
        h<rsup|<frac*|1|2>>\<gg\>h<rsup|\<alpha\>-<frac*|3|2>>\<geqslant\><value|chi*><rsup|h>*<around*|\||h<rsup|\<alpha\>-1>*G<rsup|h>|\|>=<value|chi*><rsup|h>*<around*|\||<around*|(|R<rsup|h>|)><rsup|\<top\>>*\<nabla\><rsub|h>
        y<rsup|h>-I|\|>=<value|chi*><rsup|h>*<around*|\||\<nabla\><rsub|h>
        y<rsup|h>-R<rsup|h>|\|>,
      </equation*>

      which, because <math|<around*|\||R<rsup|h>|\|>\<equiv\><sqrt|3>>,
      implies that <math|<value|chi*><rsup|h>*<around*|\||\<nabla\><rsub|h>
      y<rsup|h>|\|>\<leqslant\>C.> Consequently, since the
      <math|<wide|B|~><rsup|h>> are uniformly bounded as well:

      <\eqnarray*>
        <tformat|<table|<row|<cell|<value|chi*><rsup|h>*<around*|\||h<rsup|\<alpha\>-1>*A<rsup|h>|\|>>|<cell|=>|<cell|<value|chi*><rsup|h>*<around*|\||h<rsup|\<alpha\>-1>*G<rsup|h>+h<rsup|\<alpha\>-1>*<around*|(|R<rsup|h>|)><rsup|\<top\>>*\<nabla\><rsub|h>
        y<rsup|h>*<wide|B|~><rsup|h>|\|>>>|<row|<cell|>|<cell|\<leqslant\>>|<cell|<value|chi*><rsup|h>*<around*|\||h<rsup|\<alpha\>-1>*G<rsup|h>|\|>+\<cal-O\><around*|(|h<rsup|\<alpha\>-1>|)>>>|<row|<cell|>|<cell|=>|<cell|o<around*|(|h<rsup|<frac*|1|2>>|)>,<eq-number><label|eq:est-hA>>>>>
      </eqnarray*>

      and then

      <\equation*>
        dist <around*|(|I+h<rsup|\<alpha\>-1>*<value|chi*><rsup|h>*A<rsup|h>,SO<around*|(|3|)>|)>\<leqslant\><around*|\||I+h<rsup|\<alpha\>-1>*<value|chi*><rsup|h>*A<rsup|h>-I|\|>=o<around*|(|h<rsup|<frac*|1|2>>|)>,
      </equation*>

      so in the good sets we may indeed expand around <math|I> for small
      values of <math|h>. Now, the sequence
      <math|<around*|(|G<rsup|h>|)><rsub|h\<gtr\>0>> is bounded in
      <math|L<rsup|2>> by <eqref|eq:Gh-bounded> so we may extract a
      subsequence converging weakly in <math|L<rsup|2>> to some
      <math|G\<in\>L<rsup|2><around*|(|\<Omega\><rsub|1>|)>>, which we
      consider from now on without relabelling.<\footnote>
        By Remark <reference|rem:subsequences-for-lower-bounds> this does not
        affect the lower bound.
      </footnote> Furthermore the sequence
      <math|<around*|(|<value|chi*><rsup|h>|)><rsub|h\<gtr\>0>> is
      essentially bounded and <math|<value|chi*><rsup|h>\<rightarrow\>1> in
      measure in <math|\<Omega\><rsub|1>> (we say that the
      <math|<value|chi*><rsup|h>> <em|converge boundedly in measure> to 1,
      see Appendix <reference|sec:mackey>). Indeed
      <math|<around*|\||<around*|{|<around*|\||<value|chi*><rsup|h>-1|\|>\<gtr\>\<varepsilon\>|}>|\|>=<around*|\||<around*|{|<around*|\||G<rsup|h>|\|>\<gtr\>h<rsup|-1/2>|}>|\|>\<rightarrow\>0<text|
      as >h\<rightarrow\>0> because <math|<around*|\<\|\|\>|G<rsup|h>|\<\|\|\>><rsub|0,2,\<Omega\><rsub|1>>\<leqslant\>C>
      uniformly. Consequently (Lemma <reference|lem:using-mackey-convergence>)
      we have

      <\equation*>
        <value|chi*><rsup|h>*G<rsup|h>\<rightharpoonup\>G<text| in
        >L<rsup|2><around*|(|\<Omega\><rsub|1>|)>.
      </equation*>

      Analogously, the sequence <math|<around*|(|<value|chi*><rsup|h>*<wide|B|~><rsup|h>|)><rsub|h\<gtr\>0>>
      is essentially bounded and converges in measure to <math|<wide|B|~>>
      because <math|<around*|\||<around*|{|<around*|\||<value|chi*><rsup|h>*<wide|B|~><rsup|h>-<wide|B|~>|\|>\<gtr\>\<varepsilon\>|}>|\|>\<leqslant\><around*|\||<around*|{|<around*|\||<wide|B|~><rsup|h>-<wide|B|~>|\|>\<gtr\>\<varepsilon\>|}>|\|>+<around*|\||<around*|{|<value|chi*><rsup|h>=0|}>\<cap\><around*|{|<around*|\||<wide|B|~><rsup|>|\|>\<gtr\>\<varepsilon\>|}>|\|>\<rightarrow\>0>.
      Hence, using again the strong convergence
      <math|<around*|(|R<rsup|h>|)><rsup|\<top\>>*\<nabla\><rsub|h>
      y<rsup|h>\<rightarrow\>I> in <math|L<rsup|2><around*|(|\<Omega\><rsub|1>|)>>
      (Lemma <reference|lem:approx-rotations>):

      <\equation*>
        <around*|(|R<rsup|h>|)><rsup|\<top\>>*\<nabla\><rsub|h>
        y<rsup|h>*<value|chi*><rsup|h>*<wide|B|~><rsup|h>\<rightharpoonup\><wide|B|~><text|
        in >L<rsup|2><around*|(|\<Omega\><rsub|1>|)>.
      </equation*>

      So we conclude

      <\equation>
        <label|eq:convergence-Ah><value|chi*><rsup|h>*A<rsup|h>\<rightharpoonup\>A\<assign\>G+<wide|B|~><text|
        in >L<rsup|2><around*|(|\<Omega\><rsub|1>|)>.
      </equation>
    </step>

    <\step|Taylor expansion>
      Because <math|W<rsub|0><around*|(|x<rsub|3>,\<cdot\>|)><rsub|\|SO<around*|(|3|)>>\<equiv\>0>,
      for any fixed <math|x<rsub|3>> the lower order terms of its Taylor
      expansion

      <\equation*>
        W<rsub|0><around*|(|x<rsub|3>,I+E|)>=W<rsub|0><around*|(|x<rsub|3>,I|)>+D
        W<rsub|0><around*|(|x<rsub|3>,I|)><around*|[|E|]>+<frac|1|2>*D<rsup|2>W<rsub|0><around*|(|x<rsub|3>,I|)><around*|[|E,E|]>+o<around*|(|<around*|\||E|\|><rsup|2>|)>
      </equation*>

      vanish and we have (for small enough <math|h>, as explained above)

      <\equation*>
        W<rsub|0><around*|(|x<rsub|3>,I+h<rsup|\<alpha\>-1>*<value|chi*><rsup|h>*A<rsup|h>|)>=<frac|1|2>*Q<rsub|3><around*|(|x<rsub|3>,h<rsup|\<alpha\>-1>*<value|chi*><rsup|h>*A<rsup|h>|)>+\<eta\><rsup|h><around*|(|x<rsub|3>,h<rsup|\<alpha\>-1>*<value|chi*><rsup|h>A<rsup|h>|)>,
      </equation*>

      where <math|\<eta\><rsup|h><around*|(|x<rsub|3>,h<rsup|\<alpha\>-1>*<value|chi*><rsup|h>*A<rsup|h>|)>=o<around*|(|h<rsup|2*\<alpha\>-2><around*|\||<value|chi*><rsup|h>*A<rsup|h>|\|><rsup|2>|)>>
      represents the higher order terms. Defining the uniform bound

      <\equation*>
        \<omega\><around*|(|s|)>\<assign\><below|ess
        sup|-1\<leqslant\>2*r\<leqslant\>1>
        <below|sup|<around*|\||M|\|>\<leqslant\>s>
        <around*|\||\<eta\><rsup|h><around*|(|r,M|)>|\|>,
      </equation*>

      we have <math|\<omega\><around*|(|s|)>=o<around*|(|s<rsup|2>|)>> by our
      Assumption <reference|main-assumptions>.<reference|assumption:modulus>,
      and integrating over the rescaled domain <math|\<Omega\><rsub|1>> we
      obtain the estimate:

      <\eqnarray*>
        <tformat|<cwith|1|1|1|1|cell-row-span|1>|<cwith|1|1|1|1|cell-col-span|3>|<cwith|1|1|1|1|cell-halign|l>|<cwith|1|1|1|1|cell-hyphen|n>|<table|<row|<cell|<space|1.5em><frac|1|h<rsup|2*\<alpha\>-2>>*<big|int><rsub|\<Omega\><rsub|1>>W<rsup|h><around*|(|x<rsub|3>,\<nabla\><rsub|h>
        y<rsup|h>|)>*\<mathd\>x>|<cell|>|<cell|>>|<row|<cell|<application-space|1em>>|<cell|<above|\<geqslant\>|<eqref|eq:Ah-introduced>>>|<cell|<frac|1|h<rsup|2*\<alpha\>-2>>*<big|int><rsub|\<Omega\><rsub|1>>W<rsup|h><around*|(|x<rsub|3>,I+<value|chi*><rsup|h>*h<rsup|\<alpha\>-1>*A<rsup|h>|)>*\<mathd\>x>>|<row|<cell|>|<cell|\<geqslant\>>|<cell|<frac|1|h<rsup|2*\<alpha\>-2>>*<big|int><rsub|\<Omega\><rsub|1>><frac|h<rsup|2*\<alpha\>-2>|2>*Q<rsub|3><around*|(|x<rsub|3>,<value|chi*><rsup|h>*A<rsup|h>|)>-\<omega\><around*|(|<around*|\||h<rsup|\<alpha\>-1>*<value|chi*><rsup|h>*A<rsup|h>|\|>|)>*\<mathd\>x>>|<row|<cell|>|<cell|=>|<cell|<frac|1|2>*<big|int><rsub|\<Omega\><rsub|1>>Q<rsub|3><around*|(|x<rsub|3>,<value|chi*><rsup|h>*A<rsup|h>|)>-<frac|1|h<rsup|2*\<alpha\>-2>>*<big|int><rsub|\<Omega\><rsub|1>>\<omega\><around*|(|<around*|\||h<rsup|\<alpha\>-1>*<value|chi*><rsup|h>*A<rsup|h>|\|>|)>*\<mathd\>x.<eq-number><label|eq:first-est>>>>>
      </eqnarray*>
    </step>

    <\step|The limit inferior>
      In order to pass to the limit, for the first integral on the right hand
      side of <eqref|eq:first-est> we use that <math|Q<rsub|3>> is positive
      semidefinite, therefore convex and continuous, and the integral is
      w.s.l.s.c. <cite|dacorogna_direct_2007>. For the second integral we use
      again Assumption <reference|main-assumptions>.<reference|assumption:modulus>
      and the fact that <math|<around*|\||h<rsup|\<alpha\>-1>*<value|chi*><rsup|h>*A<rsup|h>|\|>\<leqslant\>h<rsup|<frac*|1|2>>>
      to obtain the bound (uniform over <math|\<Omega\><rsub|1>>):

      <\equation*>
        <frac|\<omega\><around*|(|<around*|\||h<rsup|\<alpha\>-1>*<value|chi*><rsup|h>*A<rsup|h>|\|>|)>|<around*|\||h<rsup|\<alpha\>-1>*<value|chi*><rsup|h>*A<rsup|h>|\|><rsup|2>>\<leqslant\><below|sup|<around*|\||s|\|>\<leqslant\>h<rsup|1/2>>
        <frac|\<omega\><around*|(|s|)>|s<rsup|2>>\<longrightarrow\>0<text| as
        >h\<rightarrow\>0.
      </equation*>

      But then, because <math|<value|chi*><rsup|h>*A<rsup|h>> converges
      weakly in <math|L<rsup|2>>, we have
      <math|<around*|\<\|\|\>|<value|chi*><rsup|h>*A<rsup|h>|\<\|\|\>><rsub|0,2,\<Omega\><rsub|1>><rsup|2>\<leqslant\>C>
      and

      <\eqnarray*>
        <tformat|<table|<row|<cell|<frac|1|h<rsup|2*\<alpha\>-2>>*<big|int><rsub|\<Omega\><rsub|1>>\<omega\><around*|(|<around*|\||h<rsup|\<alpha\>-1>*<value|chi*><rsup|h>*A<rsup|h>|\|>|)>*\<mathd\>x>|<cell|=>|<cell|<big|int><rsub|\<Omega\><rsub|1>><frac|\<omega\><around*|(|<around*|\||h<rsup|\<alpha\>-1>*<value|chi*><rsup|h>*A<rsup|h>|\|>|)>|<around*|\||h<rsup|\<alpha\>-1>*<value|chi*><rsup|h>*A<rsup|h>|\|><rsup|2>>*<frac|<around*|\||h<rsup|\<alpha\>-1>*<value|chi*><rsup|h>*A<rsup|h>|\|><rsup|2>|h<rsup|2*\<alpha\>-2>>*\<mathd\>x>>|<row|<cell|>|<cell|\<leqslant\>>|<cell|<below|sup|<around*|\||s|\|>\<leqslant\>h<rsup|1/2>>
        <frac|\<omega\><around*|(|s|)>|s<rsup|2>><wide*|<big|int><rsub|\<Omega\><rsub|1>><around*|\||<value|chi*><rsup|h>*A<rsup|h>|\|><rsup|2>*\<mathd\>x|\<wide-squnderbrace\>><rsub|<text|uniformly
        bded.>>\<longrightarrow\>0>>>>
      </eqnarray*>

      <text| as ><math|h\<rightarrow\>0>. Taking the <math|lim inf> at both
      sides of <eqref|eq:first-est> we have:

      <\eqnarray*>
        <tformat|<cwith|1|1|1|1|cell-col-span|3>|<cwith|1|1|1|1|cell-halign|l>|<cwith|1|1|1|1|cell-hyphen|n>|<table|<row|<cell|<application-space|5em><below|linf|h\<rightarrow\>0>
        <frac|1|h<rsup|2*\<alpha\>-2>>*<big|int><rsub|\<Omega\><rsub|1>>W<rsup|h><around*|(|x<rsub|3>,\<nabla\><rsub|h>
        y<rsup|h>|)>*\<mathd\>x>|<cell|>|<cell|>>|<row|<cell|>|<cell|\<geqslant\>>|<cell|<below|linf
        |h\<rightarrow\>0> <frac|1|2>*<big|int><rsub|\<Omega\><rsub|1>>Q<rsub|3><around*|(|x<rsub|3>,<value|chi*><rsup|h>*A<rsup|h>|)>*\<mathd\>x>>|<row|<cell|>|<cell|>|<cell|<application-space|2em>-<below|lim|h\<rightarrow\>0>
        <frac|1|h<rsup|2*\<alpha\>-2>>*<big|int><rsub|\<Omega\><rsub|1>>\<omega\><around*|(|<around*|\||h<rsup|\<alpha\>-1>*A<rsup|h>|\|>|)>*\<mathd\>x>>|<row|<cell|>|<cell|\<geqslant\>>|<cell|<frac|1|2>*<big|int><rsub|\<Omega\><rsub|1>>Q<rsub|3><around*|(|x<rsub|3>,G+<wide|B|~>|)>*\<mathd\>x>>|<row|<cell|>|<cell|\<geqslant\>>|<cell|<frac|1|2>*<big|int><rsub|\<Omega\><rsub|1>>Q<rsub|2><around*|(|x<rsub|3>,<wide|G|\<check\>>+<wide|<wide|B|~>|\<check\>>|)>*\<mathd\>x,>>>>
      </eqnarray*>

      where the last estimate follows trivially from the definition of
      <math|Q<rsub|2>>.

      <no-indent><strong|If <math|\<alpha\>\<gtr\>3>>, by Lemma
      <reference|lem:identification-limiting-strain> the limiting strain
      <math|<wide|G|\<check\>>> has the representation

      <\equation*>
        <wide|G|\<check\>><around*|(|x|)>=G<rsub|0><around*|(|x<rprime|'>|)>+x<rsub|3>*G<rsub|1><around*|(|x<rprime|'>|)>,
      </equation*>

      with <math|G<rsub|1>> and <math|sym G<rsub|0>> given respectively by
      <eqref|def:G1> and <eqref|def:G0> as:

      <\equation*>
        G<rsub|1>=<choice|<tformat|<cwith|1|-1|1|1|cell-halign|r>|<cwith|2|2|2|2|cell-row-span|1>|<cwith|2|2|2|2|cell-col-span|2>|<table|<row|<cell|-<sqrt|\<theta\>>*\<nabla\><rsup|2>v>|<cell|<text|if>>|<cell|\<alpha\>=3,>>|<row|<cell|-\<nabla\><rsup|2>v>|<cell|<text|else,>>|<cell|>>>>>
      </equation*>

      <\equation*>
        sym G<rsub|0>=<choice|<tformat|<cwith|1|-1|1|1|cell-halign|r>|<table|<row|<cell|\<theta\>*<around*|(|<value|grs>u+<tfrac|1|2>*\<nabla\>v\<otimes\>\<nabla\>v|)>>|<cell|<text|if>>|<cell|\<alpha\>=3,>>|<row|<cell|<value|grs>u>|<cell|<text|if>>|<cell|\<alpha\>\<gtr\>3,>>>>>
      </equation*>

      We plug both into the last integral and use the fact that
      <math|Q<rsub|2><around*|(|x<rsub|3>,\<cdot\>|)>> vanishes on
      antisymmetric matrices to obtain

      <\eqnarray*>
        <tformat|<cwith|1|1|1|1|cell-row-span|1>|<cwith|1|1|1|1|cell-col-span|3>|<cwith|1|1|1|1|cell-hyphen|n>|<cwith|1|1|1|1|cell-halign|l>|<table|<row|<cell|<application-space|5em><below|linf|h\<rightarrow\>0>
        <frac|1|h<rsup|2*\<alpha\>-2>>*<big|int><rsub|\<Omega\><rsub|1>>W<rsup|h><rsub|\<alpha\>><around*|(|x<rsub|3>,\<nabla\><rsub|h>
        y<rsup|h>|)>*\<mathd\>x>|<cell|>|<cell|>>|<row|<cell|>|<cell|\<geqslant\>>|<cell|<frac|1|2>*<big|int><rsub|\<Omega\><rsub|1>>Q<rsub|2><around*|(|x<rsub|3>,G<rsub|0><around*|(|x<rprime|'>|)>|\<nobracket\>>+x<rsub|3>*G<rsub|1><around*|(|x<rprime|'>|)><around|\<nobracket\>|+<wide|<wide|B|~>|\<check\>><around*|(|x<rsub|3>|)>|)>*\<mathd\>x<application-space|1em>>>|<row|<cell|>|<cell|=>|<cell|<frac|1|2>*<big|int><rsub|\<omega\>><wide|Q|\<wide-bar\>><rsub|2><around*|(|sym
        G<rsub|0>,G<rsub|1>|)>*\<mathd\>x<rprime|'>.>>>>
      </eqnarray*>

      <no-indent><strong|If <math|\<alpha\>=3>>, using <eqref|def:G1> and
      <eqref|def:G0> again and the same computation we have:

      <\equation*>
        <below|linf|h\<rightarrow\>0> <frac|1|\<theta\>*h<rsup|2*\<alpha\>-2>>*<big|int><rsub|\<Omega\><rsub|1>>W<rsup|h><rsub|\<alpha\>><around*|(|x<rsub|3>,\<nabla\><rsub|h>
        y<rsup|h>|)>*\<mathd\>x\<geqslant\><frac|1|2>*<big|int><rsub|\<omega\>><wide|Q|\<wide-bar\>><rsub|2><around*|(|sym
        G<rsub|0>,G<rsub|1>|)>*\<mathd\>x<rprime|'>.
      </equation*>

      \;

      <no-indent><strong|If <math|\<alpha\>\<in\><around*|(|2,3|)>>>, then
      <math|sym G<rsub|0>> is unknown, so we must further relax the
      integrand. With the definition of <math|<wide|Q|\<wide-bar\>><rsub|2><rsup|\<star\>>>
      we see that the final integral above is

      <\equation*>
        <frac|1|2>*<big|int><rsub|\<Omega\><rsub|1>>Q<rsub|2><around*|(|x<rsub|3>,G<rsub|0>-x<rsub|3>\<nabla\><rsup|2>v+<wide|B|\<check\>>|)>*\<mathd\>x\<geqslant\><frac|1|2>*<big|int><rsub|\<omega\>><wide|Q|\<wide-bar\>><rsup|\<star\>><rsub|2><around*|(|\<nabla\><rsup|2>v|)>*\<mathd\>x<rprime|'>.
      </equation*>
    </step>
  </proof>

  We proceed now with the computation of the recovery sequences for each of
  the three regimes discussed.

  <\theorem>
    <label|thm:upper-bound-lki><dueto|Upper bound, linearised Kirchhoff
    regime>Assume <math|\<omega\>> is convex, let
    <math|\<alpha\>\<in\><around*|(|2,3|)>>,
    <math|v\<in\>X<rsub|\<alpha\>>\<assign\>W<rsup|1,2><around*|(|\<omega\>|)>>
    and\ 

    <\equation*>
      P<rsup|h><rsub|\<alpha\>><around*|(|y<rsup|h>|)><around*|(|x<rprime|'>|)>\<assign\><frac|1|h<rsup|\<alpha\>-2>>*<big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>><wide|y|~><rsup|h><rsub|3><around*|(|x<rprime|'>,x<rsub|3>|)>*\<mathd\>x<rsub|3>
    </equation*>

    be given as in Lemma <reference|lem:ph-continuous>. There exists a
    sequence <math|<around*|(|y<rsup|h>|)><rsub|h\<gtr\>0>\<subset\>Y> which
    <math|P<rsup|h><rsub|\<alpha\>>>-converges to <math|v> such that

    <\equation*>
      <below|lsup|h\<rightarrow\>0> \<cal-I\><rsub|\<alpha\>><rsup|h><around*|(|y<rsup|h>|)>\<leqslant\>\<cal-I\><rsub|l\<nospace\>K\<nospace\>i><around*|(|v|)><rsup|>,
    </equation*>

    with <math|\<cal-I\><rsub|l\<nospace\>K\<nospace\>i>> defined as in
    <eqref|eq:energy-lki> by

    <\equation*>
      \<cal-I\><rsub|l\<nospace\>K\<nospace\>i><around*|(|v|)>\<assign\><choice|<tformat|<cwith|1|-1|1|1|cell-halign|r>|<table|<row|<cell|<frac|1|2>*<big|int><rsub|\<omega\>><wide|Q|\<wide-bar\>><rsub|2><rsup|\<star\>><around*|(|\<nabla\><rsup|2>v<around*|(|x<rprime|'>|)>|)>*\<mathd\>x<rprime|'>>|<cell|<text|
      if >v\<in\>W<rsup|2,2><rsub|s\<space\>h><around*|(|\<omega\>|)>,>>|<row|<cell|\<infty\>>|<cell|<text|
      otherwise>.>>>>>
    </equation*>

    This defines the recovery maps

    <\equation*>
      Q<rsup|h>:X<rsub|\<alpha\>>\<rightarrow\>Y,<around*|(|u,v|)>\<mapsto\>y<rsup|h>.
    </equation*>
  </theorem>

  <\proof>
    We set <math|\<varepsilon\>=h<rsup|\<alpha\>-2>>, so that
    <math|h\<ll\>\<varepsilon\>\<ll\>1> and
    <math|h<rsup|2>\<ll\>\<varepsilon\>*h\<ll\>1>.

    <\step|Setup and recovery sequence>
      The functional <math|\<cal-I\><rsub|l\<nospace\>K\<nospace\>i>> is
      strongly continuous on <math|W<rsup|2,2><rsub|s\<space\>h><around*|(|\<omega\>|)>>
      by the continuity and 2-growth of <math|<wide|Q|\<wide-bar\>><rsup|\<star\>><rsub|2>>.
      By Theorem <reference|thm:density-singular-hessian> we have a set
      <math|\<cal-V\><rsub|0>> of smooth maps with singular Hessian which is
      <math|W<rsup|2,2>>-dense in <math|W<rsup|2,2><rsub|s\<space\>h>>, see
      <eqref|def:V0>. Therefore, by the standard Lemma
      <reference|lem:rec-seq-dense-set> it is enough to construct here the
      recovery maps <math|Q<rsup|h>>. Take then a smooth function
      <math|v\<in\>\<cal-V\><rsub|0>> with singular Hessian. Because
      <math|<around*|\<\|\|\>|\<nabla\>v|\<\|\|\>><rsub|\<infty\>>\<less\>C>,
      for <math|\<varepsilon\>> small enough there exist by
      <cite-detail|friesecke_hierarchy_2006|Theorem 7> in-plane displacements
      <math|u<rsub|\<varepsilon\>>:\<omega\>\<rightarrow\>\<bbb-R\><rsup|2>>
      in <math|W<rsup|2,2><around*|(|\<omega\>;\<bbb-R\><rsup|2>|)>> with
      <math|<around*|\<\|\|\>|u<rsub|\<varepsilon\>>|\<\|\|\>><rsub|2,2>\<leqslant\>C>
      such that the deformations

      <\equation*>
        <wide|y|\<wide-bar\>><rsub|\<varepsilon\>><around*|(|x<rprime|'>|)>\<assign\><matrix|<tformat|<table|<row|<cell|x<rprime|'>+\<varepsilon\><rsup|2>*u<rsub|\<varepsilon\>><around*|(|x<rprime|'>|)>>>|<row|<cell|\<varepsilon\>*v<around*|(|x<rprime|'>|)>>>>>>
      </equation*>

      are isometries, i.e. <math|\<nabla\><rsup|\<top\>><wide|y|\<wide-bar\>><rsub|\<varepsilon\>>*\<nabla\><wide|y|\<wide-bar\>><rsub|\<varepsilon\>>=I<rsub|2>>,
      where

      <\equation*>
        \<nabla\><wide|y|\<wide-bar\>><rsub|\<varepsilon\>>=<matrix|<tformat|<cwith|1|1|1|1|cell-row-span|1>|<cwith|1|1|1|1|cell-col-span|2>|<table|<row|<cell|I<rsub|2>>|<cell|>>|<row|<cell|0>|<cell|0>>>>>+\<varepsilon\>*<matrix|<tformat|<cwith|1|1|1|1|cell-row-span|1>|<cwith|1|1|1|1|cell-col-span|2>|<cwith|2|2|1|1|cell-row-span|1>|<cwith|2|2|1|1|cell-col-span|2>|<table|<row|<cell|0<rsub|2>>|<cell|>>|<row|<cell|\<nabla\><rsup|\<top\>>v>|<cell|>>>>>+\<varepsilon\><rsup|2>*<matrix|<tformat|<cwith|1|1|1|1|cell-row-span|1>|<cwith|1|1|1|1|cell-col-span|2>|<table|<row|<cell|\<nabla\>u<rsub|\<varepsilon\>>>|<cell|>>|<row|<cell|0>|<cell|0>>>>>\<in\>\<bbb-R\><rsup|3\<times\>2>.
      </equation*>

      Additionally the following normal vectors are unitary in
      <math|\<bbb-R\><rsup|3>>:

      <\eqnarray*>
        <tformat|<table|<row|<cell|b<rsub|\<varepsilon\>><around*|(|x<rprime|'>|)>>|<cell|\<assign\>>|<cell|<wide|y|\<wide-bar\>><rsub|\<varepsilon\>,1><around*|(|x<rprime|'>|)>\<wedge\><wide|y|\<wide-bar\>><rsub|\<varepsilon\>,2><around*|(|x<rprime|'>|)>>>|<row|<cell|>|<cell|=>|<cell|-\<varepsilon\>*<matrix|<tformat|<table|<row|<cell|\<nabla\>v>>|<row|<cell|0>>>>>+<matrix|<tformat|<table|<row|<cell|\<varepsilon\><rsup|3>*\<nabla\>u<rsub|\<varepsilon\>\<nocomma\>2>\<cdot\><around*|(|v<rsub|,2>,-v<rsub|,1>|)>>>|<row|<cell|\<varepsilon\><rsup|3>*\<nabla\>u<rsub|\<varepsilon\>\<nocomma\>1>\<cdot\><around*|(|v<rsub|,1>,-v<rsub|,2>|)>>>|<row|<cell|1+\<varepsilon\><rsup|2>*tr
        \<nabla\>u<rsub|\<varepsilon\>>+\<varepsilon\><rsup|4>*det
        \<nabla\>u<rsub|\<varepsilon\>>>>>>>>>|<row|<cell|>|<cell|=>|<cell|e<rsub|3>-\<varepsilon\>*<wide|\<nabla\>|^>v<around*|(|x<rprime|'>|)>+r<rsub|\<varepsilon\>><around*|(|x<rprime|'>|)>,>>>>
      </eqnarray*>

      where the rest <math|r<rsub|\<varepsilon\>>> is a polynomial of degree
      1 in <math|u<rsub|\<varepsilon\>\<nocomma\>i,j>> with coefficients
      <math|\<cal-O\><around*|(|\<varepsilon\><rsup|2>|)>> and

      <\equation*>
        <around*|\<\|\|\>|r<rsub|\<varepsilon\>>|\<\|\|\>><rsub|1,2>=\<cal-O\><around*|(|\<varepsilon\><rsup|4>|)>
      </equation*>

      because <math|<around*|\<\|\|\>|r<rsub|\<varepsilon\>\<nospace\>i>|\<\|\|\>><rsub|1,2>\<leqslant\>\<varepsilon\><rsup|3>*<around*|\<\|\|\>|\<nabla\>u<rsub|\<varepsilon\>\<nocomma\>j>|\<\|\|\>><rsub|0,2>*<around*|\<\|\|\>|\<nabla\>v|\<\|\|\>><rsub|0,\<infty\>>=\<cal-O\><around*|(|\<varepsilon\><rsup|6>|)>>,
      for <math|i=1,j=2> and <math|i=2,j=1> and
      <math|<around*|\<\|\|\>|r<rsub|\<varepsilon\>\<nospace\>3>|\<\|\|\>><rsub|1,2>\<lesssim\>\<varepsilon\><rsup|2>*<around*|\<\|\|\>|\<nabla\>u<rsub|\<varepsilon\>>|\<\|\|\>><rsub|0,2>=\<cal-O\><around*|(|\<varepsilon\><rsup|4>|)>>.
      Consequently the matrices

      <\equation*>
        R<rsub|\<varepsilon\>>\<assign\><around*|(|\<nabla\><wide|y|\<wide-bar\>><rsub|\<varepsilon\>>,b<rsub|\<varepsilon\>>|)>=I+\<varepsilon\>*<matrix|<tformat|<cwith|1|-1|1|-1|cell-tborder|0ln>|<cwith|1|-1|1|-1|cell-bborder|0ln>|<cwith|1|-1|1|-1|cell-lborder|0ln>|<cwith|1|-1|1|-1|cell-rborder|0ln>|<cwith|1|1|1|1|cell-tborder|0ln>|<cwith|1|1|1|1|cell-bborder|1ln>|<cwith|2|2|1|1|cell-tborder|1ln>|<cwith|1|1|1|1|cell-lborder|0ln>|<cwith|1|1|1|1|cell-rborder|1ln>|<cwith|1|1|2|2|cell-lborder|1ln>|<cwith|2|2|2|2|cell-tborder|1ln>|<cwith|1|1|2|2|cell-bborder|1ln>|<cwith|2|2|2|2|cell-bborder|0ln>|<cwith|2|2|2|2|cell-lborder|1ln>|<cwith|2|2|1|1|cell-rborder|1ln>|<cwith|2|2|2|2|cell-rborder|0ln>|<table|<row|<cell|0>|<cell|-\<nabla\>v>>|<row|<cell|\<nabla\><rsup|\<top\>>v>|<cell|0>>>>>+<wide*|r<rsub|\<varepsilon\>>\<otimes\>e<rsub|3>+\<varepsilon\><rsup|2>*<wide|\<nabla\>|^>u<rsub|\<varepsilon\>>|\<wide-squnderbrace\>><rsub|\<backassign\><wide|r|~><rsub|\<varepsilon\>>>
      </equation*>

      are in <math|SO<around*|(|3|)>> for every
      <math|x<rprime|'>\<in\>\<omega\>>, with the rest matrix
      <math|<wide|r|~><rsub|\<varepsilon\>>> having entries which are again
      polynomials of degree 1 in <math|u<rsub|\<varepsilon\>\<nocomma\>i,j>>
      with coefficients <math|\<cal-O\><around*|(|\<varepsilon\><rsup|2>|)>>
      and fulfilling

      <\equation*>
        <around*|\<\|\|\>|<wide|r|~><rsub|\<varepsilon\>>|\<\|\|\>><rsub|1,2>=\<cal-O\><around*|(|\<varepsilon\><rsup|4>|)>
      </equation*>

      by the same arguments as before. Now, for some smooth functions
      <math|\<alpha\>,g<rsub|1>,g<rsub|2>\<in\>C<rsup|\<infty\>><around*|(|<wide|\<omega\>|\<wide-bar\>>,\<bbb-R\>|)>>,
      <math|g\<assign\><around*|(|g<rsub|1>,g<rsub|2>|)>> and
      <math|d\<in\>C<around*|(|<wide|\<Omega\>|\<wide-bar\>><rsub|1>,\<bbb-R\><rsup|3>|)>,D<rsup|h>\<in\>C<rsup|\<infty\>><around*|(|<wide|\<Omega\>|\<wide-bar\>><rsub|1>,\<bbb-R\><rsup|3>|)>>
      to be determined later, set

      <\eqnarray*>
        <tformat|<table|<row|<cell|y<rsup|h><around*|(|x<rprime|'>,x<rsub|3>|)>>|<cell|\<assign\>>|<cell|<wide|y|\<wide-bar\>><rsub|\<varepsilon\>><around*|(|x<rprime|'>|)>+h*<around*|(|x<rsub|3>-\<alpha\><around*|(|x<rprime|'>|)>|)>*b<rsub|\<varepsilon\>><around*|(|x<rprime|'>|)>+\<varepsilon\>*h*g<around*|(|x<rprime|'>|)>-\<varepsilon\>*h*<around*|(|x<rsub|3>-\<alpha\>|)>*r<rsub|\<varepsilon\>><around*|(|x<rprime|'>|)>>>|<row|<cell|>|<cell|>|<cell|<application-space|1em>+\<varepsilon\>*h<rsup|2>*<with|math-display|false|<big|int><rsub|0><rsup|x<rsub|3>>>d<around*|(|x<rprime|'>,\<xi\>|)>*\<mathd\>\<xi\>+D<rsup|h><around*|(|x<rprime|'>,x<rsub|3>|)><eq-number><label|eq:thm:lki:recovery>>>>>
      </eqnarray*>

      This defines the recovery maps <math|Q<rsub|\<alpha\>><rsup|h>:W<rsup|2,2><rsub|s\<space\>h>\<cap\>C<rsup|\<infty\>>\<rightarrow\>W<rsup|1,2>,v\<mapsto\>y<rsup|h>>.
      We will prove

      <\equation*>
        \<cal-I\><rsub|\<alpha\>><rsup|h><around*|(|y<rsup|h>|)>
        <below|\<longrightarrow\>|h\<rightarrow\>0>
        \<cal-I\><rsub|l\<nospace\>K\<nospace\>i><around*|(|v|)>.
      </equation*>

      as well as <math|P<rsup|h><rsub|\<alpha\>><around*|(|y<rsup|h>|)>\<rightarrow\>v>
      in <math|W<rsup|1,2>>.
    </step>

    <\step|Preliminary computations>
      In order to compute the limit of <math|<frac|1|h<rsup|2*\<alpha\>-2>>*<big|int><rsub|\<Omega\><rsub|1>>W<rsub|0><around*|(|x<rsub|3>,\<nabla\><rsub|h>y<rsup|h>*<around*|(|I+\<varepsilon\>*h*B<rsup|h>|)>|)>>
      we start with the gradient of the recovery sequence:

      <\eqnarray*>
        <tformat|<table|<row|<cell|\<nabla\><rsub|h>y<rsup|h>>|<cell|=>|<cell|<around*|(|\<nabla\><wide|y|\<wide-bar\>><rsub|\<varepsilon\>>,0|)>+h*\<nabla\><rsub|h>
        <around*|[|<around*|(|x<rsub|3>-\<alpha\>|)>*b<rsub|\<varepsilon\>>|]>>>|<row|<cell|>|<cell|>|<cell|<application-space|1em>+\<varepsilon\>*h*<around*|[|<around*|(|\<nabla\>g,0|)>+d\<otimes\>e<rsub|3>+r<rsub|\<varepsilon\>>\<otimes\><around*|(|<wide|\<nabla\>|^>\<alpha\>-e<rsub|3>|)>+<around*|(|\<alpha\>-x<rsub|3>|)>*<wide|\<nabla\>|^>r<rsub|\<varepsilon\>>|]>>>|<row|<cell|>|<cell|>|<cell|<application-space|1em>+\<nabla\><rsub|h>
        D<rsup|h>+o<around*|(|\<varepsilon\>*h|)>.>>>>
      </eqnarray*>

      For the term in <math|h> and any <math|i\<in\><around*|{|1,2,3|}>> and
      <math|j\<in\><around*|{|1,2|}>> we have

      <\equation*>
        \<partial\><rsub|j><around*|[|<around*|(|x<rsub|3>-\<alpha\><around*|(|x<rprime|'>|)>|)>*b<rsub|\<varepsilon\>><around*|(|x<rprime|'>|)>|]><rsub|i>=\<partial\><rsub|j><around*|[|<around*|(|x<rsub|3>-\<alpha\>|)>*b<rsub|\<varepsilon\>\<nocomma\>i>|]>=<around*|(|x<rsub|3>-\<alpha\>|)>*b<rsub|\<varepsilon\>\<nocomma\>i,j>-\<varepsilon\>*\<alpha\><rsub|,j>*b<rsub|\<varepsilon\>\<nocomma\>i>.
      </equation*>

      Also: <math|<frac|1|h>*\<partial\><rsub|3><around*|[|<around*|(|x<rsub|3>-\<alpha\>|)>*b<rsub|\<varepsilon\>>|]>=<frac|1|h>*b<rsub|\<varepsilon\>>>,
      so that

      <\eqnarray*>
        <tformat|<table|<row|<cell|\<nabla\><rsub|h><around*|[|<around*|(|x<rsub|3>-\<alpha\>|)>*b<rsub|\<varepsilon\>>|]>>|<cell|=>|<cell|<around*|(|x<rsub|3>-\<alpha\>|)>*<wide|\<nabla\>|^>b<rsub|\<varepsilon\>>-b<rsub|\<varepsilon\>>\<otimes\><wide|\<nabla\>|^>\<alpha\>+<tfrac|1|h>*b<rsub|\<varepsilon\>>\<otimes\>e<rsub|3>>>|<row|<cell|>|<cell|=>|<cell|\<varepsilon\>*<around*|(|\<alpha\>-x<rsub|3>|)>*<around*|(|<wide|\<nabla\>|^><rsup|2>v+<wide|\<nabla\>|^>r<rsub|\<varepsilon\>>|)>-b<rsub|\<varepsilon\>>\<otimes\><wide|\<nabla\>|^>\<alpha\>+<tfrac|1|h>*b<rsub|\<varepsilon\>>\<otimes\>e<rsub|3>.>>>>
      </eqnarray*>

      Substituting back into the gradient yields, after cancellations

      <\eqnarray*>
        <tformat|<table|<row|<cell|\<nabla\><rsub|h>y<rsup|h>>|<cell|=>|<cell|R<rsub|\<varepsilon\>>+\<varepsilon\>*h*<wide*|<around*|[|<around*|(|\<alpha\>-x<rsub|3>|)>*<wide|\<nabla\>|^><rsup|2>v+<wide|\<nabla\>|^>g+d\<otimes\>e<rsub|3>+o<around*|(|1|)>|]>|\<wide-squnderbrace\>><rsub|\<backassign\>A<rsup|h>>>>|<row|<cell|>|<cell|>|<cell|<application-space|1em>+\<varepsilon\>*h*r<rsub|\<varepsilon\>>\<otimes\><around*|(|<wide|\<nabla\>|^>\<alpha\>-e<rsub|3>|)>>>|<row|<cell|>|<cell|>|<cell|<application-space|1em>-h*b<rsub|\<varepsilon\>>\<otimes\><wide|\<nabla\>|^>\<alpha\>+\<nabla\><rsub|h>
        D<rsup|h>.<eq-number><label|eq:thm:lki:grad>>>>>
      </eqnarray*>

      Because we intend to use the frame invariance of the energy, we will
      need the product of <math|\<nabla\><rsub|h>y<rsup|h>> with
      <math|R<rsub|\<varepsilon\>><rsup|\<top\>>=I+\<cal-O\><around*|(|\<varepsilon\>|)>+<wide|r|~><rsup|\<top\>><rsub|\<varepsilon\>>>.
      First we have:

      <\equation*>
        \<varepsilon\>*h*R<rsub|\<varepsilon\>><rsup|\<top\>>*A<rsup|h>=\<varepsilon\>*h*A<rsup|h>+o<around*|(|\<varepsilon\>*h|)>+\<varepsilon\>*h*<wide|r|~><rsup|\<top\>><rsub|\<varepsilon\>>*A<rsup|h>,
      </equation*>

      so that (we subsume terms <math|o<around*|(|\<varepsilon\>*h|)>> into
      the <math|o<around*|(|1|)>> inside <math|A<rsup|h>>):

      <\equation*>
        \<varepsilon\>*h*R<rsub|\<varepsilon\>><rsup|\<top\>>*A<rsup|h>+\<varepsilon\>*h*R<rsub|\<varepsilon\>><rsup|\<top\>>r<rsub|\<varepsilon\>>\<otimes\><around*|(|<wide|\<nabla\>|^>\<alpha\>-e<rsub|3>|)>=\<varepsilon\>*h*A<rsup|h>+\<varepsilon\>*h*<wide|q|~><rsub|\<varepsilon\>><around*|(|\<nabla\>u<rsub|\<varepsilon\>>|)>,
      </equation*>

      with <math|<wide|q|~><rsub|\<varepsilon\>>> a matrix whose entries are
      polynomials of degree at most 2 in <math|u<rsub|\<varepsilon\>\<nocomma\>i,j>>
      with coefficients <math|\<cal-O\><around*|(|\<varepsilon\><rsup|2>|)>>.
      Using <math|<around*|\||b<rsub|\<varepsilon\>>|\|>\<equiv\>1> and
      <math|<wide|y|\<wide-bar\>><rsub|\<varepsilon\>,i>\<perp\>b<rsub|\<varepsilon\>>>
      we also have <math|R<rsub|\<varepsilon\>><rsup|\<top\>>*b<rsub|\<varepsilon\>>=e<rsub|3>>.
      Therefore

      <\equation>
        <label|eq:thm:lki:grad2>R<rsub|\<varepsilon\>><rsup|\<top\>>*\<nabla\><rsub|h>y<rsup|h>=I<rsub|3>+\<varepsilon\>*h*A<rsup|h><wide*|-h*e<rsub|3>\<otimes\><wide|\<nabla\>|^>\<alpha\>+R<rsub|\<varepsilon\>><rsup|\<top\>>*\<nabla\><rsub|h>
        D<rsup|h>|\<wide-squnderbrace\>><rsub|=:F<rsup|h>>+\<varepsilon\>*h*<wide|q|~><rsub|\<varepsilon\>><around*|(|\<nabla\>u<rsub|\<varepsilon\>>|)>.
      </equation>

      Finally, by the Sobolev embedding <math|W<rsup|1,2>\<hookrightarrow\>L<rsup|4>>,
      we have <math|<around*|\<\|\|\>|<wide|q|~><rsub|\<varepsilon\>><around*|(|\<nabla\>u<rsub|\<varepsilon\>\<nocomma\>i,j>|)>|\<\|\|\>><rsup|2><rsub|0,2>\<lesssim\>\<varepsilon\><rsup|2>*<around*|\<\|\|\>|\<nabla\>u<rsub|\<varepsilon\>>|\<\|\|\>><rsup|2><rsub|1,2>=\<cal-O\><around*|(|\<varepsilon\><rsup|2>|)>>.
    </step>

    <\step|Convergence of the energies>
      The next step is a Taylor expansion around the identity. Given that the
      energy is scaled by <math|<around*|(|\<varepsilon\>*h|)><rsup|-2>>,
      only those terms scaling as <math|\<varepsilon\>*h> in
      <eqref|eq:thm:lki:grad2> will remain: anything beyond that will not be
      seen and anything below will make the energy blow up. This means that
      we must choose <math|D<rsup|h>> so that
      <math|F<rsup|h>=o<around*|(|\<varepsilon\>*h|)>>. In
      <cite|friesecke_hierarchy_2006>, <cite|schmidt_plate_2007> it was
      possible for the authors to obtain exactly <math|F<rsup|h>=0> by
      choosing <math|D<rsup|h>> adequately, but in our case this will not be
      possible.<\footnote>
        Technically, this is due to the fact that the term
        <math|h*e<rsub|3>\<otimes\><wide|\<nabla\>|^>\<alpha\>> is a row in a
        matrix instead of a column, which makes it impossible to exactly
        compensate because <math|R<rsub|\<varepsilon\>><rsup|\<top\>>*\<nabla\><rsub|h>D<rsup|h>>
        effectively only provides a column vector to work with. Indeed,

        <\equation*>
          R<rsub|\<varepsilon\>><rsup|\<top\>>*\<nabla\><rsub|h>D<rsup|h>=\<nabla\><rsub|h>D<rsup|h>+\<varepsilon\>*<matrix|<tformat|<cwith|1|-1|1|-1|cell-tborder|0ln>|<cwith|1|-1|1|-1|cell-bborder|0ln>|<cwith|1|-1|1|-1|cell-lborder|0ln>|<cwith|1|-1|1|-1|cell-rborder|0ln>|<cwith|1|1|1|1|cell-tborder|0ln>|<cwith|1|1|1|1|cell-bborder|1ln>|<cwith|2|2|1|1|cell-tborder|1ln>|<cwith|1|1|1|1|cell-lborder|0ln>|<cwith|1|1|1|1|cell-rborder|1ln>|<cwith|1|1|2|2|cell-lborder|1ln>|<cwith|2|2|2|2|cell-tborder|1ln>|<cwith|1|1|2|2|cell-bborder|1ln>|<cwith|2|2|2|2|cell-bborder|0ln>|<cwith|2|2|2|2|cell-lborder|1ln>|<cwith|2|2|1|1|cell-rborder|1ln>|<cwith|2|2|2|2|cell-rborder|0ln>|<table|<row|<cell|0>|<cell|\<nabla\>v>>|<row|<cell|-\<nabla\><rsup|\<top\>>v>|<cell|0>>>>>*\<nabla\><rsub|h>D<rsup|h>+\<cal-O\><around*|(|\<varepsilon\><rsup|2>*<around*|\||\<nabla\><rsub|h>D<rsup|h>|\|>|)>,
        </equation*>

        so in order to cancel <math|h*e<rsub|3>\<otimes\><wide|\<nabla\>|^>\<alpha\>>
        we must have that the leading term <math|\<nabla\><rsub|h>D<rsup|h>>
        be of order <math|h>. But then <math|\<nabla\><rsub|h>D<rsup|h>=<around*|(|\<nabla\><rprime|'>D<rsup|h>,<frac|1|h>*D<rsub|,3><rsup|h>|)>>
        requires that <math|D<rsup|h>> scale at least as
        <math|h<rsup|2>\<ll\>\<varepsilon\>*h\<ll\>1> so we \Plose\Q the
        first two columns of <math|\<nabla\><rsub|h>D<rsup|h>>.
      </footnote> If we set <math|D<rsup|h>\<assign\>h<rsup|2>*D> for some
      smooth <math|D>, we have\ 

      <\eqnarray*>
        <tformat|<table|<row|<cell|F<rsup|h>>|<cell|=>|<cell|h*<around*|[|D<rsub|,3>\<otimes\>e<rsub|3>+\<varepsilon\>*<around*|(|v<rsub|,1>*D<rsub|3,3>,v<rsub|,2>*D<rsub|3,3>,-v<rsub|,1>*D<rsub|1,3>-v<rsub|,2>*D<rsub|2,3>|)>\<otimes\>e<rsub|3>|\<nobracket\>>>>|<row|<cell|>|<cell|>|<cell|<application-space|1em><around*|\<nobracket\>|-e<rsub|3>\<otimes\><wide|\<nabla\>|^>\<alpha\>+<wide|r|~><rsup|\<top\>><rsub|\<varepsilon\>>*D<rsub|,3>\<otimes\>e<rsub|3>+o<around*|(|\<varepsilon\>|)>|]>>>|<row|<cell|>|<cell|=:>|<cell|h*<wide|F|~><rsup|h>+h*p<rsub|\<varepsilon\>><around*|(|\<nabla\>u<rsub|\<varepsilon\>>|)>+o<around*|(|\<varepsilon\>*h|)>,>>>>
      </eqnarray*>

      where <math|p<rsub|\<varepsilon\>>> is a matrix with entries being
      polynomials of degree 1 with coefficients
      <math|\<cal-O\><around*|(|\<varepsilon\><rsup|2>|)>> so that
      <math|<around*|\<\|\|\>|p<rsub|\<varepsilon\>><around*|(|\<nabla\>u<rsub|\<varepsilon\>>|)>|\<\|\|\>><rsub|0,2>\<lesssim\>\<varepsilon\><rsup|2>*<around*|\<\|\|\>|\<nabla\>u<rsub|\<varepsilon\>>|\<\|\|\>><rsub|0,2>=\<cal-O\><around*|(|\<varepsilon\><rsup|2>|)>>.

      \ This means that we must solve the equations
      <math|<wide|F|~><rsup|h>=o<around*|(|\<varepsilon\>|)>>. Although these
      have no solution the symmetrised version does,<\footnote>
        Dividing by <math|h> we arrive at:

        <\equation*>
          <choice|<tformat|<cwith|1|-1|1|1|cell-halign|r>|<cwith|1|2|1|1|cell-background|>|<table|<row|<cell|D<rsub|1,3>+\<varepsilon\>*v<rsub|,1>*D<rsub|3,3>>|<cell|=>|<cell|\<alpha\><rsub|,1>+o<around*|(|\<varepsilon\>|)>,>>|<row|<cell|D<rsub|2,3>+\<varepsilon\>*v<rsub|,2>*D<rsub|3,3>>|<cell|=>|<cell|\<alpha\><rsub|,2>+o<around*|(|\<varepsilon\>|)>,>>|<row|<cell|D<rsub|3,3>-\<varepsilon\>*v<rsub|,1>*D<rsub|1,3>-\<varepsilon\>*v<rsub|,2>*D<rsub|2,3>>|<cell|=>|<cell|o<around*|(|\<varepsilon\>|)>,>>>>>
        </equation*>

        with solution:

        <\equation*>
          D<around*|(|x<rprime|'>,x<rsub|3>|)>=x<rsub|3>*<wide|\<nabla\>|^>\<alpha\>+x<rsub|3>*<tfrac|\<nabla\>v\<cdot\>\<nabla\>\<alpha\>|1+<around*|\||\<varepsilon\>*\<nabla\>v|\|><rsup|2>>*<around*|(|\<varepsilon\>*e<rsub|3>-\<varepsilon\><rsup|2>*<wide|\<nabla\>|^>v|)>.
        </equation*>
      </footnote> so that for every smooth choice of <math|\<alpha\>> we can
      pick a bounded <math|D<rsup|h>> such that

      <\equation>
        <label|eq:thm:lki:fh><wide|F|~><rsup|h><rsub|s>=o<around*|(|\<varepsilon\>|)><text|,
        \ and \ ><wide|F|~><rsup|h>=\<cal-O\><around*|(|1|)>,
      </equation>

      a fact that we will exploit next. Gathering the remainder polynomials
      above into <math|q<rsub|\<varepsilon\>>=p<rsub|\<varepsilon\>>+\<varepsilon\>*q<rsub|\<varepsilon\>>>,
      we have

      <\equation*>
        R<rsub|\<varepsilon\>><rsup|\<top\>>*\<nabla\><rsub|h>y<rsup|h>=I+\<varepsilon\>*h*A<rsup|h>+h*<wide|F|~><rsup|h>+h*q<rsub|\<varepsilon\>><around*|(|\<nabla\>u<rsub|\<varepsilon\>>|)>
      </equation*>

      and by frame invariance, <eqref|eq:thm:lki:grad2> and
      <math|F<rsup|h>=h*<wide|F|~><rsup|h>>, we can write

      <\eqnarray*>
        <tformat|<cwith|1|1|1|1|cell-row-span|1>|<cwith|1|1|1|1|cell-col-span|3>|<cwith|1|1|1|1|cell-hyphen|n>|<cwith|1|1|1|1|cell-halign|l>|<table|<row|<cell|<application-space|2em>W<rsub|0><around*|(|x<rsub|3>,\<nabla\><rsub|h>y<rsup|h>*<around*|(|I+\<varepsilon\>*h*B<rsup|h>|)>|)>>|<cell|>|<cell|>>|<row|<cell|>|<cell|=>|<cell|W<rsub|0><around*|(|x<rsub|3>,R<rsub|\<varepsilon\>><rsup|\<top\>>*\<nabla\><rsub|h>y<rsup|h>*<around*|(|I+\<varepsilon\>*h*B<rsup|h>|)>|)>>>|<row|<cell|<application-space|2em>>|<cell|=>|<cell|W<rsub|0><around*|(|x<rsub|3>,<around*|(|I+\<varepsilon\>*h*A<rsup|h>+h*<wide|F|~><rsup|h>+h*q<rsub|\<varepsilon\>><around*|(|\<nabla\>u<rsub|\<varepsilon\>>|)>|)>*<around*|(|I+\<varepsilon\>*h*B<rsup|h>|)>|)>>>|<row|<cell|>|<cell|=>|<cell|W<rsub|0><around|(|x<rsub|3>,I+h*<wide*|<around|(|\<varepsilon\>*<around*|(|A<rsup|h>+B<rsup|h>|)>+<wide|F|~><rsup|h>+q<rsub|\<varepsilon\>><around*|(|\<nabla\>u<rsub|\<varepsilon\>>|)>+o<around*|(|\<varepsilon\>|)>|)>|\<wide-squnderbrace\>><rsub|=:C<rsup|h>>|)>.>>>>
      </eqnarray*>

      Because of <eqref|eq:thm:lki:fh> by our choice of <math|D> we need to
      subtract the antisymmetric part of <math|<wide|F|~><rsup|h>>, which we
      do by means of another rotation (recall Lemma
      <reference|lem:exponential-antisymmetric>) and frame invariance:

      <\eqnarray*>
        <tformat|<table|<row|<cell|W<rsub|0><around*|(|x<rsub|3>,I+h*C<rsup|h>|)>>|<cell|=>|<cell|W<rsub|0><around*|(|x<rsub|3>,\<mathe\><rsup|-h*<wide|F|~><rsub|a><rsup|h>>*<around*|(|I+h*C<rsup|h>|)>|)>>>|<row|<cell|>|<cell|=>|<cell|W<rsub|0><around*|(|x<rsub|3>,<around|(|I-h*<wide|F|~><rsup|h><rsub|a>+\<cal-O\><around*|(|h<rsup|2>|)>|)>*<around*|(|I+h*C<rsup|h>|)>|)>>>|<row|<cell|>|<cell|=>|<cell|W<rsub|0><around*|(|x<rsub|3>,I+h*C<rsup|h>-h*<wide|F|~><rsup|h><rsub|a>+\<cal-O\><around*|(|h<rsup|2>|)>|)>>>|<row|<cell|>|<cell|=>|<cell|W<rsub|0><around*|(|x<rsub|3>,I+\<varepsilon\>*h*<around*|(|A<rsup|h>+B<rsup|h>|)>+\<cal-O\><around*|(|h|)>*q<rsub|\<varepsilon\>><around*|(|\<nabla\>u<rsub|\<varepsilon\>>|)>|)>.>>>>
      </eqnarray*>

      Now whenever <math|h> is small enough that <math|I+h*C<rsup|h>> belongs
      to the neighbourhood of <math|SO<around*|(|3|)>> where <math|W<rsub|0>>
      is twice differentiable, we can apply Taylor's theorem and the fact
      that <math|Q<rsub|3>> vanishes on antisymmetric matrices (Lemma
      <reference|lem:Q3-Q2-psd-conv-anti>) to see that, as
      <math|h\<rightarrow\>0>:

      <\eqnarray*>
        <tformat|<table|<row|<cell|<frac|1|\<varepsilon\><rsup|2>*h<rsup|2>>*W<rsub|0><around*|(|x<rsub|3>,\<nabla\><rsub|h>y<rsup|h>*<around*|(|I+\<varepsilon\>*h*B<rsup|h>|)>|)>>|<cell|=>|<cell|<frac|1|2>*Q<rsub|3><around*|(|x<rsub|3>,<around*|(|A<rsup|h>+B<rsup|h>|)><rsub|s>|)>>>|<row|<cell|>|<cell|>|<cell|<application-space|1em>+\<cal-O\><around*|(|\<varepsilon\><rsup|-2>|)>*Q<rsub|3><around*|(|x<rsub|3>,q<rsub|\<varepsilon\>><around*|(|\<nabla\>u<rsub|\<varepsilon\>>|)><rsub|s>|)>>>|<row|<cell|>|<cell|>|<cell|<application-space|1em>+\<cal-O\><around*|(|\<varepsilon\><rsup|-1>|)>*Q<rsub|3><around*|[|x<rsub|3>,A<rsup|h>+B<rsup|h>,q<rsub|\<varepsilon\>><around*|(|\<nabla\>u<rsub|\<varepsilon\>>|)>|]>>>|<row|<cell|>|<cell|\<rightarrow\>>|<cell|<frac|1|2>*Q<rsub|3><around*|(|x<rsub|3>,A<rsub|s>+B<rsub|s>|)>>>>>
      </eqnarray*>

      where

      <\equation*>
        A<rsub|s>=<around*|(|\<alpha\>-x<rsub|3>|)>*<wide|\<nabla\>|^><rsup|2>v+<wide|\<nabla\>|^><rsub|s>
        g+<around*|(|d\<otimes\>e<rsub|3>|)><rsub|s>
      </equation*>

      and we used Cauchy's inequality <reference|lem:q2-scalar-product> and
      the <math|L<rsup|2>> bound on <math|q<rsub|\<varepsilon\>>>. We choose

      <\equation*>
        d<around*|(|x<rprime|'>,x<rsub|3>|)>=\<cal-L\><around*|(|x<rsub|3>,<around*|(|\<alpha\>-x<rsub|3>|)>*<wide|\<nabla\>|^><rsup|2>v+<wide|\<nabla\>|^><rsub|s>
        g+B<rsub|s>|)>,
      </equation*>

      with <math|\<cal-L\>> the continuous map from Lemma
      <reference|lem:relaxation-Q3>. Because the matrix
      <math|<around*|(|\<alpha\>-x<rsub|3>|)>*<wide|\<nabla\>|^><rsup|2>v+<wide|\<nabla\>|^><rsub|s>
      g+B<rsub|s>> is bounded uniformly in <math|x<rprime|'>>, by Lemma
      <reference|lem:l-bounded> the map

      <\equation*>
        x\<mapsto\><big|int><rsub|0><rsup|x<rsub|3>>\<cal-L\><around*|(|x<rsub|3>,<around*|(|\<alpha\>-x<rsub|3>|)>*<wide|\<nabla\>|^><rsup|2>v+<wide|\<nabla\>|^><rsub|s>
        g+B<rsub|s>|)>*\<mathd\>\<xi\>
      </equation*>

      is in <math|W<rsup|1,\<infty\>><around*|(|\<Omega\><rsub|1>,\<bbb-R\><rsup|3>|)>>
      and <math|y<rsup|h>\<in\>W<rsup|1,2>> as required (for the derivatives
      wrt. <math|x<rprime|'>> note that <math|v,g> are smooth and <math|B>
      independent of <math|x<rprime|'>>).

      Now, by Proposition <reference|pro:elementary-quadratic-forms> and all
      quantities being bounded, by dominated convergence:

      <\eqnarray*>
        <tformat|<table|<row|<cell|\<cal-I\><rsub|\<alpha\>><rsup|h><around*|(|y<rsup|h>|)>>|<cell|\<rightarrow\>>|<cell|<frac|1|2>*<big|int><rsub|\<Omega\><rsub|1>>Q<rsub|3><around*|(|x<rsub|3>,<around*|(|\<alpha\>-x<rsub|3>|)>*<wide|\<nabla\>|^><rsup|2>v+<wide|\<nabla\>|^><rsub|s>
        g+<around*|(|d\<otimes\>e<rsub|3>|)><rsub|s>+B<rsub|s>|)>>>|<row|<cell|>|<cell|=>|<cell|<frac|1|2>*<big|int><rsub|\<Omega\><rsub|1>>Q<rsub|2><around*|(|x<rsub|3>,<around*|(|\<alpha\>-x<rsub|3>|)>*\<nabla\><rsup|2>v+<grs>
        g+<wide|B|\<check\>><rsub|s>|)>.>>>>
      </eqnarray*>

      Finally, as in <cite-detail|schmidt_plate_2007|Theorem 3.2> we must
      pick <math|\<alpha\><rsub|k>,g<rsub|k>> in a way that we approximate
      the minimum <math|<wide|Q|\<wide-bar\>><rsub|2>>. This is done with
      Corollary <reference|cor:representation-matrix-minimizer>:

      <\eqnarray*>
        <tformat|<table|<row|<cell|<big|int><rsub|\<Omega\><rsub|1>>Q<rsub|3><around*|(|x<rsub|3>,A<rsub|s>+B<rsub|s>|)>>|<cell|=>|<cell|<big|int><rsub|\<Omega\><rsub|1>>Q<rsub|2><around*|(|x<rsub|3>,<around*|(|\<alpha\><rsub|k>-x<rsub|3>|)>*\<nabla\><rsup|2>v+<grs>
        g<rsub|k>+<wide|B|\<check\>><rsub|s>|)>>>|<row|<cell|>|<cell|=>|<cell|<big|int><rsub|\<omega\>><wide|Q|\<wide-bar\>><rsub|2><around*|(|\<nabla\><rsup|2>v|)>*\<mathd\>x<rprime|'>+o<around*|(|1|)>,>>>>
      </eqnarray*>

      and by a diagonal argument applied to the new sequence
      <math|y<rsup|h><rsub|k>> thus obtained, we can find a subsequence
      <math|y<rsup|h<rprime|'>><rsub|k<rprime|'>>> whose energy converges to
      <math|\<cal-I\><rsub|l\<nospace\>K\<nospace\>i><around*|(|v|)>>.
    </step>

    <\step|Convergence of the deformations:
    <math|P<rsup|h><rsub|\<alpha\>><around*|(|y<rsup|h>|)>\<rightarrow\>v> in
    <math|W<rsup|1,2>>>
      Recall <eqref|def:scaled-in-out-of-plane-displacements>:

      <\equation*>
        v<rsub|\<alpha\>><rsup|h><around*|(|x<rprime|'>|)>\<assign\><frac|1|\<varepsilon\>>*<big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>y<rsup|h><rsub|3><around*|(|x<rprime|'>,x<rsub|3>|)>*\<mathd\>x<rsub|3>,
      </equation*>

      and we constructed <math|y<rsup|h><rsub|3><around*|(|x<rprime|'>,x<rsub|3>|)>=\<varepsilon\>*v<around*|(|x<rprime|'>|)>+h*<around*|(|x<rsub|3>-\<alpha\><around*|(|x<rprime|'>|)>|)>*b<rsub|\<varepsilon\>\<nocomma\>3><around*|(|x<rprime|'>|)>+\<cal-O\><around*|(|\<varepsilon\>*h|)>>.
      Then:

      <\eqnarray*>
        <tformat|<table|<row|<cell|<around*|\||P<rsup|h><rsub|\<alpha\>><around*|(|y<rsup|h>|)>-v|\|><rsup|2>>|<cell|=>|<cell|<around*|\||<frac|1|\<varepsilon\>>*<big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>><around*|[|\<varepsilon\>*v+h*<around*|(|x<rsub|3>-\<alpha\>|)>*b<rsub|\<varepsilon\>\<nocomma\>3>+\<cal-O\><around*|(|\<varepsilon\>*h|)>|]>*\<mathd\>x<rsub|3>-v|\|><rsup|2>>>|<row|<cell|>|<cell|=>|<cell|<around*|\||h<rsup|3-\<alpha\>>*\<alpha\>*b<rsub|\<varepsilon\>\<nocomma\>3>+\<cal-O\><around*|(|h|)>|\|><rsup|2>,>>>>
      </eqnarray*>

      and consequently <math|<around*|\<\|\|\>|P<rsup|h><rsub|\<alpha\>><around*|(|y<rsup|h>|)>-v|\<\|\|\>><rsub|0,2>\<rightarrow\>0>.
      An analogous computation for the derivatives shows strong convergence
      in <math|W<rsup|1,2>>.
    </step>
  </proof>

  <\theorem>
    <label|thm:upper-bound-vk><dueto|Upper bound, von K�rm�n regime>Let
    <math|\<alpha\>=3>, some displacements
    <math|<around*|(|u,v|)>\<in\>X<rsub|\<alpha\>=3>\<assign\>W<rsup|1,2><around*|(|\<omega\>;\<bbb-R\><rsup|2>|)>\<times\>W<rsup|1,2><around*|(|\<omega\>;\<bbb-R\>|)>>
    and \ <math|P<rsup|h><rsub|\<theta\>><around*|(|y<rsup|h>|)>\<assign\><around*|(|u<rsup|h><rsub|\<theta\>>,v<rsup|h><rsub|\<theta\>>|)>>,
    as defined in Lemma <reference|lem:ph-continuous>. There exists a
    sequence <math|<around*|(|y<rsup|h>|)><rsub|h\<gtr\>0>\<subset\>Y> which
    <math|P<rsup|h><rsub|\<theta\>>>-converges to <math|<around*|(|u,v|)>>
    such that

    <\equation*>
      <below|lim|h\<rightarrow\>0> <frac|1|\<theta\>>*\<cal-I\><rsub|\<alpha\>><rsup|h><around*|(|y<rsup|h>|)>=\<cal-I\><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|u,v|)><rsup|>,
    </equation*>

    with <math|\<cal-I\><rsup|\<theta\>><rsub|v\<nospace\>K>> defined as in
    <eqref|eq:energy-vk> by

    <\equation*>
      \<cal-I\><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|u,v|)>\<assign\><frac|1|2*\<theta\>>*<big|int><rsub|\<omega\>><wide|Q|\<wide-bar\>><rsub|2><rsup|\<theta\>><around*|(|\<theta\>*<around*|(|<grs>
      u+<tfrac|1|2>*\<nabla\>v\<otimes\>\<nabla\>v|)>,-<sqrt|\<theta\>>*\<nabla\><rsup|2>
      v|)>
    </equation*>

    over <math|X<rsub|\<alpha\>=3><rsup|0>=W<rsup|1,2><around*|(|\<omega\>;\<bbb-R\><rsup|2>|)>\<times\>W<rsup|2,2><around*|(|\<omega\>;\<bbb-R\>|)>>
    and as <math|\<infty\>> elsewhere. This defines a recovery map

    <\equation*>
      Q<rsup|h>:X<rsub|\<alpha\>>\<rightarrow\>Y,<around*|(|u,v|)>\<mapsto\>y<rsup|h>.
    </equation*>
  </theorem>

  <\proof>
    In order to build the recovery sequence we will use the map
    <math|\<cal-L\>:<around*|(|<frac*|-1|2>,<frac*|1|2>|)>\<times\>\<bbb-R\><rsup|2\<times\>2>\<rightarrow\>\<bbb-R\><rsup|3>>
    given by Lemma <reference|lem:relaxation-Q3>, which for each <math|t>
    realises the minimum of <math|Q<rsub|3><around*|(|t,<wide|A|^>+c\<otimes\>e<rsub|3>|)>,A\<in\>\<bbb-R\><rsup|2\<times\>2>>,
    i.e.

    <\equation*>
      Q<rsub|2><around*|(|t,A|)>=Q<rsub|3><around*|(|t,<wide|A|^>+\<cal-L\><around*|(|t,A|)>\<otimes\>e<rsub|3>|)>=Q<rsub|3><around*|(|t,<wide|A|^>+<around*|(|\<cal-L\><around*|(|t,A|)>\<otimes\>e<rsub|3>|)><rsub|s>|)>,
    </equation*>

    where the last equality follows from the fact that <math|Q<rsub|2>>
    vanishes on antisymmetric matrices (Lemma
    <reference|lem:Q3-Q2-psd-conv-anti>). Recall that
    <math|\<cal-L\><around*|(|t,\<cdot\>|)>> is linear for every <math|t> and
    that <math|<around*|\||\<cal-L\><around*|(|t,A|)>|\|>\<lesssim\><around*|\||A|\|>>
    uniformly in <math|t> (Lemma <reference|lem:l-bounded>).

    The functional <math|\<cal-I\><rsup|\<theta\>><rsub|v\<nospace\>K>> is
    clearly continuous in <math|<wide|X|~><rsub|\<alpha\>>\<assign\>W<rsup|1,2><around*|(|\<omega\>;\<bbb-R\><rsup|2>|)>\<times\>W<rsup|1,2><around*|(|\<omega\>;\<bbb-R\>|)>>
    with the <em|strong> topologies, so we may apply Lemma
    <reference|lem:rec-seq-dense-set> and it is enough to consider
    <math|<around*|(|u,v|)>\<in\>C<rsup|\<infty\>><around*|(|<wide|\<omega\>|\<wide-bar\>>;\<bbb-R\><rsup|2>|)>\<times\>C<rsup|\<infty\>><around*|(|<wide|\<omega\>|\<wide-bar\>>;\<bbb-R\>|)>>,
    which is dense in <math|<wide|X|~><rsub|\<alpha\>>>. We define:

    <\eqnarray*>
      <tformat|<table|<row|<cell|y<rsup|h><around*|(|x<rprime|'>,x<rsub|3>|)>>|<cell|\<assign\>>|<cell|<matrix|<tformat|<cwith|2|2|1|1|cell-lsep|0px>|<cwith|2|2|1|1|cell-rsep|0px>|<table|<row|<cell|x<rprime|'>>>|<row|<cell|h*x<rsub|3>>>>>>+<matrix|<tformat|<cwith|2|2|1|1|cell-lsep|0px>|<cwith|2|2|1|1|cell-rsep|0px>|<table|<row|<cell|\<theta\>*h<rsup|2>*u<around*|(|x<rprime|'>|)>>>|<row|<cell|<sqrt|\<theta\>>*h*v<around*|(|x<rprime|'>|)>>>>>>-<sqrt|\<theta\>>*h<rsup|2>*x<rsub|3>*<matrix|<tformat|<cwith|2|2|1|1|cell-lsep|0px>|<cwith|2|2|1|1|cell-rsep|0px>|<cwith|1|1|1|1|cell-lsep|0px>|<cwith|1|1|1|1|cell-rsep|0px>|<cwith|1|1|1|1|cell-tsep|0px>|<cwith|1|1|1|1|cell-bsep|1px>|<table|<row|<cell|\<nabla\>v<around*|(|x<rprime|'>|)>>>|<row|<cell|0>>>>>>>|<row|<cell|>|<cell|>|<cell|<application-space|1em>+\<theta\>*h<rsup|3>*d<around*|(|x<rprime|'>,x<rsub|3>|)><eq-number><label|eq:vK-Ansatz>>>>>
    </eqnarray*>

    where <math|d\<in\>W<rsup|1,\<infty\>><around*|(|\<Omega\><rsub|1>,\<bbb-R\><rsup|3>|)>>
    is a vector field to be determined along the proof.

    <\step|Approximation of the energy>
      A direct computation yields

      <\eqnarray*>
        <tformat|<table|<row|<cell|\<nabla\><rsub|h>
        y<rsup|h>>|<cell|=>|<cell|I+<matrix|<tformat|<cwith|1|1|1|1|cell-row-span|2>|<cwith|1|1|1|1|cell-col-span|2>|<cwith|3|3|1|1|cell-row-span|1>|<cwith|3|3|1|1|cell-col-span|2>|<cwith|1|2|1|-1|cell-bborder|1px>|<cwith|1|-1|3|3|cell-lborder|1px>|<cwith|1|1|1|1|cell-valign|c>|<cwith|3|3|3|3|cell-tborder|0px>|<cwith|1|1|3|3|cell-valign|c>|<cwith|1|1|3|3|cell-row-span|2>|<cwith|1|1|3|3|cell-col-span|1>|<cwith|1|1|3|3|cell-bborder|1px>|<table|<row|<cell|\<theta\>*h<rsup|2>*\<nabla\>u>|<cell|>|<cell|-h*<sqrt|\<theta\>>*\<nabla\>v>>|<row|<cell|>|<cell|>|<cell|>>|<row|<cell|h*<sqrt|\<theta\>>*\<nabla\><rsup|\<top\>>v>|<cell|>|<cell|0>>>>>-h<rsup|2>*\<theta\>*<matrix|<tformat|<cwith|1|1|1|1|cell-row-span|2>|<cwith|1|1|1|1|cell-col-span|2>|<cwith|1|1|3|3|cell-row-span|2>|<cwith|1|1|3|3|cell-col-span|1>|<cwith|3|3|1|1|cell-row-span|1>|<cwith|3|3|1|1|cell-col-span|2>|<cwith|1|1|1|1|cell-valign|c>|<cwith|1|1|1|1|cell-bborder|1px>|<cwith|1|1|1|1|cell-rborder|1px>|<cwith|3|3|1|1|cell-rborder|1px>|<cwith|1|1|3|3|cell-valign|c>|<cwith|1|1|3|3|cell-bborder|1px>|<table|<row|<cell|x<rsub|3>*\<theta\><rsup|<frac*|-1|2>>*\<nabla\><rsup|2>v>|<cell|>|<cell|0>>|<row|<cell|>|<cell|>|<cell|>>|<row|<cell|0>|<cell|>|<cell|0>>>>>>>|<row|<cell|>|<cell|>|<cell|<space|1em>+h<rsup|2>*\<theta\>*\<partial\><rsub|3>d\<otimes\>e<rsub|3>+\<cal-O\><around*|(|h<rsup|3>|)>>>|<row|<cell|>|<cell|=>|<cell|I+h*<sqrt|\<theta\>>*<below|<wide*|<around*|(|e<rsub|3>\<otimes\><wide|\<nabla\>|^>v-<wide|\<nabla\>|^>v\<otimes\>e<rsub|3>|)>|\<wide-squnderbrace\>>|E>>>|<row|<cell|>|<cell|>|<cell|<space|1em>+h<rsup|2>*\<theta\>*<below|<wide*|<around*|(|<wide|\<nabla\>|^>u-x<rsub|3>*\<theta\><rsup|<frac*|-1|2>>*<wide|\<nabla\>|^><rsup|2>v+\<partial\><rsub|3>d\<otimes\>e<rsub|3>|)>|\<wide-squnderbrace\>>|F>+\<cal-O\><around*|(|h<rsup|3>|)>.>>>>
      </eqnarray*>

      For later use we note here the product:

      <\eqnarray*>
        <tformat|<table|<row|<cell|\<nabla\><rsub|h><rsup|\<top\>>
        y<rsup|h>*\<nabla\><rsub|h> y<rsup|h>>|<cell|=>|<cell|<around*|(|I+h*<sqrt|\<theta\>>*E<rsup|\<top\>>+h<rsup|2>*\<theta\>*F<rsup|\<top\>>|)>*<around*|(|I+h*<sqrt|\<theta\>>*E+h<rsup|2>*\<theta\>*F|)>+\<cal-O\><around*|(|h<rsup|3>|)>>>|<row|<cell|>|<cell|=>|<cell|I+<below|<wide*|h*<sqrt|\<theta\>>*2*E<rsub|s>|\<wide-squnderbrace\>>|=0>+h<rsup|2>*\<theta\>*<below|<wide*|<around*|(|2*F<rsub|s>+E<rsup|\<top\>>*E|)>|\<wide-squnderbrace\>>|N>+\<cal-O\><around*|(|h<rsup|3>|)>>>>>
      </eqnarray*>

      where we used that <math|2*E<rsub|s>=<wide|\<nabla\>|^>v\<otimes\>e<rsub|3>-e<rsub|3>\<otimes\><wide|\<nabla\>|^>v+e<rsub|3>\<otimes\><wide|\<nabla\>|^>v-<wide|\<nabla\>|^>v\<otimes\>e<rsub|3>=0>.
      For any matrix <math|M> we have the polar decomposition
      <math|M=U*<sqrt|M<rsup|\<top\>>*M>=U*<sqrt|I+P>>, with <math|U>
      orthogonal and <math|P=M<rsup|\<top\>>*M-I>. By the frame invariance of
      the energy and a Taylor expansion around the identity of the square
      root

      <\eqnarray*>
        <tformat|<table|<row|<cell|W<rsub|0><around*|(|x<rsub|3>,M|)>>|<cell|=>|<cell|W<rsub|0><around|(|x<rsub|3>,<sqrt|M<rsup|\<top\>>*M>|)>>>|<row|<cell|>|<cell|=>|<cell|W<rsub|0><around*|(|x<rsub|3>,I+<frac*|1|2>*<around*|(|M<rsup|\<top\>>*M-I|)>+o<around*|(|<around*|\||M<rsup|\<top\>>*M-I|\|>|)>|)>,>>>>
      </eqnarray*>

      and, assuming that a Taylor expansion of <math|W<rsub|0>> around the
      identity can be carried, i.e. that <math|M<rsup|\<top\>>*M-I> is close
      enough to <math|SO<around*|(|3|)>>, this is equal to:

      <\equation*>
        <frac|1|2>*Q<rsub|3><around*|(|x<rsub|3>,<frac*|1|2>*<around*|(|M<rsup|\<top\>>*M-I|)>|)>+o<around*|(|<around*|\||M<rsup|\<top\>>*M-I|\|><rsup|2>|)>.
      </equation*>

      \ In view of the definition of <math|W<rsub|0>>, we set

      <\equation*>
        M<rsup|h>\<assign\>\<nabla\><rsub|h>
        y<rsup|h>*<around*|(|I+h<rsup|2>*<wide|B|~><rsup|h>|)>,
      </equation*>

      where <math|<wide|B|~><rsup|h>=<sqrt|\<theta\>>*B<rsup|h>>, so that

      <\eqnarray*>
        <tformat|<table|<row|<cell|<around*|(|M<rsup|h>|)><rsup|\<top\>>*M<rsup|h>>|<cell|\<assign\>>|<cell|<around*|[|\<nabla\><rsub|h>
        y<rsup|h>*<around*|(|I+h<rsup|2>*<wide|B|~><rsup|h>|)>|]><rsup|\<top\>>*<around*|[|\<nabla\><rsub|h>
        y<rsup|h>*<around*|(|I+h<rsup|2>*<wide|B|~><rsup|h>|)>|]>>>|<row|<cell|>|<cell|=>|<cell|<around*|(|I+h<rsup|2>*<around*|(|<wide|B|~><rsup|h>|)><rsup|\<top\>>|)>*\<nabla\><rsub|h><rsup|\<top\>>
        y<rsup|h>*\<nabla\><rsub|h> y<rsup|h>*<around*|(|I+h<rsup|2>*<wide|B|~><rsup|h>|)>.>>|<row|<cell|>|<cell|=>|<cell|<around*|(|I+h<rsup|2>*<around*|(|<wide|B|~><rsup|h>|)><rsup|\<top\>>|)>*<around*|(|I+h<rsup|2>*\<theta\>*N|)>*<around*|(|I+h<rsup|2>*<wide|B|~><rsup|h>|)>+\<cal-O\><around*|(|h<rsup|3>|)>>>|<row|<cell|>|<cell|=>|<cell|I+h<rsup|2>*\<theta\>*N+h<rsup|2>*2*<wide|B|~><rsub|s><rsup|h>+\<cal-O\><around*|(|h<rsup|3>|)>.>>>>
      </eqnarray*>

      To compute the first term in <math|h<rsup|2>>,
      <math|N=2*F<rsub|s>+E<rsup|\<top\>>*E>, we have

      <\equation*>
        2*F<rsub|s>=2*<around*|(|<wide|\<nabla\>|^><rsub|s>
        u-x<rsub|3>*\<theta\><rsup|<frac*|-1|2>>*<wide|\<nabla\>|^><rsup|2>v+<around*|(|\<partial\><rsub|3>d\<otimes\>e<rsub|3>|)><rsub|s>|)>,
      </equation*>

      and:<\footnote>
        We use the identities <math|<around*|(|c\<otimes\>e<rsub|3>|)>*<around*|(|e<rsub|3>\<otimes\>c|)>=c\<otimes\>c>,
        <math|<around*|(|c\<otimes\>e<rsub|3>|)>*<around*|(|c\<otimes\>e<rsub|3>|)>=c<rsub|3>*c\<otimes\>e<rsub|3>>,
        <math|<around*|(|e<rsub|3>\<otimes\>c|)>*<around*|(|e<rsub|3>\<otimes\>c|)>=c<rsub|3>*e<rsub|3>\<otimes\>c>
        and <math|<around*|(|e<rsub|3>\<otimes\>c|)>*<around*|(|c\<otimes\>e<rsub|3>|)>=<around*|\||c|\|><rsup|2>*e<rsub|3>\<otimes\>e<rsub|3>>.
      </footnote>

      <\eqnarray*>
        <tformat|<table|<row|<cell|E<rsup|\<top\>>*E>|<cell|=>|<cell|<around*|(|<wide|\<nabla\>|^>v\<otimes\>e<rsub|3>-e<rsub|3>\<otimes\><wide|\<nabla\>|^>v|)>*<around*|(|e<rsub|3>\<otimes\><wide|\<nabla\>|^>v-<wide|\<nabla\>|^>v\<otimes\>e<rsub|3>|)>>>|<row|<cell|>|<cell|=>|<cell|<wide|\<nabla\>|^>v\<otimes\><wide|\<nabla\>|^>v+<around*|\||<wide|\<nabla\>|^>v|\|><rsup|2>*e<rsub|3>\<otimes\>e<rsub|3>.>>>>
      </eqnarray*>

      Since these quantities are independent of <math|h>, for sufficiently
      small <math|h> the product <math|<around*|(|M<rsup|h>|)><rsup|\<top\>>*M<rsup|h>>
      does lie close enough to <math|SO<around*|(|3|)>> and we can perform
      the desired Taylor expansion:

      <\eqnarray*>
        <tformat|<table|<row|<cell|W<rsup|h><around*|(|x<rsub|3>,\<nabla\><rsub|h>
        y<rsup|h>|)>>|<cell|=>|<cell|W<rsub|0><around*|(|x<rsub|3>,\<nabla\><rsub|h>
        y<rsup|h>*<around*|(|I+h<rsup|2>*<wide|B|~><rsup|h>|)>|)>>>|<row|<cell|>|<cell|=>|<cell|W<rsub|0><around*|(|x<rsub|3>,<around*|(|<around*|(|M<rsup|h>|)><rsup|\<top\>>*M<rsup|h>|)><rsup|<frac*|1|2>>|)>>>|<row|<cell|>|<cell|=>|<cell|<frac|1|2>*Q<rsub|3><around*|(|x<rsub|3>,<tfrac|1|2>*<around*|[|<around*|(|M<rsup|h>|)><rsup|\<top\>>*M<rsup|h>-I|]>|)>+o<around*|(|<around*|\||<around*|(|M<rsup|h>|)><rsup|\<top\>>*M<rsup|h>-I|\|><rsup|2>|)>,>>>>
      </eqnarray*>

      Define now <math|<wide|G|^><rsub|0>\<assign\>\<theta\>*<around*|(|<wide|\<nabla\>|^><rsub|s>u+<frac*|1|2>*<wide|\<nabla\>|^>v\<otimes\><wide|\<nabla\>|^>v|)>>,
      <math|<wide|G|^><rsub|1>\<assign\><sqrt|\<theta\><rsup|>>*<wide|\<nabla\>|^><rsup|2>v>
      as in Lemma <reference|lem:identification-limiting-strain>. Bringing
      the previous computations together we obtain:

      <\eqnarray*>
        <tformat|<table|<row|<cell|<frac|1|2>*<around*|[|<around*|(|M<rsup|h>|)><rsup|\<top\>>*M<rsup|h>-I|]>>|<cell|=>|<cell|h<rsup|2>*<around*|[|<wide|G|^><rsub|0>-x<rsub|3>*<wide|G|^><rsub|1>+<wide|B|~><rsub|s><rsup|h>|\<nobracket\>>+<smash|<wide*|<tfrac|\<theta\>|2>*<around*|\||<wide|\<nabla\>|^>v|\|><rsup|2>*e<rsub|3>\<otimes\>e<rsub|3>+<around*|(|\<theta\>*\<partial\><rsub|3>d\<otimes\>e<rsub|3>|)><rsub|s>|\<wide-squnderbrace\>><rsub|H>>>>|<row|<cell|>|<cell|>|<cell|<application-space|1em>+\<cal-O\><around*|(|h<rsup|3>|)>>>>>
      </eqnarray*>

      and

      <\eqnarray*>
        <tformat|<cwith|1|1|1|1|cell-row-span|1>|<cwith|1|1|1|1|cell-col-span|3>|<cwith|1|1|1|1|cell-halign|l>|<cwith|1|1|1|1|cell-hyphen|n>|<table|<row|<cell|<application-space|3em><frac|1|h<rsup|4>>*<around*|[|Q<rsub|3><around*|(|x<rsub|3>,<frac*|1|2>*<around*|(|<around*|(|M<rsup|h>|)><rsup|\<top\>>*M<rsup|h>-I|)>|)>+o<around*|(|<around*|\||<around*|(|M<rsup|h>|)><rsup|\<top\>>*M<rsup|h>-I|\|><rsup|2>|)>|]>>|<cell|>|<cell|>>|<row|<cell|>|<cell|=>|<cell|Q<rsub|3><around*|(|x<rsub|3>,<wide|G|^><rsub|0>+x<rsub|3>*<wide|G|^><rsub|1>+<wide|B|~><rsub|s><rsup|h>+H|)>+o<around*|(|h<rsup|2>|)>.<application-space|3em>>>>>
      </eqnarray*>

      We now choose the vector field <math|d> to cancel one term and attain
      the minimum for the others by solving for <math|\<partial\><rsub|3> d>
      in:

      <\equation*>
        H=<around*|(|\<cal-L\><around*|(|x<rsub|3>,G<rsub|0>+x<rsub|3>*G<rsub|1>+<sqrt|\<theta\>>*<wide|B|\<check\>><rsub|s><rsup|h><around*|(|x<rsub|3>|)>|)>\<otimes\>e<rsub|3>|)><rsub|s>,
      </equation*>

      that is:

      <\equation*>
        <frac|1|2><around*|\||<wide|\<nabla\>|^>v|\|><rsup|2>*e<rsub|3>+\<partial\><rsub|3>
        d<around*|(|x<rprime|'>,x<rsub|3>|)>=<frac|1|\<theta\>>*\<cal-L\><around*|(|x<rsub|3>,G<rsub|0>+x<rsub|3>*G<rsub|1>+<sqrt|\<theta\>>*<wide|B|\<check\>><rsub|s><rsup|h><around*|(|x<rsub|3>|)>|)>.
      </equation*>

      Consequently, we set:

      <\equation*>
        d<around*|(|x<rprime|'>,x<rsub|3>|)>\<assign\>-<frac|1|2>*<around*|\||<wide|\<nabla\>|^>v|\|><rsup|2>*x<rsub|3>*e<rsub|3>+<frac|1|\<theta\>>*<big|int><rsub|0><rsup|x<rsub|3>>\<cal-L\><around*|(|t,G<rsub|0>+t*G<rsub|1>+<sqrt|\<theta\>>*<wide|B|\<check\>><rsub|s><rsup|h><around*|(|t|)>|)>*\<mathd\>t\<in\>\<bbb-R\><rsup|3>,
      </equation*>

      and we obtain

      <\equation*>
        Q<rsub|3><around*|(|x<rsub|3>,<wide|G|^><rsub|0>+x<rsub|3>*<wide|G|^><rsub|1>+<sqrt|\<theta\>>*B<rsub|s><rsup|h><around*|(|x<rsub|3>|)>+H|)>=Q<rsub|2><around*|(|x<rsub|3>,G<rsub|0>+x<rsub|3>*G<rsub|1>+<sqrt|\<theta\>>*<wide|B|\<check\>><rsup|h><rsub|s><around*|(|x<rsub|3>|)>|)>.
      </equation*>

      In order to check that <math|d\<in\>W<rsup|1,\<infty\>><around*|(|\<Omega\><rsub|1>,\<bbb-R\><rsup|3>|)>>
      we note first that <math|G<rsub|0><around*|(|x<rprime|'>|)>,G<rsub|1><around*|(|x<rprime|'>|)>>
      are uniformly bounded over <math|\<omega\>> thanks to
      <math|u<rsub|i>,v> being <math|C<rsup|\<infty\>><around*|(|<wide|\<omega\>|\<wide-bar\>>|)>>
      and <math|B<rsup|h>> as well since the sequence converges in
      <math|L<rsup|\<infty\>>> to some <math|B>. Now, by Lemma
      <reference|lem:l-bounded> the map <math|\<cal-L\>> is bounded uniformly
      in <math|t> over sets of symmetric bounded matrices, so that

      <\equation*>
        <around*|\<\|\|\>|d|\<\|\|\>><rsub|0,\<infty\>>\<leqslant\>C*<around*|\<\|\|\>|\<nabla\>v|\<\|\|\>><rsub|0,\<infty\>>+\<theta\><rsup|-1>*C<around*|(|\<cal-L\>,u,v,B|)>\<leqslant\>C.
      </equation*>

      For the derivative <math|\<partial\><rsub|i> d>,
      <math|i\<in\><around*|{|1,2|}>> we obtain

      <\eqnarray*>
        <tformat|<table|<row|<cell|<around*|\<\|\|\>|\<partial\><rsub|i>d|\<\|\|\>><rsub|0,\<infty\>>>|<cell|\<lesssim\>>|<cell|<around*|\<\|\|\>|\<nabla\>v|\<\|\|\>><rsub|0,\<infty\>>*<around*|\<\|\|\>|\<nabla\><rsup|2>v|\<\|\|\>><rsub|0,\<infty\>>>>|<row|<cell|>|<cell|>|<cell|<application-space|1em>+\<theta\><rsup|-1>*C<around*|(|\<cal-L\>,u,v,B|)>*<around*|(|<around*|\<\|\|\>|\<partial\><rsub|i>G<rsub|0>|\<\|\|\>><rsub|0,\<infty\>>+<around*|\<\|\|\>|\<partial\><rsub|i>G<rsub|1>|\<\|\|\>><rsub|0,\<infty\>>|)>>>>>
      </eqnarray*>

      and for the third derivative

      <\equation*>
        <around*|\<\|\|\>|\<partial\><rsub|3>d|\<\|\|\>><rsub|0,\<infty\>>\<leqslant\>\<theta\><rsup|-1>*C<around*|(|\<cal-L\>,u,v,B|)>.
      </equation*>
    </step>

    <\step|Convergence>
      By the previous step, the convergence of
      <math|B<rsup|h>\<rightarrow\>B> in <math|L<rsup|\<infty\>>> and the
      continuity of <math|Q<rsub|2>> we have
      <math|<frac|1|\<theta\>*h<rsup|4>>*W<rsub|0><around*|(|x<rsub|3>,\<nabla\><rsub|h>
      y<rsup|h>|)>\<rightarrow\><frac|1|2*\<theta\>>Q<rsub|2><around*|(|x<rsub|3>,G<rsub|0>+x<rsub|3>*G<rsub|1>+<sqrt|\<theta\>>*<wide|B|\<check\>><rsub|s>|)>>
      a.e. as <math|h\<rightarrow\>0>, and the sequence is uniformly bounded
      so we can integrate over the domain and pass to the limit:

      <\eqnarray*>
        <tformat|<table|<row|<cell|<frac|1|\<theta\>*h<rsup|4>>*<big|int><rsub|\<Omega\><rsub|1>>W<rsub|0><around*|(|x<rsub|3>,\<nabla\><rsub|h>
        y<rsup|h>|)>>|<cell|\<rightarrow\>>|<cell|<frac|1|2*\<theta\>>*<big|int><rsub|\<Omega\><rsub|1>>Q<rsub|2><around*|(|x<rsub|3>,G<rsub|0>+x<rsub|3>*G<rsub|1>+<sqrt|\<theta\>>*<wide|B|\<check\>><rsub|s>|)>>>|<row|<cell|>|<cell|=>|<cell|<frac|1|2*\<theta\>>*<big|int><rsub|\<omega\>><wide|Q|\<wide-bar\>><rsub|2><rsup|\<theta\>><around*|(|G<rsub|0>,G<rsub|1>|)>.>>>>
      </eqnarray*>
    </step>

    <\step|Convergence of the recovery sequence:
    <math|P<rsup|h><rsub|\<theta\>><around*|(|y<rsup|h>|)>\<rightarrow\><around*|(|u,v|)>>
    in <math|X<rsub|\<alpha\>>> as <math|h\<rightarrow\>0>>
      For the in-plane displacements we have by the definition
      <eqref|def:scaled-in-out-of-plane-displacements-theta> of
      <math|><math|P<rsup|h><rsub|\<theta\>><around*|(|y<rsup|h>|)>=<around*|(|u<rsup|h>,v<rsup|h>|)>>
      and the Ansatz <eqref|eq:vK-Ansatz>:

      <\equation*>
        u<rsup|h><around*|(|x<rprime|'>|)>\<assign\><frac|1|\<theta\>*h<rsup|2>>*<big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>><around*|(|y<rsup|h><rprime|'><around*|(|x<rprime|'>,x<rsub|3>|)>-x<rprime|'>|)>*\<mathd\>x<rsub|3>=u<around*|(|x<rprime|'>|)>+h*<big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>d<rprime|'><around*|(|x<rprime|'>,x<rsub|3>|)>*\<mathd\>x<rsub|3>
      </equation*>

      and we claim that the <math|W<rsup|1,2>>-norm of the last term goes to
      zero with <math|h>. Indeed, for fixed <math|\<theta\>\<gtr\>0> (which
      we can ignore) and <math|\<alpha\>\<in\><around*|{|1,2|}>>, by the
      linearity of <math|\<cal-L\><around*|(|t,\<cdot\>|)>> and once again
      Lemma <reference|lem:l-bounded>, we have the bound:

      <\eqnarray*>
        <tformat|<table|<row|<cell|<around*|\||d<rprime|'><around*|(|x<rprime|'>,x<rsub|3>|)>|\|><rsup|2>>|<cell|\<lesssim\>>|<cell|<frac|1|\<theta\>>*<big|int><rsub|0><rsup|<frac*|1|2>><around*|\||\<cal-L\><around*|(|t,G<rsub|0>|)>|\|><rsup|2>+<around*|\||t*\<cal-L\><around*|(|t,G<rsub|1>|)>|\|><rsup|2>+<around*|\||\<cal-L\><around*|(|t,<sqrt|\<theta\>>*B<rsub|s><rsup|h><around*|(|t|)>|)>|\|><rsup|2>*\<mathd\>t>>|<row|<cell|>|<cell|\<lesssim\>>|<cell|1+<around*|\||G<rsub|0><around*|(|x<rprime|'>|)>|\|><rsup|2>+<around*|\||G<rsub|1><around*|(|x<rprime|'>|)>|\|><rsup|2>+<around*|\<\|\|\>|B|\<\|\|\>><rsup|2><rsub|\<infty\>>.>>>>
      </eqnarray*>

      Therefore:

      <\equation*>
        h*<big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>><around*|\||d<rprime|'><around*|(|x<rprime|'>,x<rsub|3>|)>|\|><rsup|2>*\<mathd\>x<rsub|3>\<lesssim\>h*<around*|(|<around*|\||G<rsub|0><around*|(|x<rprime|'>|)>|\|><rsup|2>+<around*|\||G<rsub|1><around*|(|x<rprime|'>|)>|\|><rsup|2>+C<rsub|\<theta\>>|)>
      </equation*>

      and we have <math|<around*|\<\|\|\>|u<rsup|h>-u|\<\|\|\>><rsub|0,2>\<rightarrow\>0>
      as <math|h\<rightarrow\>0> because <math|G<rsub|i>\<in\>L<rsup|2><around*|(|\<omega\>;\<bbb-R\><rsup|2\<times\>2>|)>>.
      Next, differentiating wrt. <math|x<rprime|'>> we see

      <\equation*>
        h*<big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>\<nabla\>d<rprime|'><around*|(|x<rprime|'>,x<rsub|3>|)>*\<mathd\>x<rsub|3>=<frac|h|\<theta\>>*<big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>><big|int><rsub|0><rsup|x<rsub|3>>\<cal-L\><around*|(|t,\<nabla\>G<rsub|0>+t*\<nabla\>G<rsub|1>|)>*\<mathd\>t*\<mathd\>x<rsub|3>,
      </equation*>

      so we can estimate as above to obtain

      <\equation*>
        <around*|\||\<nabla\>u<rsup|h><around*|(|x<rprime|'>|)>-\<nabla\>u<around*|(|x<rprime|'>|)>|\|><rsup|2>\<lesssim\>h*<around*|(|<around*|\||\<nabla\>G<rsub|0><around*|(|x<rprime|'>|)>|\|><rsup|2>+<around*|\||\<nabla\>G<rsub|1><around*|(|x<rprime|'>|)>|\|><rsup|2>|)>,
      </equation*>

      and consequently <math|<around*|\<\|\|\>|\<nabla\>u<rsup|h>-\<nabla\>u|\<\|\|\>><rsub|0,2>\<rightarrow\>0>
      as <math|h\<rightarrow\>0> (recall that <math|u,v> are smooth up to the
      boundary, so <math|D<rsup|k>G<rsub|i>\<in\>L<rsup|2><around*|(|\<omega\>;\<bbb-R\><rsup|2\<times\>2>|)>>
      for all <math|k>).

      Finally, by definition <eqref|def:scaled-in-out-of-plane-displacements-theta>
      for the out-of-plane displacements and <eqref|eq:vK-Ansatz>:

      <\equation*>
        v<rsup|h><around*|(|x<rprime|'>|)>\<assign\><frac|1|<sqrt|\<theta\>>*h>*<big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>y<rsup|h><rsub|3><around*|(|x<rprime|'>,x<rsub|3>|)>*\<mathd\>x<rsub|3>=v<around*|(|x<rprime|'>|)>+h<rsup|2>*<sqrt|\<theta\>>*<big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>d<rsub|3><around*|(|x<rprime|'>,x<rsub|3>|)>*\<mathd\>x<rsub|3>.
      </equation*>

      And we can proceed analogously to the preceding estimates for
      <math|d<rprime|'>> to find that <math|<around*|\<\|\|\>|d<rsub|3>|\<\|\|\>><rsub|1,2>\<leqslant\>C>
      and therefore <math|v<rsup|h>\<rightarrow\>v> in <math|W<rsup|1,2>>.
    </step>
  </proof>

  In the next result, there is a departure from the analogous functional in
  <cite|friesecke_hierarchy_2006> beyond the dependence on the out-of-plane
  component <math|x<rsub|3>>. In the preceding cases, if one sets
  <math|Q<rsub|2><around*|(|t,A|)>\<equiv\>Q<rsub|2><around*|(|A|)>>, and
  <math|B\<equiv\>0> then the same functionals are obtained as in that paper.
  However, in the regime <math|\<alpha\>\<gtr\>3> their limit has no membrane
  term, but we have <math|<wide|Q|\<wide-bar\>><rsub|2><around*|(|<value|grs>u,-\<nabla\><rsup|2>v|)>=<frac|1|2>*<big|int>Q<rsub|2><around*|(|<value|grs>u|)>+<frac|1|24>*<big|int>Q<rsub|2><around*|(|\<nabla\><rsup|2>v|)>>,
  <em|with> the membrane term. The reason is that
  <cite|friesecke_hierarchy_2006> discard the in-plane displacements by
  minimising them away. In their proofs, they drop the first term in the
  lower bound and build the recovery sequence with no <math|u> term in
  <math|h<rsup|\<alpha\>-1>>.

  <\theorem>
    <label|thm:upper-bound-lvk><dueto|Upper bound, linearised von K�rm�n
    regime>Let <math|\<alpha\>\<gtr\>3>, displacements
    <math|<around*|(|u,v|)>\<in\>X<rsub|\<alpha\>>\<assign\>W<rsup|1,2><around*|(|\<omega\>;\<bbb-R\><rsup|2>|)>\<times\>W<rsup|1,2><around*|(|\<omega\>;\<bbb-R\>|)>>
    and <math|P<rsub|\<alpha\>><rsup|h><around*|(|y<rsup|h>|)>=<around*|(|u<rsup|h>,v<rsup|h>|)>>
    with <math|u<rsup|h>,v<rsup|h>> as in
    <eqref|def:scaled-in-out-of-plane-displacements>. There exists a sequence
    <math|<around*|(|y<rsup|h>|)><rsub|h\<gtr\>0>\<subset\>Y> which
    <math|P<rsup|h><rsub|\<alpha\>>>-converges to <math|<around*|(|u,v|)>>
    such that

    <\equation*>
      <below|lim|h\<rightarrow\>0> \<cal-I\><rsub|\<alpha\>><rsup|h><around*|(|y<rsup|h>|)>=\<cal-I\><rsub|l\<nospace\>v\<nospace\>K><around*|(|u,v|)><rsup|>,
    </equation*>

    with <math|\<cal-I\><rsub|l\<space\>v\<nospace\>K>> defined as in Theorem
    <reference|thm:gamma-hierarchy> by

    <\equation*>
      \<cal-I\><rsub|l\<nospace\>v\<nospace\>K><around*|(|u,v|)>\<assign\><frac|1|2>*<big|int><rsub|\<omega\>><wide|Q|\<wide-bar\>><rsub|2><around*|(|<grs>
      u,-\<nabla\><rsup|2> v|)>*\<mathd\>x<rprime|'>.
    </equation*>

    \ This defines the recovery maps

    <\equation*>
      Q<rsup|h>:X<rsub|\<alpha\>>\<rightarrow\>Y,<around*|(|u,v|)>\<mapsto\>y<rsup|h>.
    </equation*>
  </theorem>

  <\proof>
    We follow closely the notation and path of proof of Theorem
    <reference|thm:upper-bound-vk>. By a standard density argument it is
    enough to consider <math|<around*|(|u,v|)>\<in\>X<rsub|\<alpha\>>\<cap\>C<rsup|\<infty\>><around*|(|<wide|\<omega\>|\<wide-bar\>>|)>>.
    Define

    <\equation*>
      y<rsup|h><around*|(|x<rprime|'>,x<rsub|3>|)>\<assign\><matrix|<tformat|<cwith|2|2|1|1|cell-lsep|0px>|<cwith|2|2|1|1|cell-rsep|0px>|<table|<row|<cell|x<rprime|'>>>|<row|<cell|h*x<rsub|3>>>>>>+<matrix|<tformat|<cwith|2|2|1|1|cell-lsep|0px>|<cwith|2|2|1|1|cell-rsep|0px>|<table|<row|<cell|h<rsup|\<alpha\>-1>*u<around*|(|x<rprime|'>|)>>>|<row|<cell|h<rsup|\<alpha\>-2>*v<around*|(|x<rprime|'>|)>>>>>>-h<rsup|\<alpha\>-1>*x<rsub|3>*<matrix|<tformat|<cwith|2|2|1|1|cell-lsep|0px>|<cwith|2|2|1|1|cell-rsep|0px>|<cwith|1|1|1|1|cell-lsep|0px>|<cwith|1|1|1|1|cell-rsep|0px>|<cwith|1|1|1|1|cell-tsep|0px>|<cwith|1|1|1|1|cell-bsep|1px>|<table|<row|<cell|\<nabla\>v<around*|(|x<rprime|'>|)>>>|<row|<cell|0>>>>>+h<rsup|\<alpha\>>*d<around*|(|x<rprime|'>,x<rsub|3>|)>,
    </equation*>

    with <math|d\<in\>W<rsup|1,\<infty\>><around*|(|\<Omega\><rsub|1>,\<bbb-R\><rsup|3>|)>>.
    Then

    <\eqnarray*>
      <tformat|<table|<row|<cell|\<nabla\><rsub|h>
      y<rsup|h>>|<cell|=>|<cell|I+h<rsup|\<alpha\>-2>*<wide*|<smash|<around*|(|e<rsub|3>\<otimes\><wide|\<nabla\>|^>v-<wide|\<nabla\>|^>v\<otimes\>e<rsub|3>|)>>|\<wide-squnderbrace\>><rsub|=:E>+h<rsup|\<alpha\>-1>*<wide*|<smash|<around*|(|<wide|\<nabla\>|^>u-x<rsub|3>*<wide|\<nabla\>|^><rsup|2>v+\<partial\><rsub|3>*d\<otimes\>e<rsub|3>|)>>|\<wide-squnderbrace\>><rsub|=:F>>>|<row|<cell|>|<cell|>|<cell|<application-space|1em>+\<cal-O\><around*|(|h<rsup|\<alpha\>>|)>,>>>>
    </eqnarray*>

    and, using that <math|E<rsub|s>=0>:

    <\eqnarray*>
      <tformat|<table|<row|<cell|\<nabla\><rsub|h><rsup|\<top\>>
      y<rsup|h>*\<nabla\><rsub|h> y<rsup|h>>|<cell|=>|<cell|<around*|(|I+h<rsup|\<alpha\>-2>*E<rsup|\<top\>>+h<rsup|\<alpha\>-1>*F<rsup|\<top\>>|)>*<around*|(|I+h<rsup|\<alpha\>-2>*E+h<rsup|\<alpha\>-1>*F|)>+\<cal-O\><around*|(|h<rsup|\<alpha\>>|)>>>|<row|<cell|>|<cell|=>|<cell|I+2*h<rsup|\<alpha\>-1>*F<rsub|s>+o<around*|(|h<rsup|\<alpha\>-1>|)>.>>>>
    </eqnarray*>

    Define now <math|M<rsup|h>\<assign\>\<nabla\><rsub|h>
    y<rsup|h>*<around*|(|I+h<rsup|\<alpha\>-1>*B<rsup|h>|)>>. A few
    computations lead to

    <\equation*>
      <tfrac|1|2>*<around*|[|<around*|(|M<rsup|h>|)><rsup|\<top\>>*M<rsup|h>-I|]>=h<rsup|\<alpha\>-1>*<around*|(|F<rsub|s>+B<rsub|s><rsup|h>|)>+o<around*|(|h<rsup|\<alpha\>-1>|)>,
    </equation*>

    from which follows, after a Taylor approximation (recall from the proof
    of Theorem <reference|thm:upper-bound-vk>, that this can be done for
    sufficiently small <math|h>):

    <\eqnarray*>
      <tformat|<table|<row|<cell|<frac|1|h<rsup|2*\<alpha\>-2>>*W<rsup|h><around*|(|x<rsub|3>,\<nabla\><rsub|h>
      y<rsup|h>|)>>|<cell|=>|<cell|<dfrac|1|2*h<rsup|2*\<alpha\>-2>>*<around*|[|Q<rsub|3><around*|(|x<rsub|3>,<around*|[|<around*|(|M<rsup|h>|)><rsup|\<top\>>*M<rsup|h>-I|]>/2|)>|\<nobracket\>>>>|<row|<cell|>|<cell|>|<cell|<around*|\<nobracket\>|<application-space|1em>+o<around*|(|<around*|\||<around*|(|M<rsup|h>|)><rsup|\<top\>>*M<rsup|h>-I|\|><rsup|2>|)>|]>>>|<row|<cell|>|<cell|=>|<cell|<dfrac|1|2>*Q<rsub|3><around*|(|x<rsub|3>,F<rsub|s>+B<rsub|s><rsup|h>|)>+o<around*|(|1|)>.>>>>
    </eqnarray*>

    Picking <math|d> such that <math|<around*|(|\<partial\><rsub|3>d\<otimes\>e<rsub|3>|)><rsub|s>=<around*|(|\<cal-L\><around*|(|x<rsub|3>,<wide|\<nabla\>|^>u-x<rsub|3>*<wide|\<nabla\>|^><rsup|2>v+<wide|B|\<check\>><rsup|h><rsub|s><around*|(|x<rsub|3>|)>|)>|)><rsub|s>>,
    e.g.

    <\equation*>
      d<around*|(|x<rprime|'>,x<rsub|3>|)>\<assign\><big|int><rsub|0><rsup|x<rsub|3>>\<cal-L\><around*|(|t,<grs>
      u-t*\<nabla\><rsup|2>v+<wide|B|\<check\>><rsup|h><rsub|s><around*|(|t|)>|)>*\<mathd\>t,
    </equation*>

    the term with <math|\<cal-L\>> in <math|Q<rsub|2>> cancels out and we
    obtain

    <\equation*>
      Q<rsub|3><around*|(|x<rsub|3>,F<rsub|s>+B<rsub|s><rsup|h>|)>=Q<rsub|2><around*|(|x<rsub|3>,<grs>
      u-x<rsub|3>*\<nabla\><rsup|2>v+<wide|B|\<check\>><rsup|h><rsub|s><around*|(|x<rsub|3>|)>|)>.
    </equation*>

    Note that as proved in Theorem <reference|thm:upper-bound-vk>, the
    properties of <math|\<cal-L\>> imply that the function
    <math|d\<in\>W<rsup|1,\<infty\>><around*|(|\<Omega\><rsub|1>,\<bbb-R\><rsup|3>|)>>
    so the previous computations are justified. We have therefore

    <\equation*>
      <frac|1|h<rsup|2*\<alpha\>-2>>*W<rsub|0><around*|(|x<rsub|3>,\<nabla\><rsub|h>
      y<rsup|h>|)>\<rightarrow\>Q<rsub|2><around*|(|x<rsub|3>,<grs>
      u-x<rsub|3>*\<nabla\><rsup|2>v+<wide|B|\<check\>><rsup|h><rsub|s><around*|(|x<rsub|3>|)>|)><text|
      a.e. in >\<omega\>,
    </equation*>

    and also <math|Q<rsub|2><around*|(|x<rsub|3>,A|)>\<lesssim\><around*|\||A|\|><rsup|2>>
    because <math|Q<rsub|3>> is in <math|L<rsup|\<infty\>>> (Assumption
    <reference|main-assumptions>.<reference|assumption:Q3-ess-bounded>).
    Because <math|u<rsub|i>,v\<in\>C<rsup|2><around*|(|<wide|\<omega\>|\<wide-bar\>>|)>>
    and <math|B<rsup|h>\<rightarrow\>B> in <math|L<rsup|\<infty\>>>, all
    arguments of <math|Q<rsub|2>> are uniformly bounded and we can apply
    dominated convergence to conclude:

    <\eqnarray*>
      <tformat|<table|<row|<cell|<frac|1|h<rsup|2*\<alpha\>-2>>*<big|int><rsub|\<Omega\><rsub|1>>W<rsub|0><around*|(|x<rsub|3>,\<nabla\><rsub|h>
      y<rsup|h>|)>>|<cell|<below|\<longrightarrow\>|h\<downarrow\>0>>|<cell|<frac|1|2>*<big|int><rsub|\<Omega\><rsub|1>>Q<rsub|2><around*|(|x<rsub|3>,<grs>
      u-x<rsub|3>*\<nabla\><rsup|2>v+<wide|B|\<check\>><rsup|h><rsub|s><around*|(|x<rsub|3>|)>|)>*\<mathd\>x>>|<row|<cell|>|<cell|=>|<cell|<frac|1|2>*<big|int><rsub|\<omega\>><wide|Q|\<wide-bar\>><rsub|2><around*|(|<grs>
      u,-\<nabla\><rsup|2>v|)>*\<mathd\>x<rprime|'>.>>>>
    </eqnarray*>

    It remains to prove that indeed <math|P<rsup|h><rsub|\<alpha\>><around*|(|y<rsup|h>|)>\<rightarrow\><around*|(|u,v|)>>
    in <math|X<rsub|\<alpha\>>>. We begin with the out-of-plane
    displacements: recall that <math|v<rsup|h><around*|(|x<rprime|'>|)>\<assign\><frac|1|h<rsup|\<alpha\>-2>>*<big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>y<rsup|h><rsub|3><around*|(|x<rprime|'>,x<rsub|3>|)>*\<mathd\>x<rsub|3>>,
    so we need to bound

    <\equation*>
      v<rsup|h>-v=h<rsup|2>*<big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>><big|int><rsub|0><rsup|x<rsub|3>>\<cal-L\><around*|(|t,<grs>
      u-t*\<nabla\><rsup|2>v+<wide|B|\<check\>><rsup|h><rsub|s><around*|(|t|)>|)>*\<mathd\>t,
    </equation*>

    in <math|W<rsup|1,2>>. As shown in Theorem
    <reference|thm:upper-bound-vk>, the smooth arguments and Lemma
    <reference|lem:l-bounded> imply that the integrand is uniformly bounded
    over <math|\<omega\>>, as well as its first derivatives. Hence
    <math|<around*|\<\|\|\>|v<rsup|h>-v|\<\|\|\>><rsub|1,2>=\<cal-O\><around*|(|h<rsup|2>|)>>.
    Finally, <math|u<rsup|h><around*|(|x<rprime|'>|)>\<assign\><frac|1|h<rsup|\<alpha\>-1>>*<big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>><around*|(|<around*|(|y<rsup|h>|)><rprime|'><around*|(|x<rprime|'>,x<rsub|3>|)>-x<rprime|'>|)>*\<mathd\>x<rsub|3>>
    and

    <\equation*>
      u<rsup|h>-u=h*<big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>><big|int><rsub|0><rsup|x<rsub|3>>\<cal-L\><around*|(|t,<grs>
      u-t*\<nabla\><rsup|2>v+<wide|B|\<check\>><rsup|h><rsub|s><around*|(|t|)>|)>*\<mathd\>t.
    </equation*>

    Arguing as before we conclude <math|<around*|\<\|\|\>|u<rsup|h>-u|\<\|\|\>><rsub|1,2>=\<cal-O\><around*|(|h<rsup|1>|)>>
    and the proof is complete.
  </proof>

  Together with the compactness results of Appendix
  <reference|sec:compactness-hierarchy>, this completes the necessary
  arguments showing convergence of the functionals, of their (almost)
  minimisers and of their minima. Next, we investigate the transition between
  <math|\<alpha\>\<less\>3> and <math|\<alpha\>\<gtr\>3>.

  <section|<math|\<Gamma\>>-convergence of the interpolating
  theory><label|sec:gamma-convergence-interpolation>

  <\notation*>
    Throughout this section we write <math|A<rsub|\<theta\>>\<assign\><grs>
    u<rsub|\<theta\>>+<tfrac|1|2>*\<nabla\>v<rsub|\<theta\>>\<otimes\>\<nabla\>v<rsub|\<theta\>>>
    for the strain induced by a pair of displacements
    <math|<around*|(|u<rsub|\<theta\>>,v<rsub|\<theta\>>|)>>. As before,
    <math|\<theta\>\<gtr\>0>.
  </notation*>

  We now set to prove Theorem <reference|thm:gamma-interpolating>, which
  states that the functional of generalised von K�rm�n type that we found in
  the preceding section,

  <\equation*>
    \<cal-I\><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|u<rsub|\<theta\>>,v<rsub|\<theta\>>|)>\<assign\><frac|1|2>*<big|int><rsub|\<omega\>><big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>Q<rsub|2><around*|(|x<rsub|3>,<sqrt|\<theta\>>*A<rsub|\<theta\>>-x<rsub|3>*\<nabla\><rsup|2>
    v<rsub|\<theta\>>+<wide|B|\<check\>><around*|(|x<rsub|3>|)>|)>*\<mathd\>x<rsub|3>*\<mathd\>x<rprime|'>,
  </equation*>

  interpolates between the two adjacent regimes as
  <math|\<theta\>\<rightarrow\>\<infty\>> or <math|\<theta\>\<rightarrow\>0>.
  As <math|\<theta\>> approaches infinity, we expect the optimal energy
  configurations to approach those of the linearised Kirchhoff model, whereas
  with <math|\<theta\>> tending to zero they should approach the linearised
  von K�rm�n model.

  For this section we must restrict ourselves to spaces where Korn-Poincar�
  type inequalities hold.

  <\definition>
    <label|def:xu-xv-spaces>Let

    <\equation*>
      X<rsub|u>\<assign\><around*|{|u\<in\>W<rsup|1,2><around*|(|\<omega\>;\<bbb-R\><rsup|2>|)>:<big|int><rsub|\<omega\>><gra>
      u=0<text| and ><big|int><rsub|\<omega\>>u=0|}>,
    </equation*>

    and

    <\equation*>
      X<rsub|v>\<assign\><around*|{|v\<in\>W<rsup|2,2><around*|(|\<omega\>;\<bbb-R\>|)>:<big|int><rsub|\<omega\>>\<nabla\>
      v=0<text| and ><big|int><rsub|\<omega\>>v=0|}>.
    </equation*>

    The product <math|X<rsub|u>\<times\>X<rsub|v>> is a Banach space when
    equipped with the product norm

    <\equation*>
      <around*|\<\|\|\>|w|\<\|\|\>><rsup|2><rsub|X<rsub|u>\<times\>X<rsub|v>>=<around*|\<\|\|\>|u|\<\|\|\>><rsub|1,2><rsup|2>+<around*|\<\|\|\>|v|\<\|\|\>><rsub|2,2><rsup|2>,<space|1em>w=<around*|(|u,v|)>\<in\>X<rsub|u>\<times\>X<rsub|v>.
    </equation*>

    We set <math|Y\<assign\>X<rsub|u>\<times\>X<rsub|v>> with the weak
    topologies.
  </definition>

  Additionally, from now on <em|we assume that <math|\<omega\>> is centered
  around the origin>. This condition is inessential but simplifies some of
  the computations by removing the need to shift functions. Finally, for the
  limit <math|\<theta\>\<rightarrow\>\<infty\>> we recall the definition of
  the space of maps with singular Hessian

  <\equation*>
    W<rsup|2,2><rsub|s\<nospace\>h><around*|(|\<omega\>|)>\<assign\><around*|{|v\<in\>W<rsup|2,2><around*|(|\<omega\>,\<bbb-R\>|)>:det
    \<nabla\><rsup|2>v=0<text| a.e.>|}>.
  </equation*>

  <paragraph*|Warning>The space <math|Y=X<rsub|u>\<times\>X<rsub|\<nu\>>> is
  different from the one used in the preceding sections!

  <\remark>
    <label|rem:xu-xv-spaces-energy-same>Working in
    <math|X<rsub|u>\<times\>X<rsub|v>> does not affect the energies: First we
    can always add an infinitesimal rigid motion to <math|u> and and any
    affine function to <math|v> without changing <math|<value|grs>u> or
    <math|\<nabla\><rsup|2>v>. Second, although the nonlinear term
    <math|\<nabla\>v\<otimes\>\<nabla\>v> <em|does> change after adding an
    affine function, the extra terms appearing happen to be a symmetric
    gradient which can be absorbed into <math|<value|grs> u> with a little
    help: For any <math|g<around*|(|x|)>=a\<cdot\>x+b> for
    <math|a,b\<in\>\<bbb-R\><rsup|2>>, we have

    <\eqnarray*>
      <tformat|<table|<row|<cell|\<nabla\><around*|(|v+g|)>\<otimes\>\<nabla\><around*|(|v+g|)>>|<cell|=>|<cell|\<nabla\>v\<otimes\>\<nabla\>v+a\<otimes\>a+a\<otimes\>\<nabla\>v+\<nabla\>v\<otimes\>a>>|<row|<cell|>|<cell|=>|<cell|\<nabla\>v\<otimes\>\<nabla\>v+<value|grs>
      z<eq-number><label|eq:shifted-v-nonlinear-term>>>>>
    </eqnarray*>

    where we set <math|z<around*|(|x|)>\<assign\><around*|(|2*v<around*|(|x|)>+a\<cdot\>x|)>*a\<in\>W<rsup|2,2><around*|(|\<omega\>;\<bbb-R\><rsup|2>|)>>.
    Therefore, for any fixed <math|u\<in\>W<rsup|1,2><around*|(|\<omega\>;\<bbb-R\><rsup|2>|)>,v\<in\>W<rsup|2,2><around*|(|\<omega\>|)>>
    one can choose <math|g<around*|(|x|)>=-<around*|[|<around*|(|\<nabla\>v|)><rsub|\<omega\>>\<cdot\>x+<around*|(|v|)><rsub|\<omega\>>|]>>
    and define

    <\equation*>
      <wide|u|~>=u+z+r,<application-space|1em><wide|v|~>=v+g,
    </equation*>

    with <math|r<around*|(|x|)>=R*x+c>, for constants
    <math|R\<assign\><frac|-1|<around*|\||\<omega\>|\|>>*<big|int><rsub|\<omega\>>\<nabla\><rsub|a>
    u+\<nabla\><rsub|a> z*\<mathd\>x\<in\>\<bbb-R\><rsup|2\<times\>2><rsub|ant>>
    and <math|c\<assign\><frac|-1|<around*|\||\<omega\>|\|>>*<big|int><rsub|\<omega\>>u<around*|(|x|)>+z<around*|(|x|)>+R*x*\<mathd\>x>.
    For <math|<wide|u|~>,<wide|v|~>> we then have on the one hand
    <math|<big|int><wide|u|~>=0,<big|int>\<nabla\><rsub|a> <wide|u|~>=0> and
    <math|<big|int><wide|v|~>=0,<big|int>\<nabla\><wide|v|~>=0> and on the
    other (note that <math|<value|grs> r=0>):

    <\equation*>
      I<around*|(|u,v|)>=I<around*|(|<wide|u|~>-z-r,<wide|v|~>-g|)><above|=|<text|<eqref|eq:shifted-v-nonlinear-term>>>I<around*|(|<wide|u|~>-r,<wide|v|~>|)>=I<around*|(|<wide|u|~>,<wide|v|~>|)>
    </equation*>

    as desired.
  </remark>

  Our first theorem identifies the types of convergence required in order to
  obtain precompactness of sequences of bounded energy.

  <\theorem>
    <label|thm:compactness-interpolating><dueto|Compactness>Let
    <math|<around*|(|u<rsub|\<theta\>>,v<rsub|\<theta\>>|)><rsub|\<theta\>\<gtr\>0>>
    be a sequence in <math|Y> with finite energy

    <\equation*>
      <below|sup|\<theta\>\<gtr\>0> \<cal-I\><rsub|v\<nospace\>K><rsup|\<theta\>><around*|(|u<rsub|\<theta\>>,v<rsub|\<theta\>>|)>\<leqslant\>C.
    </equation*>

    Then:

    <\enumerate>
      <item>If <math|\<theta\>\<uparrow\>\<infty\>> and
      <math|P<rsup|\<theta\>>:Y\<rightarrow\>X<rsub|v>:<around*|(|u,v|)>\<mapsto\>v>,
      then the sequence <math|P<rsup|\<theta\>><around*|(|u<rsub|\<theta\>>,v<rsub|\<theta\>>|)>=v<rsub|\<theta\>>>
      is weakly precompact in <math|W<rsup|2,2><around*|(|\<omega\>|)>> and
      the weak limit is in <math|X<rsub|v>\<cap\>W<rsup|2,2><rsub|s\<nospace\>h>>.
      Additionally <math|u<rsub|\<theta\>>> is weakly precompact in
      <math|W<rsup|1,2><around*|(|\<omega\>|)>>.

      <item>If <math|\<theta\>\<downarrow\>0> and
      <math|P<rsup|\<theta\>>:Y\<rightarrow\>X<rsub|u>\<times\>X<rsub|v>:<around*|(|u,v|)>\<mapsto\><around*|(|\<theta\><rsup|1/2>*u,v|)>>,
      then the sequence <math|P<rsup|\<theta\>><around*|(|u<rsub|\<theta\>>,v<rsub|\<theta\>>|)>=<around*|(|\<theta\><rsup|1/2>*u<rsub|\<theta\>>,v<rsub|\<theta\>>|)>>
      is weakly precompact in <math|W<rsup|1,2><around*|(|\<omega\>;\<bbb-R\><rsup|2>|)>\<times\>W<rsup|2,2><around*|(|\<omega\>|)>>
      and the weak limit is in <math|X<rsub|u>\<times\>X<rsub|v>>.
    </enumerate>
  </theorem>

  <\proof>
    By assumption:

    <\equation*>
      C\<geqslant\><big|int><rsub|\<omega\>><big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>Q<rsub|2><around*|(|x<rsub|3>,<sqrt|\<theta\>>*A<rsub|\<theta\>>-x<rsub|3>*\<nabla\><rsup|2>v<rsub|\<theta\>>+<wide|B|\<check\>><around*|(|x<rsub|3>|)>|)>*\<mathd\>x<rsub|3>*\<mathd\>x<rprime|'>
    </equation*>

    and by Lemma <reference|lem:q3-q2-uniform-lower-bound> we have the
    uniform lower bound

    <\equation*>
      Q<rsub|2><around*|(|x<rsub|3>,F|)>\<gtrsim\><around*|\||F|\|><rsup|2><text|
      for all symmetric >F<text| and >x<rsub|3>\<in\><around*|(|<frac*|-1|2>,<frac*|1|2>|)>,
    </equation*>

    so that <math|<big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>Q<rsub|2><around*|(|x<rsub|3>,F<around*|(|x<rsub|3>|)>|)>\<gtrsim\><big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>><around*|\||F<around*|(|x<rsub|3>|)>|\|><rsup|2>>.
    Now split the inner integral in half, and normalize to use Jensen's
    inequality. In the upper half:

    <\eqnarray*>
      <tformat|<table|<row|<cell|C>|<cell|\<geqslant\>>|<cell|<big|int><rsub|\<omega\>>2*<big|int><rsub|0><rsup|<frac*|1|2>>Q<rsub|2><around*|(|x<rsub|3>,<sqrt|\<theta\>>*A<rsub|\<theta\>>-x<rsub|3>*\<nabla\><rsup|2>v<rsub|\<theta\>>+<wide|B|\<check\>><around*|(|x<rsub|3>|)>|)>*\<mathd\>x<rsub|3>*\<mathd\>x<rprime|'>>>|<row|<cell|>|<cell|\<gtrsim\>>|<cell|<big|int><rsub|\<omega\>>2*<big|int><rsub|0><rsup|<frac*|1|2>><around*|\||<sqrt|\<theta\>>*A<rsub|\<theta\>>-x<rsub|3>*\<nabla\><rsup|2>v<rsub|\<theta\>>+<wide|B|\<check\>><around*|(|x<rsub|3>|)>|\|><rsup|2>*\<mathd\>x<rsub|3>*\<mathd\>x<rprime|'>>>|<row|<cell|>|<cell|\<gtrsim\>>|<cell|<big|int><rsub|\<omega\>><around*|\||2*<big|int><rsub|0><rsup|<frac*|1|2>><sqrt|\<theta\>>*A<rsub|\<theta\>>-x<rsub|3>*\<nabla\><rsup|2>v<rsub|\<theta\>>+<wide|B|\<check\>><around*|(|x<rsub|3>|)>*\<mathd\>x<rsub|3>|\|><rsup|2>*\<mathd\>x<rprime|'>>>|<row|<cell|>|<cell|=>|<cell|<big|int><rsub|\<omega\>><around*|\||<sqrt|\<theta\>>*A<rsub|\<theta\>>-<tfrac|1|4>*\<nabla\><rsup|2>v<rsub|\<theta\>>+c|\|><rsup|2>*\<mathd\>x<rprime|'>>>|<row|<cell|>|<cell|\<gtrsim\>>|<cell|<around*|\<\|\|\>|<sqrt|\<theta\>>*A<rsub|\<theta\>>-<tfrac|1|4>*\<nabla\><rsup|2>v<rsub|\<theta\>>|\<\|\|\>><rsub|0,2><rsup|2>-c<rsup|2>*<around*|\||\<omega\>|\|>.>>>>
    </eqnarray*>

    An analogous computation for the lower half of the interval results in

    <\equation*>
      C\<geqslant\><around*|\<\|\|\>|<sqrt|\<theta\>>*A<rsub|\<theta\>>+<tfrac|1|4>*\<nabla\><rsup|2>v<rsub|\<theta\>>|\<\|\|\>><rsub|0,2>
    </equation*>

    and bringing both bounds together we obtain:

    <\equation>
      <label|eq:thm:compactness-interpolating-1><around*|\<\|\|\>|<sqrt|\<theta\>>*A<rsub|\<theta\>>|\<\|\|\>><rsub|0,2>\<leqslant\>C<text|<space|1em>and<space|1em>><around*|\<\|\|\>|\<nabla\><rsup|2>v<rsub|\<theta\>>|\<\|\|\>><rsub|0,2>\<leqslant\>C.
    </equation>

    Two applications of Poincar�'s inequality to the second bound above now
    yield:

    <\equation*>
      <around*|\<\|\|\>|v<rsub|\<theta\>>|\<\|\|\>><rsub|2,2>\<leqslant\>C<text|
      for all >\<theta\>\<gtr\>0.
    </equation*>

    Therefore a subsequence <math|v<rsub|\<theta\>>\<rightharpoonup\>v> in
    <math|W<rsup|2,2><around*|(|\<omega\>|)>>. Since <math|X<rsub|v>> is
    convex, it is weakly closed and <math|v\<in\>X<rsub|v>>. By a diagonal
    sequence argument we can find smooth functions
    <math|<wide|u|~><rsub|\<theta\>>,<wide|v|~><rsub|\<theta\>>> such that
    <math|<around*|\<\|\|\>|<wide|v|~><rsub|\<theta\>>-v<rsub|\<theta\>>|\<\|\|\>><rsub|2,2>\<rightarrow\>0>
    and <math|<around*|\<\|\|\>|<wide|u|~><rsub|\<theta\>>-u<rsub|\<theta\>>|\<\|\|\>><rsub|1,2>\<rightarrow\>0>
    as <math|\<theta\>\<rightarrow\>\<infty\>>. With Lemma
    <reference|lem:nonlinear-membrane-strain-convergence> we have
    <math|<around*|\<\|\|\>|<wide|A|~><rsub|\<theta\>>-A<rsub|\<theta\>>|\<\|\|\>><rsub|0,2>\<rightarrow\>0>
    and we can apply <eqref|eq:thm:compactness-interpolating-1>, then Lemma
    <reference|lem:vanishing-strain-isometry> to
    <math|<wide|u|~><rsub|\<theta\>>,<wide|v|~><rsub|\<theta\>>> to conclude
    <math|det \<nabla\><rsup|2><wide|v|~><rsub|\<theta\>>\<rightharpoonup\>0>
    in the sense of distributions. But Lemma
    <reference|lem:convergence-in-distribution-of-det> implies that <math|det
    \<nabla\><rsup|2><wide|v|~><rsub|\<theta\>>\<rightharpoonup\>det
    \<nabla\><rsup|2>v> in <math|\<cal-D\><rprime|'>> as well, so by
    uniqueness <math|det \<nabla\><rsup|2>v=0> a.e. and
    <math|v\<in\>X<rsub|v>\<cap\>W<rsup|2,2><rsub|s\<nospace\>h>>.

    Now consider <eqref|eq:thm:compactness-interpolating-1> again and observe
    that with the Sobolev embedding <math|W<rsup|1,2><around*|(|\<omega\>|)>\<hookrightarrow\>L<rsup|4><around*|(|\<omega\>|)>>
    we know that

    <\equation*>
      <around*|\<\|\|\>|\<nabla\>v<rsub|\<theta\>>\<otimes\>\<nabla\>v<rsub|\<theta\>>|\<\|\|\>><rsub|0,2>=<around*|\<\|\|\>|\<nabla\>v<rsub|\<theta\>>|\<\|\|\>><rsup|2><rsub|0,4>\<lesssim\><around*|\<\|\|\>|\<nabla\>v<rsub|\<theta\>>|\<\|\|\>><rsub|1,2><rsup|2>\<leqslant\><around*|\<\|\|\>|v<rsub|\<theta\>>|\<\|\|\>><rsup|2><rsub|2,2>\<leqslant\>C.
    </equation*>

    An application of the triangle inequality implies then

    <equation-lab|<label|eq:thm:compactness-interpolating-2><around*|\<\|\|\>|<sqrt|\<theta\>>*<grs>
    u<rsub|\<theta\>>|\<\|\|\>><rsub|0,2>\<leqslant\>C+C*<sqrt|\<theta\>>,|\<dagger\>>

    hence, by Korn-Poincar� (Corollary <reference|cor:korn-poincare>),
    <math|<around*|(|u<rsub|\<theta\>>|)><rsub|\<theta\>\<gtr\>0>> is bounded
    in <math|W<rsup|1,2>> when <math|\<theta\>\<rightarrow\>\<infty\>>. This
    concludes the proof of the first statement.

    For the second statement we take <math|\<theta\>\<downarrow\>0>. It only
    remains to prove precompactness for <math|u<rsub|\<theta\>>> since the
    previous computation for <math|<around*|(|v<rsub|\<theta\>>|)><rsub|\<theta\>\<gtr\>0>>
    applies for all <math|\<theta\>>. But it follows directly from
    <eqref|eq:thm:compactness-interpolating-2> above: again with Corollary
    <reference|cor:korn-poincare>, the sequence
    <math|<around*|(|\<theta\><rsup|1/2>*u<rsub|\<theta\>>|)><rsub|\<theta\>\<gtr\>0>>
    is bounded in <math|W<rsup|1,2>>, so it contains a weakly convergent
    subsequence <math|\<theta\><rsup|1/2>*u<rsub|\<theta\>>\<rightharpoonup\>u>
    and the limit is in the convex set <math|X<rsub|u>>.
  </proof>

  We begin the proof of <math|\<Gamma\>>-convergence in Theorem
  <reference|thm:gamma-interpolating> with the lower and upper bound and a
  few technical lemmas for the passage from <math|\<alpha\>=3> to
  <math|\<alpha\>\<less\>3>.

  <\theorem>
    <label|thm:lower-bound-vk-to-lki><dueto|Lower bound, von K�rm�n to
    linearised Kirchhoff>Set <math|X\<assign\>X<rsub|v>> with weak
    convergence and define the continuous projection
    <math|P<rsup|\<theta\>>:Y\<rightarrow\>X:<around*|(|u,v|)>\<mapsto\>v>.
    Let <math|<around*|(|u<rsub|\<theta\>>,v<rsub|\<theta\>>|)><rsub|\<theta\>\<gtr\>0>>
    be a sequence in <math|Y> such that <math|P<rsup|\<theta\>><around*|(|u<rsub|\<theta\>>,v<rsub|\<theta\>>|)>\<rightarrow\>v>
    in <math|X> as <math|\<theta\>\<uparrow\>\<infty\>>. Then

    <\equation*>
      <below|linf|\<theta\>\<uparrow\>\<infty\>>
      \<cal-I\><rsub|v\<nospace\>K><rsup|\<theta\>><around*|(|u<rsub|\<theta\>>,v<rsub|\<theta\>>|)>\<geqslant\>\<cal-I\><rsub|l\<nospace\>K\<nospace\>i><around*|(|v|)>.
    </equation*>
  </theorem>

  <\proof>
    We must consider two cases.

    <no-indent><underline|Case 1>: <em|<math|v\<in\>X<rsub|v><rsup|0>\<assign\>X<rsub|v>\<cap\>W<rsup|2,2><rsub|s\<nospace\>h><around*|(|\<omega\>|)>>,
    hence <math|\<cal-I\><rsub|l\<nospace\>K\<nospace\>i><around*|(|v|)>\<less\>\<infty\>>.>

    We can minimise the inner integral pointwise and obtain a lower bound:

    <\eqnarray*>
      <tformat|<table|<row|<cell|\<cal-I\><rsub|v\<nospace\>K><rsup|\<theta\>><around*|(|u<rsub|\<theta\>>,v<rsub|\<theta\>>|)>>|<cell|=>|<cell|<frac|1|2>*<big|int><rsub|\<omega\>><big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>Q<rsub|2><around*|(|x<rsub|3>,<sqrt|\<theta\>>*A<rsub|\<theta\>>-x<rsub|3>*\<nabla\><rsup|2>v<rsub|\<theta\>>+<wide|B|\<check\>><around*|(|x<rsub|3>|)>|)>*\<mathd\>x<rsub|3>*\<mathd\>x<rprime|'>>>|<row|<cell|>|<cell|\<geqslant\>>|<cell|<frac|1|2>*<big|int><rsub|\<omega\>><below|min|A\<in\>\<bbb-R\><rsup|2\<times\>2>>
      <big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>Q<rsub|2><around*|(|x<rsub|3>,A-x<rsub|3>*\<nabla\><rsup|2>v<rsub|\<theta\>>+<wide|B|\<check\>><around*|(|x<rsub|3>|)>|)>*\<mathd\>x<rsub|3>*\<mathd\>x<rprime|'>>>|<row|<cell|>|<cell|<above|=|>>|<cell|\<cal-I\><rsub|l\<nospace\>K\<nospace\>i><around*|(|v<rsub|\<theta\>>|)>.>>>>
    </eqnarray*>

    By Remark <reference|rem:integrability-effective-forms>
    <math|<wide|Q|\<wide-bar\>><rsub|2><rsup|\<star\>>> is convex, therefore
    <math|\<cal-I\><rsub|l\<nospace\>K\<nospace\>i>> is w.s.l.s.c. in
    <math|L<rsup|2>> <cite-detail|fonseca_modern_2007|Theorem 5.14>, and we
    have by the convergence <math|v<rsub|\<theta\>>\<rightharpoonup\>v> in
    <math|W<rsup|2,2>>:

    <\equation*>
      <below|linf|\<theta\>\<uparrow\>\<infty\>>
      \<cal-I\><rsub|v\<nospace\>K><rsup|\<theta\>><around*|(|u<rsub|\<theta\>>,v<rsub|\<theta\>>|)>\<geqslant\><below|linf|\<theta\>\<uparrow\>\<infty\>>
      \<cal-I\><rsub|l\<nospace\>K\<nospace\>i><around*|(|v<rsub|\<theta\>>|)>\<geqslant\>\<cal-I\><rsub|l\<nospace\>K\<nospace\>i><around*|(|v|)>.
    </equation*>

    <no-indent><underline|Case 2>: <em|<math|v\<nin\>X<rsub|v><rsup|0>>,
    hence <math|\<cal-I\><rsub|l\<nospace\>K\<nospace\>i><around*|(|v|)>=+\<infty\>>.>

    We need to show that <math|\<cal-I\><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|u<rsub|\<theta\>>,v<rsub|\<theta\>>|)>>
    diverges. To prove this by contradiction assume that

    <\equation*>
      <below|linf|\<theta\>\<uparrow\>\<infty\>>
      \<cal-I\><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|u<rsub|\<theta\>>,v<rsub|\<theta\>>|)>\<less\>\<infty\>,
    </equation*>

    then there exists some subsequence (not relabelled) such that

    <\equation*>
      sup<rsub|\<theta\>\<gtr\>0> \<cal-I\><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|u<rsub|\<theta\>>,v<rsub|\<theta\>>|)>\<leqslant\>C.
    </equation*>

    By Theorem <reference|thm:compactness-interpolating> this subsequence is
    bounded in <math|X<rsub|u>\<times\>X<rsub|v>> and we may choose
    <math|<wide|u|~><rsub|\<theta\>>\<in\>C<rsup|\<infty\>><around*|(|<wide|\<omega\>|\<wide-bar\>>;\<bbb-R\><rsup|2>|)>,<wide|v|~><rsub|\<theta\>>\<in\>C<rsup|\<infty\>><around*|(|<wide|\<omega\>|\<wide-bar\>>|)>>
    such that

    <\equation*>
      <around*|\<\|\|\>|v<rsub|\<theta\>>-<wide|v|~><rsub|\<theta\>>|\<\|\|\>><rsub|2,2>\<rightarrow\>0<text|
      and ><around*|\<\|\|\>|u<rsub|\<theta\>>-<wide|u|~><rsub|\<theta\>>|\<\|\|\>><rsub|1,2>\<rightarrow\>0<text|
      as >\<theta\>\<rightarrow\>\<infty\>.
    </equation*>

    Then:

    <\eqnarray*>
      <tformat|<table|<row|<cell|<around*|\<\|\|\>|<grs>
      <wide|u|~><rsub|\<theta\>>+<tfrac|1|2>*\<nabla\><wide|v|~><rsub|\<theta\>>\<otimes\>\<nabla\><wide|v|~><rsub|\<theta\>>|\<\|\|\>><rsub|0,2>>|<cell|\<leqslant\>>|<cell|<around*|\<\|\|\>|<grs>
      <wide|u|~><rsub|\<theta\>>-<grs> u<rsub|\<theta\>>|\<\|\|\>><rsub|0,2>+<around*|\<\|\|\>|<grs>
      u<rsub|\<theta\>>+<tfrac|1|2>*\<nabla\>v<rsub|\<theta\>>\<otimes\>\<nabla\>v<rsub|\<theta\>>|\<\|\|\>><rsub|0,2>>>|<row|<cell|>|<cell|>|<cell|<application-space|1em>+<tfrac|1|2>*<around*|\<\|\|\>|\<nabla\><wide|v|~><rsub|\<theta\>>\<otimes\>\<nabla\><wide|v|~><rsub|\<theta\>>-\<nabla\>v<rsub|\<theta\>>\<otimes\>\<nabla\>v<rsub|\<theta\>>|\<\|\|\>><rsub|0,2>,>>>>
    </eqnarray*>

    and Lemma <reference|lem:nonlinear-membrane-strain-convergence> below and
    estimate <eqref|eq:thm:compactness-interpolating-1>,
    <math|<around|\<\|\|\>|<grs> u<rsub|\<theta\>>+<tfrac|1|2>*\<nabla\>v<rsub|\<theta\>>\<otimes\>\<nabla\>v<rsub|\<theta\>>|\<\|\|\>><rsub|0,2>\<lesssim\>\<theta\><rsup|<frac*|-1|2>>>,
    yield the convergence:

    <\equation>
      <label|eq:convergence-vk-li:1><around*|\<\|\|\>|<grs>
      <wide|u|~><rsub|\<theta\>>+<tfrac|1|2>*\<nabla\><wide|v|~><rsub|\<theta\>>\<otimes\>\<nabla\><wide|v|~><rsub|\<theta\>>|\<\|\|\>><rsub|0,2>\<longrightarrow\>0<text|
      as >\<theta\>\<rightarrow\>+\<infty\>,
    </equation>

    Because <math|<wide|u|~><rsub|\<theta\>>,<wide|v|~><rsub|\<theta\>>> are
    smooth, we can use <eqref|eq:convergence-vk-li:1> to apply Lemma
    <reference|lem:vanishing-strain-isometry> and obtain

    <\equation*>
      det \<nabla\><rsup|2><wide|v|~><rsub|\<theta\>><above|\<longrightarrow\>|\<cal-D\><rprime|'>>0.
    </equation*>

    But Lemma <reference|lem:convergence-in-distribution-of-det>
    provides<\footnote>
      In fact, the strong <math|L<rsup|2>> convergence
      <math|\<nabla\><rsup|2><wide|v|~><rsub|\<theta\>>-\<nabla\><rsup|2>v<rsub|\<theta\>>\<rightarrow\>0>
      implies convergence in <math|L<rsup|1>> of the determinants, hence in
      <math|\<cal-D\><rprime|'>> so the Lemma is not necessary here.
    </footnote>

    <\equation*>
      det \<nabla\><rsup|2><wide|v|~><rsub|\<theta\>>
      <above|\<longrightarrow\>|\<cal-D\><rprime|'>> det \<nabla\><rsup|2>v,
    </equation*>

    leading to the contradiction <math|det \<nabla\><rsup|2>v=0> and the
    proof is complete.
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
    See <cite-detail|dacorogna_direct_2007|<todo|page...>>
  </proof>

  <\lemma>
    <label|lem:nonlinear-membrane-strain-convergence>Let
    <math|z,z<rsub|\<varepsilon\>>\<in\>W<rsup|1,2><around*|(|\<omega\>;\<bbb-R\><rsup|2>|)>>
    be such that <math|z<rsub|\<varepsilon\>>\<rightharpoonup\>z> in
    <math|W<rsup|1,2>> as <math|\<varepsilon\>\<rightarrow\>0>. Then

    <\equation*>
      <around*|\<\|\|\>|z<rsub|\<varepsilon\>>\<otimes\>z<rsub|\<varepsilon\>>-z\<otimes\>z|\<\|\|\>><rsub|0,2>\<rightarrow\>0.
    </equation*>
  </lemma>

  <\proof>
    By the Sobolev embedding <math|W<rsup|1,2>\<hookrightarrow\>L<rsup|4>> we
    have <math|z<rsub|\<varepsilon\>>\<rightarrow\>z> in <math|L<rsup|4>> and

    <\eqnarray*>
      <tformat|<table|<row|<cell|<around*|\||z<rsub|\<varepsilon\>>\<otimes\>z<rsub|\<varepsilon\>>-z\<otimes\>z|\|><rsup|2>>|<cell|\<leqslant\>>|<cell|<around*|\||z<rsub|\<varepsilon\>>\<otimes\><around*|(|z<rsub|\<varepsilon\>>-z|)>|\|><rsup|2>+<around*|\||<around*|(|z<rsub|\<varepsilon\>>-z|)>\<otimes\>z|\|><rsup|2>>>|<row|<cell|>|<cell|=>|<cell|<around*|\||z<rsub|\<varepsilon\>>|\|><rsup|4>*<around*|\||<around*|(|z<rsub|\<varepsilon\>>-z|)>|\|><rsup|4>+<around*|\||<around*|(|z<rsub|\<varepsilon\>>-z|)>|\|><rsup|4>*<around*|\||z|\|><rsup|4>>>|<row|<cell|>|<cell|\<rightarrow\>>|<cell|0>>>>
    </eqnarray*>

    as <math|\<varepsilon\>\<rightarrow\>0>.
  </proof>

  <\theorem>
    <label|thm:upper-bound-vk-to-lki><dueto|Upper bound, von K�rm�n to
    linearised Kirchhoff>Set <math|X<rsup|0><rsub|v>\<assign\>X<rsub|v>\<cap\>W<rsup|2,2><rsub|s\<nospace\>h><around*|(|\<omega\>|)>>.
    Let <math|\<theta\>\<rightarrow\>\<infty\>> and fix some displacement
    <math|v\<in\>X<rsub|v>>. As in Theorem
    <reference|thm:lower-bound-vk-to-lki>, let
    <math|P<rsup|\<theta\>>:Y\<rightarrow\>X:<around*|(|u,v|)>\<mapsto\>v>.
    There exist maps <math|Q<rsup|\<theta\>>:X<rsub|v><rsup|0>\<rightarrow\>Y>
    such that <math|P<rsup|\<theta\>><around*|(|Q<rsup|\<theta\>><around*|(|v|)>|)>\<rightarrow\>v>
    in <math|W<rsup|2,2><around*|(|\<omega\>|)>> and
    <math|\<cal-I\><rsub|v\<nospace\>K><rsup|\<theta\>><around*|(|Q<rsup|\<theta\>><around*|(|v|)>|)>\<rightarrow\>\<cal-I\><rsub|l\<nospace\>K\<nospace\>i><around*|(|v|)>>.
  </theorem>

  <\proof>
    By Theorem <reference|thm:density-singular-hessian> we can work with
    functions <math|v\<in\>\<cal-V\><rsub|0>>, see <eqref|def:V0>, which are
    smooth with singular Hessian, since they are dense in the restriction to
    <math|X<rsub|v>>. By <cite-detail|friesecke_hierarchy_2006|Proposition 9>
    there exists a displacement <math|u:\<omega\>\<rightarrow\>\<bbb-R\><rsup|2>>
    in <math|W<rsup|2,2><around*|(|\<omega\>;\<bbb-R\><rsup|2>|)>> such that

    <equation-lab|<label|eq:thm:upper-bound-vk-to-lki><grs>
    u+<tfrac|1|2>*\<nabla\>v\<otimes\>\<nabla\>v=0.|\<dagger\>>

    Fix <math|\<delta\>\<gtr\>0> and, using Corollary
    <reference|cor:representation-matrix-minimizer>, choose smooth functions
    <math|\<alpha\>\<in\>C<rsup|\<infty\>><around*|(|<wide|\<omega\>|\<wide-bar\>>|)>,g\<in\>C<rsup|\<infty\>><around*|(|<wide|\<omega\>|\<wide-bar\>>;\<bbb-R\><rsup|2>|)>>
    such that

    <\equation*>
      <around*|\<\|\|\>|<value|grs> g+\<alpha\>*\<nabla\><rsup|2>v-A<rsub|min>|\<\|\|\>><rsup|2><rsub|0,2>\<less\>\<delta\>,
    </equation*>

    where <math|A<rsub|min>\<in\>L<rsup|\<infty\>><around*|(|\<omega\>;\<bbb-R\><rsup|2\<times\>2><rsub|sym>|)>>
    is defined as

    <\equation*>
      A<rsub|min>\<assign\><below|argmin |A\<in\>\<bbb-R\><rsup|2\<times\>2><rsub|sym>><big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>Q<rsub|2><around*|(|t,A-t*\<nabla\><rsup|2>v+<wide|B|\<check\>><around*|(|t|)>|)>*\<mathd\>t.
    </equation*>

    Define now the recovery sequence <math|Q<rsup|\<theta\>><around*|(|v|)>\<assign\><around*|(|u<rsub|\<theta\>>,v<rsub|\<theta\>>|)>>
    with

    <\equation*>
      u<rsub|\<theta\>>\<assign\>u+<tfrac|1|<sqrt|\<theta\>>>*<around*|(|\<alpha\>*\<nabla\>v+g|)>,<application-space|1em>v<rsub|\<theta\>>\<assign\>v-<tfrac|1|<sqrt|\<theta\>>>*\<alpha\>.
    </equation*>

    Clearly <math|P<rsup|\<theta\>><around*|(|u<rsub|\<theta\>>,v<rsub|\<theta\>>|)>=v-\<theta\><rsup|<frac*|-1|2>>*\<alpha\>\<rightarrow\>v>
    as <math|\<theta\>\<rightarrow\>\<infty\>> in
    <math|W<rsup|2,2><around*|(|\<omega\>|)>>. Furthermore

    <\equation*>
      <sqrt|\<theta\>>*<grs> u<rsub|\<theta\>>=<sqrt|\<theta\>>*<grs> u+<grs>
      g+<around*|(|\<nabla\>\<alpha\>\<otimes\>\<nabla\>v|)><rsub|s>+\<alpha\>*\<nabla\><rsup|2>
      v
    </equation*>

    <\equation*>
      <tfrac|<sqrt|\<theta\>>|2>*\<nabla\>v<rsub|\<theta\>>\<otimes\>\<nabla\>v<rsub|\<theta\>>=<tfrac|<sqrt|\<theta\>>|2>*\<nabla\>v\<otimes\>\<nabla\>v+<tfrac|1|2*<sqrt|\<theta\>>>*\<nabla\>\<alpha\>\<otimes\>\<nabla\>\<alpha\>-<around*|(|\<nabla\>\<alpha\>\<otimes\>\<nabla\>v|)><rsub|s>,
    </equation*>

    and<\footnote>
      Observe that this line implies that <math|v> appears with the correct
      scaling (i.e. none) in <math|v<rsub|\<theta\>>>.
    </footnote>

    <\equation*>
      -t*\<nabla\><rsup|2> v<rsub|\<theta\>>=-t*\<nabla\><rsup|2>
      v+<tfrac|t|<sqrt|\<theta\>>>*\<nabla\><rsup|2> \<alpha\>,
    </equation*>

    so that, using <eqref|eq:thm:upper-bound-vk-to-lki> and the fact that the
    product <math|<around*|\<\|\|\>|\<nabla\>\<alpha\>\<otimes\>\<nabla\>\<alpha\>|\<\|\|\>><rsub|0,2>=<around*|\<\|\|\>|\<nabla\>\<alpha\>|\<\|\|\>><rsub|0,4><rsup|2>>
    is bounded we have

    <\eqnarray*>
      <tformat|<table|<row|<cell|\<cal-I\><rsub|v\<nospace\>K><rsup|\<theta\>><around*|(|u<rsub|\<theta\>>,v<rsub|\<theta\>>|)>>|<cell|=>|<cell|<frac|1|2>*<big|int><rsub|\<omega\>><big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>Q<rsub|2><around*|(|t,<sqrt|\<theta\>>*<around|(|<grs>
      u<rsub|\<theta\>>+<tfrac|1|2>*\<nabla\>v<rsub|\<theta\>>\<otimes\>\<nabla\>v<rsub|\<theta\>>|)>|\<nobracket\>>>>|<row|<cell|>|<cell|>|<cell|<application-space|1em><around*|\<nobracket\>|<phantom|<tfrac|1|2>>-t*\<nabla\><rsup|2>
      v<rsub|\<theta\>>+<wide|B|\<check\>><around*|(|t|)>|)>*\<mathd\>t*\<mathd\>x<rprime|'>>>|<row|<cell|>|<cell|=>|<cell|<frac|1|2>*<big|int><rsub|\<omega\>><big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>Q<rsub|2><around*|(|t,<grs>
      g+\<alpha\>*\<nabla\><rsup|2> v-t*\<nabla\><rsup|2>
      v<around*|\<nobracket\>|+<wide|B|\<check\>><around*|(|t|)>|)>*\<mathd\>t*\<mathd\>x<rprime|'>|\<nobracket\>>>>|<row|<cell|>|<cell|>|<cell|<application-space|2em>+\<cal-O\><around*|(|\<theta\><rsup|<frac*|-1|2>>|)>>>>>
    </eqnarray*>

    Now subtract and add <math|A<rsub|min>> inside <math|Q<rsub|2>> and use
    Cauchy's inequality (Lemma <reference|lem:q2-scalar-product>) with
    <math|\<varepsilon\>=<sqrt|\<delta\>>>:

    <\eqnarray*>
      <tformat|<cwith|1|1|1|1|cell-row-span|1>|<cwith|1|1|1|1|cell-col-span|3>|<cwith|1|1|1|1|cell-hyphen|n>|<cwith|1|1|1|1|cell-halign|l>|<table|<row|<cell|<application-space|2em><application-space|2em><big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>Q<rsub|2><around*|(|t,<value|grs>
      g+\<alpha\>*\<nabla\><rsup|2>v-t*\<nabla\><rsup|2>v+<wide|B|\<check\>>|)>*\<mathd\>t>|<cell|\<leqslant\>>|<cell|>>|<row|<cell|<application-space|2em><application-space|2em>>|<cell|\<leqslant\>>|<cell|<around*|(|1+<sqrt|\<delta\>>|)>*<big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>Q<rsub|2><around*|(|t,A<rsub|min>-t*\<nabla\><rsup|2>v+<wide|B|\<check\>>|)>*\<mathd\>t>>|<row|<cell|>|<cell|>|<cell|+<around*|(|1+<tfrac|1|4*<sqrt|\<delta\>>>|)>*<wide*|<big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>Q<rsub|2><around*|(|t,<value|grs>
      g+\<alpha\>*\<nabla\><rsup|2>v-A<rsub|min>|)>*\<mathd\>t|\<wide-squnderbrace\>><rsub|\<lesssim\><around*|\<\|\|\>|<value|grs>
      g+\<alpha\>*\<nabla\><rsup|2>v-A<rsub|min>|\<\|\|\>><rsup|2><rsub|0,2>\<less\>\<delta\>>>>|<row|<cell|>|<cell|=>|<cell|<big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>Q<rsub|2><around*|(|t,A<rsub|min>-t*\<nabla\><rsup|2>v+<wide|B|\<check\>>|)>*\<mathd\>t+\<cal-O\><rsub|\<delta\>\<downarrow\>0><around*|(|<sqrt|\<delta\>>|)>.>>>>
    </eqnarray*>

    We plug this in and apply dominated convergence:<\footnote>
      Recall that <math|Q<rsub|2><around*|(|x<rsub|3>,A|)>\<lesssim\><around*|\||A|\|><rsup|2>>
      because <math|Q<rsub|3>\<in\>L<rsup|\<infty\>>> (Assumption
      <reference|main-assumptions>.<reference|assumption:Q3-ess-bounded>).
      Since <math|\<alpha\>,g> are bounded in <math|W<rsup|2,2>> and
      <math|B<rsup|h>\<rightarrow\>B> in <math|L<rsup|\<infty\>>>, all
      arguments of <math|Q<rsub|2>> are uniformly bounded, the domain is
      bounded and we can apply dominated convergence.
    </footnote>\ 

    <\eqnarray*>
      <tformat|<table|<row|<cell|\<cal-I\><rsub|v\<nospace\>K><rsup|\<theta\>><around*|(|u<rsub|\<theta\>>,v<rsub|\<theta\>>|)>>|<cell|\<leqslant\>>|<cell|<frac|1|2>*<big|int><rsub|\<omega\>><big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>Q<rsub|2><around*|(|t,A<rsub|min>-t*\<nabla\><rsup|2>
      v+<wide|B|\<check\>><around*|(|t|)>|)>*\<mathd\>t*\<mathd\>x<rprime|'>>>|<row|<cell|>|<cell|>|<cell|<application-space|2em>+\<cal-O\><around*|(|\<theta\><rsup|<frac*|-1|2>>|)>+\<cal-O\><around*|(|<sqrt|\<delta\>>|)>>>|<row|<cell|>|<cell|<above|\<longrightarrow\>|\<theta\>\<uparrow\>\<infty\>>>|<cell|<frac|1|2>*<big|int><rsub|\<omega\>><big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>Q<rsub|2><around*|(|t,A<rsub|min>-t*\<nabla\><rsup|2>
      v+<wide|B|\<check\>><around*|(|t|)>|)>*\<mathd\>t*\<mathd\>x<rprime|'>>>|<row|<cell|>|<cell|>|<cell|<application-space|2em>+\<cal-O\><rsub|\<delta\>\<downarrow\>0><around*|(|<sqrt|\<delta\>>|)>.>>>>
    </eqnarray*>

    The proof is concluded by letting <math|\<delta\>\<rightarrow\>0>.
  </proof>

  We finish the proof of Theorem <reference|thm:gamma-interpolating> with the
  lower and upper bounds for the transition from <math|\<alpha\>=3> to
  <math|\<alpha\>\<gtr\>3>. The lack of constraints in the limit functional
  makes the proofs straightforward.

  <\theorem>
    <label|thm:lower-bound-vk-to-lvk><dueto|Lower bound, von K�rm�n to
    linearised von K�rm�n>Set <math|X\<assign\>X<rsub|u>\<times\>X<rsub|v>>
    and define the continuous maps <math|P<rsup|\<theta\>>:Y\<rightarrow\>X:<around*|(|u,v|)>\<mapsto\><around*|(|\<theta\><rsup|1/2>*u,v|)>>.
    Let <math|<around*|(|u<rsub|\<theta\>>,v<rsub|\<theta\>>|)><rsub|\<theta\>\<gtr\>0>>
    be a sequence in <math|Y> such that <math|P<rsup|\<theta\>><around*|(|u<rsub|\<theta\>>,v<rsub|\<theta\>>|)>\<rightarrow\><around*|(|u,v|)>>
    in <math|X> as <math|\<theta\>\<downarrow\>0>. Then

    <\equation*>
      <below|linf|\<theta\>\<downarrow\>0>
      \<cal-I\><rsub|v\<nospace\>K><rsup|\<theta\>><around*|(|u<rsub|\<theta\>>,v<rsub|\<theta\>>|)>\<geqslant\>\<cal-I\><rsub|l\<nospace\>v\<nospace\>K><around*|(|u,v|)>.
    </equation*>
  </theorem>

  <\proof>
    Observe first that <math|<around*|(|\<nabla\>v<rsub|\<theta\>>|)><rsub|\<theta\>\<gtr\>0>>
    is bounded in the <math|W<rsup|2,2>> norm so we know as before that
    <math|<around*|\<\|\|\>|\<nabla\>v<rsub|\<theta\>>\<otimes\>\<nabla\>v<rsub|\<theta\>>|\<\|\|\>><rsub|0,2>=<around*|\<\|\|\>|\<nabla\>v<rsub|\<theta\>>|\<\|\|\>><rsub|0,4><rsup|2>\<leqslant\>C>
    by the Sobolev embedding <math|W<rsup|1,2>\<hookrightarrow\>L<rsup|4>>.
    Therefore we have:

    <\equation*>
      <sqrt|\<theta\>>*A<rsub|\<theta\>>=<sqrt|\<theta\>|>*<grs>
      u<rsub|\<theta\>>+<frac|<sqrt|\<theta\>>|2>*\<nabla\>v<rsub|\<theta\>>\<otimes\>\<nabla\>v<rsub|\<theta\>>\<rightharpoonup\><grs>
      u<text|<space|1em>in >L<rsup|2><text| as >\<theta\>\<downarrow\>0.
    </equation*>

    The functional <math|\<cal-I\><rsub|v\<nospace\>K><rsup|\<theta\>>> is a
    <math|\<Gamma\>>-limit under weak convergence, so it is w.s.l.s.c. and:

    <\eqnarray*>
      <tformat|<table|<row|<cell|<below|linf|\<theta\>\<downarrow\>0>
      \<cal-I\><rsub|v\<nospace\>K><rsup|\<theta\>><around*|(|u<rsub|\<theta\>>,v<rsub|\<theta\>>|)>>|<cell|\<geqslant\>>|<cell|<frac|1|2>*<big|int><rsub|\<omega\>><big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>Q<rsub|2><around*|(|x<rsub|3>,<grs>
      u-x<rsub|3>*\<nabla\><rsup|2>v+<wide|B|\<check\>><around*|(|x<rsub|3>|)>|)>*\<mathd\>x<rsub|3>*\<mathd\>x<rprime|'>>>|<row|<cell|>|<cell|=>|<cell|\<cal-I\><rsub|l\<nospace\>v\<nospace\>K><around*|(|u,v|)>.>>>>
    </eqnarray*>
  </proof>

  <\theorem>
    <label|thm:upper-bound-vk-to-lvk><dueto|Upper bound, von K�rm�n to
    linearised von K�rm�n>Let <math|\<theta\>\<searrow\>0> and
    <math|<around*|(|u,v|)>\<in\>X\<assign\>X<rsub|u>\<times\>X<rsub|v>>,
    <math|P<rsup|\<theta\>>> as given in Theorem
    <reference|thm:lower-bound-vk-to-lvk>. There exist maps
    <math|Q<rsup|\<theta\>>:X\<rightarrow\>Y> such that
    <math|P<rsup|\<theta\>><around*|(|Q<rsup|\<theta\>><around*|(|u,v|)>|)>\<rightarrow\><around*|(|u,v|)>>
    in <math|X> and <math|\<cal-I\><rsub|v\<nospace\>K><rsup|\<theta\>><around*|(|Q<rsup|\<theta\>><around*|(|u,v|)>|)>\<rightarrow\>\<cal-I\><rsub|l\<nospace\>v\<nospace\>K><around*|(|u,v|)>>.
  </theorem>

  <\proof>
    Define <math|Q<rsup|\<theta\>><around*|(|u,v|)>=<around*|(|u<rsub|\<theta\>>,v<rsub|\<theta\>>|)>>
    with

    <\equation*>
      u<rsub|\<theta\>>\<assign\>\<theta\><rsup|-1/2>*u<text|<space|1em>and<space|1em>>v<rsub|\<theta\>>\<assign\>v.
    </equation*>

    Clearly <math|P<rsup|\<theta\>><around*|(|Q<rsup|\<theta\>><around*|(|u,v|)>|)>\<equiv\><around*|(|u,v|)>>
    and

    <\equation*>
      \<theta\><rsup|1/2>*<around*|(|<grs>
      u<rsub|\<theta\>>+<tfrac|1|2>*\<nabla\>v<rsub|\<theta\>>\<otimes\>\<nabla\>v<rsub|\<theta\>>|)>=<grs>
      u+<tfrac|1|2>*\<theta\><rsup|1/2>*\<nabla\>v\<otimes\>\<nabla\>v
      <below|\<longrightarrow\>|\<theta\>\<downarrow\>0> <grs> u
      <text|<space|1em>a.e.>
    </equation*>

    Consequently, by dominated convergence

    <\eqnarray*>
      <tformat|<table|<row|<cell|\<cal-I\><rsub|v\<nospace\>K><rsup|\<theta\>><around*|(|u<rsub|\<theta\>>,v<rsub|\<theta\>>|)>>|<cell|=>|<cell|<frac|1|2>*<big|int><rsub|\<omega\>><big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>Q<rsub|2><around*|(|x<rsub|3>,<sqrt|\<theta\>>*<around|(|<grs>
      u<rsub|\<theta\>>+<tfrac|1|2>*\<nabla\>v<rsub|\<theta\>>\<otimes\>\<nabla\>v<rsub|\<theta\>>|)>|\<nobracket\>>>>|<row|<cell|>|<cell|>|<cell|<application-space|1em><around*|\<nobracket\>|<phantom|<tfrac|1|2>>-t*\<nabla\><rsup|2>
      v<rsub|\<theta\>>+<wide|B|\<check\>><around*|(|x<rsub|3>|)>|)>*\<mathd\>x<rsub|3>*\<mathd\>x<rprime|'>>>|<row|<cell|>|<cell|<below|\<longrightarrow\>|\<theta\>\<downarrow\>0>>|<cell|<frac|1|2>*<big|int><rsub|\<omega\>><big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>Q<rsub|2><around*|(|x<rsub|3>,<grs>
      u-x<rsub|3>*\<nabla\><rsup|2> v+<wide|B|\<check\>><around*|(|x<rsub|3>|)>|)>*\<mathd\>x<rsub|3>*\<mathd\>x<rprime|'>>>|<row|<cell|>|<cell|<above|=|>>|<cell|\<cal-I\><rsub|l\<nospace\>v\<nospace\>K><around*|(|u,v|)>,>>>>
    </eqnarray*>

    as desired.
  </proof>

  <section|Approximation and representation
  theorems><label|sec:approximation-and-representation>

  A key ingredient in the proofs of the upper bounds is the density of
  certain smooth functions in the space where the energy is minimised. In
  particular, for the case <math|\<alpha\>\<in\><around*|(|2,3|)>> we obtain
  a result proving that <math|W<rsup|2,2>> maps with singular Hessian can be
  approximated by smooth functions with the same property. In order to apply
  the results of <cite|schmidt_plate_2007> we restrict ourselves to
  isometries which partition <math|\<omega\>> into finitely many so-called
  <em|bodies> and <em|arms>.<\footnote>
    See Definition <reference|def:bodies-arms>.
  </footnote> The space

  <\equation*>
    \<cal-A\><rsub|0>\<assign\><around*|{|y\<in\>C<rsup|\<infty\>><around*|(|<wide|\<omega\>|\<wide-bar\>>|)>:y<text|
    is an isometry finitely partitioning >\<omega\>|}>,
  </equation*>

  is known to be dense in the <math|W<rsup|2,2>>-isometries. We show first
  that

  <\equation*>
    \<cal-A\><rsub|1>\<assign\><around*|{|y\<in\>\<cal-A\><rsub|0>:n<rsub|3>\<neq\>0<text|
    a.e. with >n=y<rsub|,1>\<wedge\>y<rsub|,2>|}>
  </equation*>

  is dense in <math|\<cal-A\><rsub|0>>, then that

  <\equation>
    <label|def:V0>\<cal-V\><rsub|0>\<assign\><around|{|v\<in\>C<rsup|\<infty\>><around*|(|<wide|\<omega\>|\<wide-bar\>>|)>:\<exists\>\<eta\>\<gtr\>0<text|
    s.t. >\<eta\>*v=y<rsub|3><text| for some >y\<in\>\<cal-A\><rsub|1>|}>
  </equation>

  is <math|W<rsup|2,2>>-dense in <math|W<rsup|2,2><rsub|s\<nospace\>h>>.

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

    <\big-figure|<with|gr-mode|<tuple|group-edit|edit-props>|gr-frame|<tuple|scale|1cm|<tuple|0.490001gw|0.480003gh>>|gr-geometry|<tuple|geometry|0.847575par|0.422181par|center>|gr-grid|<tuple|empty>|gr-grid-old|<tuple|cartesian|<point|0|0>|1>|gr-edit-grid-aspect|<tuple|<tuple|axes|none>|<tuple|1|none>|<tuple|10|none>>|gr-edit-grid|<tuple|empty>|gr-edit-grid-old|<tuple|cartesian|<point|0|0>|1>|gr-point-size|1ln|gr-line-width|0.5ln|gr-snap|<tuple|control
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

    Since <math|<around*|\||R<rsub|\<varepsilon\>>-I|\|><rsup|2>=O<around*|(|1-cos
    \<varepsilon\>|)>=O<around*|(|sin \<varepsilon\>|)>>, it is possible to
    pick <math|\<delta\>> such that <math|<around*|\||R<rsub|\<varepsilon\>>-I|\|>\<less\>\<varepsilon\><rsub|0>/<around*|\<\|\|\>|y|\<\|\|\>><rsub|2,2>>
    and the proof is complete.
  </proof>

  <\theorem>
    <label|thm:density-singular-hessian>Let
    <math|\<omega\>\<subset\>\<bbb-R\><rsup|2>> be a bounded, convex,
    Lipschitz domain. Then the set <math|\<cal-V\><rsub|0>> is
    <math|W<rsup|2,2>>-dense in <math|W<rsup|2,2><rsub|s\<space\>h><around*|(|\<omega\>|)>>.
    In particular <math|det \<nabla\><rsup|2>v=0> for all
    <math|v\<in\>\<cal-V\><rsub|0>>.
  </theorem>

  <\remark>
    In <cite-detail|friesecke_hierarchy_2006|Theorem 7>, maps
    <math|u\<in\>W<rsup|1,2><around*|(|\<omega\>,\<bbb-R\><rsup|2>|)>> with
    <math|det \<nabla\>u\<gtr\>0> such that
    <math|\<nabla\><rsup|\<top\>>u*\<nabla\>u+\<nabla\>v\<otimes\>\<nabla\>v=I>
    are built from maps <math|v\<in\>W<rsub|s\<nospace\>h><rsup|2,2><around*|(|\<omega\>|)>>
    under the condition that <math|<around*|\<\|\|\>|\<nabla\>v|\<\|\|\>><rsub|\<infty\>>\<less\>1>.
    This additional requirement for the existence of the isometries
    <math|y=<around*|(|id+u,v|)>> is necessary and is the reason for the
    factor <math|\<eta\>> in the definition of <math|\<cal-V\><rsub|0>>
    (since we want to approximate any <math|v\<in\>W<rsup|2,2><rsub|s\<nospace\>h>>
    with arbitrarily large gradient). Indeed if we require <math|det
    \<nabla\>u\<gtr\>0> then

    <\equation*>
      0\<less\>det<rsup|2> \<nabla\>u=det
      <around*|(|\<nabla\><rsup|\<top\>>u*\<nabla\>u|)>=det
      <around*|(|I-\<nabla\>v\<otimes\>\<nabla\>v|)>=1-<around*|\||\<nabla\>v|\|><rsup|2>,
    </equation*>

    and the requirement follows.<\footnote>
      One way to see this intuitively is that it shouldn't be possible to
      construct isometries from vertical displacement fields <math|v> with
      large gradients. A complementary view to have is that any linear map
      with matrix <math|e\<otimes\>e> is a projection onto the vector
      <math|e>, and has eigenvectors <math|e> and <math|e<rsup|\<perp\>>>,
      with respective eigenvalues <math|<around*|\||e|\|><rsup|2>> and
      <math|0>, as can be readily checked. This means that
      <math|<around*|\||e|\|>> must be <math|\<less\>1> or
      <math|I-e\<otimes\>e> will have one non-positive eigenvalue, hence
      non-positive determinant.
    </footnote>
  </remark>

  <\proof>
    <\footnote>
      We are grateful to Prof. Hornung for the help provided with this proof.
    </footnote>

    <\step|Approximation>
      Let <math|v\<in\>W<rsup|2,2><rsub|s\<nospace\>h><around*|(|\<omega\>|)>>
      and <math|\<varepsilon\>\<gtr\>0>. By
      <cite-detail|friesecke_hierarchy_2006|Theorem 10>, we can find
      <math|\<eta\>=\<eta\><around*|(|\<varepsilon\>|)>\<gtr\>0> and
      <math|<wide|v|~>\<in\>W<rsup|2,2><rsub|s\<nospace\>h><around*|(|\<omega\>|)>\<cap\>W<rsup|1,\<infty\>><around*|(|\<omega\>|)>>
      s.t. <math|<around*|\<\|\|\>|v-<wide|v|~>|\<\|\|\>><rsub|2,2>\<less\>\<varepsilon\>/2>
      and <math|<around*|\<\|\|\>|\<nabla\>\<eta\><wide|v|~>|\<\|\|\>><rsub|\<infty\>>\<less\>1/2>.
      One can now apply <cite-detail|friesecke_hierarchy_2006|Theorem 7> to
      construct an isometry <math|<wide|y|~>\<in\>W<rsup|2,2><around*|(|\<omega\>;\<bbb-R\><rsup|3>|)>>
      whose out-of-plane component <math|<wide|y|~><rsub|3>=\<eta\>*<wide|v|~>>.
      By <cite-detail|schmidt_plate_2007|Proposition 2.3><\footnote>
        It is in order to apply this theorem that we require the additional
        assumption (wrt. Assumption <reference|domain-assumptions>) of
        convexity of the domain.
      </footnote> we find a smooth <math|y\<in\>\<cal-A\><rsub|0>> such that
      <math|<around*|\<\|\|\>|y-<wide|y|~>|\<\|\|\>><rsub|2,2>\<less\>\<varepsilon\>*\<eta\>/2>
      and in particular <math|<around*|\<\|\|\>|y<rsub|3>-<wide|y|~><rsub|3>|\<\|\|\>><rsub|2,2>\<less\>\<varepsilon\>*\<eta\>/2>.
      By Lemma <reference|lem:A1-dense-in-A0> we can even assume that
      <math|y\<in\>\<cal-A\><rsub|1>>. Setting
      <math|\<psi\>\<assign\>y<rsub|3>/\<eta\>\<in\>\<cal-V\><rsub|0>> we
      conclude

      <\equation*>
        <around*|\<\|\|\>|v-\<psi\>|\<\|\|\>><rsub|2,2>\<leqslant\><around*|\<\|\|\>|v-<wide|v|~>|\<\|\|\>><rsub|2,2>+<around*|\<\|\|\>|<wide|v|~>-\<psi\>|\<\|\|\>><rsub|2,2>\<less\>\<varepsilon\>.
      </equation*>
    </step>

    <step|Inclusion|Let <math|v\<in\>\<cal-V\><rsub|0>> with
    <math|\<eta\>*v=y<rsub|3>,\<eta\>\<gtr\>0> for some smooth isometry
    <math|y\<in\>\<cal-A\><rsub|1>>. Recall that the second fundamental form
    <math|\<Iota\>\<Iota\><rsub|<around*|(|y|)>>> of any smooth isometric
    immersion <math|y> is singular and the identity
    <math|\<nabla\><rsup|2>y<rsub|j>=-\<Iota\>\<Iota\><rsub|<around*|(|y|)>>*n<rsub|j>>
    holds for all <math|j\<in\><around*|{|1,2,3|}>>, where
    <math|n=y<rsub|,1>\<wedge\>y<rsub|,2>>.<\footnote>
      See <cite-detail|muller_regularity_2005|Proposition 3> for a proof for
      <math|W<rsup|2,2>> isometries on Lipschitz domains.
    </footnote> Therefore <math|det \<nabla\><rsup|2>\<eta\>*v=det<around*|(|-II<rsub|<around*|(|y|)>>*n<rsub|3>|)>=0>
    and the proof is finished.>
  </proof>

  We note that the following similar statement can be proved using the same
  approximation arguments and <cite-detail|hornung_approximation_2011|Theorem
  1> (with the bonus of in addition holding for more general domains).

  <\theorem>
    Let <math|\<omega\>\<subset\>\<bbb-R\><rsup|2>> be a bounded, simply
    connected, Lipshitz domain whose boundary contains a set
    <math|\<Sigma\>=<wide|\<Sigma\>|\<wide-bar\>>\<subset\>\<partial\>
    \<omega\>> with <math|\<cal-H\><rsup|1><around*|(|\<Sigma\>|)>=0> such
    that on its complement <math|\<partial\>\<omega\> \\ \<Sigma\>> the outer
    unit normal to <math|\<omega\>> exists and is continuous.

    Then the set <math|W<rsup|2,2><rsub|s\<space\>h><around*|(|\<omega\>|)>\<cap\>C<rsup|\<infty\>><around*|(|<wide|\<omega\>|\<wide-bar\>>|)>>
    is <math|W<rsup|2,2>>-dense in <math|W<rsup|2,2><rsub|s\<space\>h><around*|(|\<omega\>|)>>.
  </theorem>

  Once one can work with smooth functions, the essential tool for the
  construction of the recovery sequences for
  <math|\<alpha\>\<in\><around*|(|2,3|)>> is the following representation
  theorem for maps with singular Hessian and its corollary, both following
  <cite|schmidt_plate_2007> very closely. A crucial component in the proof of
  the result in that paper is the ability to use approximations partitioning
  the domain in regions over which they are affine. This is in close
  connection to the <em|rigidity property> for <math|W<rsup|2,2>>-isometries
  proved in <cite-detail|pakzad_sobolev_2004|Theorem II>: every point of
  their domain lies either on an open set or on a segment connecting the
  boundaries where the map is affine.

  <\theorem>
    <label|thm:representation-matrix>Let <math|v\<in\>\<cal-V\><rsub|0>> and
    <math|A\<in\>C<rsup|\<infty\>><around*|(|<wide|\<omega\>|\<wide-bar\>>,\<bbb-R\><rsup|2\<times\>2><rsub|sym>|)>>
    such that <math|A\<equiv\>0> in a neighbourhood of
    <math|<around*|{|\<nabla\><rsup|2>v=0|}>>. There exist maps
    <math|\<alpha\>,g<rsub|1>,g<rsub|2>\<in\>C<rsup|\<infty\>><around*|(|<wide|\<omega\>|\<wide-bar\>>|)>>
    such that <math|\<alpha\>=g<rsub|i>=0> on
    <math|<around*|{|\<nabla\><rsup|2>v=0|}>> and

    <\equation*>
      A=<grs> g+\<alpha\>*\<nabla\><rsup|2>v.
    </equation*>
  </theorem>

  <\proof>
    Let <math|\<eta\>\<gtr\>0,y\<in\>\<cal-A\><rsub|1>> s.t.
    <math|\<eta\>*v=y<rsub|3>> and <math|n<rsub|3>\<neq\>0> a.e. in
    <math|\<omega\>>, where <math|n=y<rsub|,1>\<wedge\>y<rsub|,2>> is the
    unit normal vector. Using that <math|\<nabla\><rsup|2>y<rsub|3>=-\<Iota\>\<Iota\><rsub|<around*|(|y|)>>*n<rsub|3>>
    holds by virtue of <math|y> being an isometry, we have that

    <\equation*>
      <around*|{|x<rprime|'>\<in\>\<omega\>:\<nabla\><rsup|2>v<around*|(|x<rprime|'>|)>=0|}>=<around*|{|x<rprime|'>\<in\>\<omega\>:II<rsub|<around*|(|y|)>><around*|(|x<rprime|'>|)>=0|}>
    </equation*>

    up to a set of measure zero. But then <math|A\<equiv\>0> in a
    neighbourhood of <math|<around*|{|II<rsub|<around*|(|y|)>>=0|}>>, and we
    can apply <cite-detail|schmidt_plate_2007|Lemma 3.3> to <math|y> in order
    to obtain functions <math|<wide|\<alpha\>|~>,g<rsub|1>,g<rsub|2>\<in\>C<rsup|\<infty\>><around*|(|<wide|\<omega\>|\<wide-bar\>>|)>>
    s.t. <math|<wide|\<alpha\>|~>,g<rsub|1>,g<rsub|2>=0> on
    <math|<around*|{|\<nabla\><rsup|2>v=0|}>> and

    <\equation*>
      A=<value|grs> g+\<alpha\>*\<nabla\><rsup|2>v
    </equation*>

    with <math|\<alpha\>\<assign\>-<wide|\<alpha\>|~>*\<eta\>/n<rsub|3>>.
  </proof>

  <\corollary>
    <label|cor:representation-matrix-minimizer><dueto|<cite|schmidt_plate_2007>>Let
    <math|v\<in\>\<cal-V\><rsub|0>> and define for every
    <math|x<rprime|'>\<in\>\<omega\>>

    <\equation*>
      A<rsub|min><around*|(|x<rprime|'>|)>=<below|argmin
      |A\<in\>\<bbb-R\><rsup|2\<times\>2><rsub|sym>><big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>Q<rsub|2><around*|(|t,A-t*\<nabla\><rsup|2>v<around*|(|x<rprime|'>|)>+<wide|B|\<check\>><rsub|s>|)>*\<mathd\>t.
    </equation*>

    Then <math|A<rsub|min>\<in\>L<rsup|2><around*|(|\<omega\>;\<bbb-R\><rsup|2\<times\>2><rsub|sym>|)>>
    and there exist sequences of functions
    <math|\<alpha\><rsub|k>\<in\>C<rsup|\<infty\>><around*|(|<wide|\<omega\>|\<wide-bar\>>|)>,g<rsub|k>\<in\>C<rsup|\<infty\>><around*|(|<wide|\<omega\>|\<wide-bar\>>;\<bbb-R\><rsup|2>|)>>
    such that

    <\equation*>
      <around*|\<\|\|\>|<value|grs> g<rsub|k>+\<alpha\><rsub|k>*\<nabla\><rsup|2>v-A<rsub|min>|\<\|\|\>><rsub|L<rsup|2><around*|(|\<omega\>,\<bbb-R\><rsup|2\<times\>2>|)>>
      \<longrightarrow\> 0<text| as >k\<rightarrow\>\<infty\>.
    </equation*>
  </corollary>

  <\proof>
    Let <math|k\<in\>\<bbb-N\>> be arbitrary. First, on the set
    <math|<around*|{|\<nabla\><rsup|2>v=0|}>> we trivially have
    <math|A<rsub|min>\<equiv\>A<rsub|0>> a constant matrix. Now let
    <math|A<rsub|k>\<in\>C<rsup|\<infty\>><rsub|0><around*|(|<around*|{|\<nabla\><rsup|2>
    v\<neq\>0|}>,\<bbb-R\><rsup|2\<times\>2>|)>> such that

    <\equation*>
      <around*|\<\|\|\>|A<rsub|k>-<around*|(|A<rsub|min>-A<rsub|0>|)>|\<\|\|\>><rsub|L<rsup|2><around*|(|\<omega\>,\<bbb-R\><rsup|2\<times\>2>|)>>\<less\><tfrac|1|k>
    </equation*>

    and use Theorem <reference|thm:representation-matrix> to pick smooth
    <math|\<alpha\><rsub|k>,<wide|g|~><rsub|k>> with support on
    <math|<around*|{|\<nabla\><rsup|2> v\<neq\>0|}>> and

    <\equation*>
      A<rsub|k>=<grs> <wide|g|~><rsub|k>+\<alpha\><rsub|k>*\<nabla\><rsup|2>
      v.
    </equation*>

    Set <math|g<rsub|k><around*|(|x<rprime|'>|)>=<wide|g|~><rsub|k><around*|(|x<rprime|'>|)>+A<rsub|0>*x<rprime|'>>.
    Then:

    <\equation*>
      <around*|\<\|\|\>|<grs> g<rsub|k>+\<alpha\><rsub|k>*\<nabla\><rsup|2>
      v-A<rsub|min>|\<\|\|\>><rsub|L<rsup|2>>=<around*|\<\|\|\>|<grs>
      <wide|g|~><rsub|k>+\<alpha\><rsub|k>*\<nabla\><rsup|2>
      v-<around*|(|A<rsub|min>-A<rsub|0>|)>|\<\|\|\>><rsub|L<rsup|2>>\<less\><tfrac|1|k>.
    </equation*>
  </proof>

  <chapter|Properties and characterisation of
  minimisers><label|chap:minimisers>

  In this chapter we pursue two goals: First we develop a characterisation of
  minimisers for the lower range <math|\<alpha\>\<in\><around*|(|2,4|)>> of
  scalings in Theorem <reference|thm:lki-minimizers> and for the upper range
  <math|\<alpha\>\<gtr\>4> in Theorem <reference|thm:lvk-minimisers>. The
  results indicate that the characteristic shapes are roughly (infinitesimal)
  cylinders and paraboloids respectively. Together with the interpolating
  property of the regime <math|\<alpha\>=4> from Section
  <reference|sec:gamma-convergence-interpolation> this leads us to conjecture
  that minimisers in this regime will experience a stark qualitative change
  for some critical (order of) magnitude <math|\<theta\><rsub|c>\<gtr\>0> of
  the parameter. Second, we take some first steps investigating in this
  direction with proofs of existence, uniqueness and global minimisation for
  small values of <math|\<theta\>> in Section
  <reference|sec:structure-minimisers-interpolating>.

  <section|Optimal configurations in the linearised regimes>

  This first section contains the proofs of the following two theorems.

  <\theorem>
    <label|thm:lki-minimizers>Up to the addition of an affine transformation,
    the minimisers of <math|\<cal-I\><rsub|l\<nospace\>K\<nospace\>i>> are of
    the form

    <\equation*>
      v<around*|(|x<rprime|'>|)>=<frac|1|2>*x<rprime|'><rsup|\<top\>>*F*x,
    </equation*>

    where

    <\equation*>
      F\<in\>\<cal-N\>\<assign\>argmin <around*|{|Q<rsub|2><rsup|\<ast\>><around*|(|F-F<rsub|0>|)>:F\<in\>\<bbb-R\><rsup|2\<times\>2><rsub|sym>,det
      F=0|}>
    </equation*>

    and <math|Q<rsub|2><rsup|\<ast\>>,F<rsub|0>> are given in Proposition
    <reference|pro:effective-q2bar>.
  </theorem>

  <\theorem>
    <label|thm:lvk-minimisers>The minimisers of
    <math|\<cal-I\><rsub|l\<nospace\>v\<nospace\>K>> are of the form

    <\equation*>
      u<around*|(|x<rprime|'>|)>=E<rsub|0>*x<rprime|'><text|<space|1em>and<space|1em>>v<around*|(|x<rprime|'>|)>=<frac|1|2>*x<rprime|'><rsup|\<top\>>*F<rsub|0>*x<rprime|'>,
    </equation*>

    where <math|E<rsub|0>,F<rsub|0>\<in\>\<bbb-R\><rsub|sym><rsup|2\<times\>2>>
    are constants depending on <math|Q<rsub|2>> and <math|B> which are
    explicitly computed in Proposition <reference|pro:representation-q2bar>.
    <math|u> is unique up to an infinitesimal rotation and <math|v> up to the
    addition of an affine transformation.
  </theorem>

  We start with <math|\<cal-I\><rsub|l\<nospace\>K\<nospace\>i>> and,
  mimicking <cite-detail|schmidt_plate_2007|Proposition 3.5>, we seek to
  compute a representation of the form <math|<wide|Q|\<wide-bar\>><rsup|\<star\>><rsub|2>>
  which dispenses with the minimum:

  <\proposition>
    <label|pro:effective-q2bar>Let <math|<wide|Q|\<wide-bar\>><rsup|\<star\>><rsub|2>>
    be given as in <eqref|eq:q2bar>:

    <\equation*>
      <wide|Q|\<wide-bar\>><rsup|\<star\>><rsub|2><around*|(|F|)>\<assign\><below|min|E\<in\>\<bbb-R\><rsup|2\<times\>2>>
      <wide|Q|\<wide-bar\>><rsub|2><around*|(|E,F|)>=<below|min|E\<in\>\<bbb-R\><rsub|sym><rsup|2\<times\>2>><big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>Q<rsub|2><around*|(|t,E+t*F+<wide|B|\<check\>><around*|(|t|)>|)>*\<mathd\>t.
    </equation*>

    There exist a quadratic form <math|Q<rsub|2><rsup|\<ast\>>> strictly
    convex over <math|\<bbb-R\><rsup|2\<times\>2><rsub|sym>> and constants
    <math|F<rsub|0>\<in\>\<bbb-R\><rsup|2\<times\>2>,a<rsub|0>\<in\>\<bbb-R\>>,
    all explicitly computable in terms of the coefficients of
    <math|Q<rsub|2>> and <math|B>, such that:

    <\equation*>
      <wide|Q|\<wide-bar\>><rsup|\<star\>><rsub|2><around*|(|F|)>=Q<rsub|2><rsup|\<ast\>><around*|(|F-F<rsub|0>|)>+a<rsub|0><text|,
      for all >F\<in\>\<bbb-R\><rsup|2\<times\>2><rsub|sym>.
    </equation*>
  </proposition>

  An immediate consequence is that in the homogeneous case (cf. Section
  <reference|sec:linear-misfit-interpolating>), the linearised Kirchhoff
  energy reduces to a pure bending energy term:

  <\corollary>
    <label|cor:lki-homogeneous>If <math|Q<rsub|2><around*|(|t,A|)>=Q<rsub|2><around*|(|A|)>>
    and <math|B<around*|(|t|)>=t*I> then one has

    <\equation*>
      <wide|Q|\<wide-bar\>><rsup|\<star\>><rsub|2><around*|(|F|)>=<frac|1|12>*Q<rsub|2><around*|(|F-I|)>.
    </equation*>

    Therefore:

    <\equation*>
      \<cal-I\><rsub|l\<nospace\>K\<nospace\>i><around*|(|v|)>=<choice|<tformat|<cwith|1|-1|1|1|cell-halign|r>|<table|<row|<cell|<frac|1|24>*<big|int><rsub|\<omega\>>Q<rsub|2><around*|(|\<nabla\><rsup|2>v-I|)>>|<cell|<text|if
      >v\<in\>W<rsup|2,2><rsub|s\<nospace\>h>,>>|<row|<cell|+\<infty\>>|<cell|<text|otherwise>.>>>>>
    </equation*>
  </corollary>

  For the proof of Proposition <reference|pro:effective-q2bar> we require the
  following:

  <\lemma>
    <label|lem:momenta-of-M>Let <math|t\<mapsto\>M<around*|(|t|)>\<in\>\<bbb-R\><rsup|n\<times\>n><rsub|sym>>
    for <math|t\<in\><around*|(|<frac*|-1|2>,<frac*|1|2>|)>> be a measurable
    map such that <math|M<around*|(|t|)>> is positive definite for each
    <math|t> and define its moments

    <\equation*>
      M<rsub|0>\<assign\><big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>M<around*|(|t|)>,<application-space|1em>M<rsub|1>\<assign\><big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>t*M<around*|(|t|)>,<application-space|1em>M<rsub|2>\<assign\><big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>t<rsup|2>*M<around*|(|t|)>.
    </equation*>

    Then <math|M<rsub|0>>, <math|M<rsub|2>> and
    <math|M<rsup|\<ast\>>\<assign\>M<rsub|2>-M<rsub|1>*M<rsub|0><rsup|-1>M<rsub|1>>
    are positive definite.
  </lemma>

  <\proof>
    Define first <math|\<delta\><around*|(|t|)>\<assign\><below|inf|x>
    <frac|x<rsup|\<top\>>*M<around*|(|t|)>*x|<around*|\||x|\|><rsup|2>>>, a
    measurable function with <math|\<delta\><around*|(|t|)>\<gtr\>0> for
    every \ <math|t\<in\><around*|(|<frac*|-1|2>,<frac*|1|2>|)>>. Then

    <\equation*>
      x<rsup|\<top\>>*M<rsub|0>*x=x<rsup|\<top\>>*<big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>M<around*|(|t|)>*\<mathd\>t*x\<geqslant\><big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>\<delta\><around*|(|t|)>*\<mathd\>t*<around*|\||x|\|><rsup|2>=\<delta\><rsub|0>*<around*|\||x|\|><rsup|2>
    </equation*>

    with <math|\<delta\><rsub|0>\<gtr\>0>. Analogously:

    <\eqnarray*>
      <tformat|<table|<row|<cell|x<rsup|\<top\>>*<big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>t<rsup|2>*M<around*|(|t|)>*\<mathd\>t*x>|<cell|\<geqslant\>>|<cell|<big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>t<rsup|2>*\<delta\><around*|(|t|)>*\<mathd\>t*<around*|\||x|\|><rsup|2>>>|<row|<cell|>|<cell|\<geqslant\>>|<cell|<big|int><rsub|<around*|{|<frac*|1|3>\<less\><around*|\||t|\|>\<less\><frac*|1|2>|}>>t<rsup|2>*\<delta\><around*|(|t|)>*\<mathd\>t*<around*|\||x|\|><rsup|2>>>|<row|<cell|>|<cell|\<geqslant\>>|<cell|<tfrac|1|9>*\<delta\><rsub|1>*<around*|\||x|\|><rsup|2>,>>>>
    </eqnarray*>

    for some <math|\<delta\><rsub|1>\<gtr\>0>, and this concludes the proof
    for <math|M<rsub|0>> and <math|M<rsub|2>>. We now claim that in order to
    prove that <math|M<rsup|\<ast\>>=M<rsub|2>-M<rsub|1>*M<rsub|0><rsup|-1>M<rsub|1>>
    is positive definite, one can assume that <math|M<rsub|0>=I>. Indeed,
    suppose we have proved that for any map
    <math|t\<mapsto\><wide|M|~><around*|(|t|)>\<in\>\<bbb-R\><rsup|n\<times\>n><rsub|sym>>
    with <math|<wide|M|~><rsub|0>=I> and <math|<wide|M|~><around*|(|t|)>\<geqslant\><wide|\<delta\>|~><around*|(|t|)>*I>\<gtr\>0
    for every <math|t>, one has

    <equation-lab|<label|eq:lem:momenta:assume><wide|M|~><rsub|2>-<wide|M|~><rsub|1>*<wide|M|~><rsub|1>\<geqslant\>0.|\<dagger\>>

    Now let <math|M<around*|(|t|)>\<geqslant\>\<delta\><around*|(|t|)>*I\<gtr\>0>
    be any positive definite matrix function: by the preceding argument its
    first moment <math|M<rsub|0>> is positive definite, so it has an inverse
    <math|M<rsub|0><rsup|-1>> which has a \ positive definite square root
    <math|M<rsub|0><rsup|-<frac*|1|2>>> (Proposition
    <reference|pro:properties-positive-matrices>). Because matrix order is
    preserved by conjugation we have the following equivalences:

    <\eqnarray*>
      <tformat|<table|<row|<cell|M<rsub|2>>|<cell|\<geqslant\>>|<cell|M<rsub|1>*M<rsub|0><rsup|-1>*M<rsub|1>>>|<row|<cell|\<Leftrightarrow\><application-space|1em>M<rsub|0><rsup|<frac*|-1|2>>*M<rsub|2>*M<rsub|0><rsup|<frac*|-1|2>>>|<cell|\<geqslant\>>|<cell|M<rsub|0><rsup|<frac*|-1|2>>*M<rsub|1>*M<rsub|0><rsup|<frac*|-1|2>>*M<rsub|0><rsup|<frac*|-1|2>>*M<rsub|1>*M<rsub|0><rsup|<frac*|-1|2>>>>|<row|<cell|\<Leftrightarrow\><application-space|1em><wide|M|~><rsub|2>>|<cell|\<geqslant\>>|<cell|<wide|M|~><rsub|1>*<wide|M|~><rsub|1>,>>>>
    </eqnarray*>

    where we defined <math|<wide|M|~><around*|(|t|)>\<assign\>M<rsub|0><rsup|<frac*|-1|2>>*M<around*|(|t|)>*M<rsub|0><rsup|<frac*|-1|2>>\<gtr\>0>
    and its moments in the obvious manner. In particular,
    <math|<wide|M|~><rsub|0>=I>, the inequalities hold and with the
    assumption <eqref|eq:lem:momenta:assume> the proof is finished.

    It remains only to show <eqref|eq:lem:momenta:assume>, assuming that we
    have some <math|<wide|M|~><around*|(|t|)>> such that
    <math|<wide|M|~><rsub|0>=I>. Fix some
    <math|0\<leqslant\>\<Lambda\>\<in\>\<bbb-R\><rsup|2\<times\>2><rsub|sym>>
    and consider the quantity<\footnote>
      We thank Julian Braun for suggesting this approach.
    </footnote>

    <\eqnarray*>
      <tformat|<table|<row|<cell|0>|<cell|\<leqslant\>>|<cell|<big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>><around*|(|t*<wide|M|~><rsup|<frac*|1|2>><around*|(|t|)>-<wide|M|~><rsup|<frac*|1|2>><around*|(|t|)>*\<Lambda\>|)><rsup|\<top\>>*<around*|(|t*<wide|M|~><rsup|<frac*|1|2>><around*|(|t|)>-<wide|M|~><rsup|<frac*|1|2>><around*|(|t|)>*\<Lambda\>|)>*\<mathd\>t>>|<row|<cell|>|<cell|=>|<cell|<big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>><around*|(|t*I-\<Lambda\>|)>*<wide|M|~><around*|(|t|)>*<around*|(|t*I-\<Lambda\>|)>*\<mathd\>t>>|<row|<cell|>|<cell|=>|<cell|<wide|M|~><rsub|2>-<wide|M|~><rsub|1>*\<Lambda\>-\<Lambda\>*<wide|M|~><rsub|1>+\<Lambda\>*<wide|M|~><rsub|0>*\<Lambda\>.>>>>
    </eqnarray*>

    Choosing <math|\<Lambda\>=<wide|M|~><rsub|1>> and using the assumption
    <math|<wide|M|~><rsub|0>=I> we obtain <eqref|eq:lem:momenta:assume>.
  </proof>

  <\render-proof|Proof of Proposition <reference|pro:effective-q2bar>>
    Recall again definition <eqref|eq:q2bar>:

    <\equation*>
      <wide|Q|\<wide-bar\>><rsup|\<star\>><rsub|2><around*|(|F|)>\<assign\><below|min|E\<in\>\<bbb-R\><rsup|2\<times\>2>>
      <big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>Q<rsub|2><around*|(|t,E+t*F+<wide|B|\<check\>><around*|(|t|)>|)>*\<mathd\>t,<text|
      for >F\<in\>\<bbb-R\><rsup|2\<times\>2>.
    </equation*>

    Because, by Lemma <reference|lem:Q3-Q2-psd-conv-anti>,
    <math|Q<rsub|2><around*|(|t,F|)>=Q<rsub|2><around*|(|t,F<rsub|s>|)>> we
    may restrict our attention to <math|F\<in\>\<bbb-R\><rsup|2\<times\>2><rsub|sym>>.
    From now on, we identify matrices <math|E=<around*|(|E<rsub|i\<nocomma\>j>|)><rsub|i,j=1><rsup|2>\<in\>\<bbb-R\><rsup|2\<times\>2><rsub|sym>>
    with vectors in <math|\<bbb-R\><rsup|3>> via

    <\equation>
      <label|eq:identification-matrix-vector>E\<mapsto\>e\<assign\><around*|(|E<rsub|11>,E<rsub|22>,E<rsub|12>|)>,
    </equation>

    and analogously <math|F\<mapsto\>f>, <math|<wide|B|\<check\>>\<mapsto\>b>,
    <math|A\<mapsto\>a>. Then, for each <math|t\<in\><around*|(|<frac*|-1|2>,<frac*|1|2>|)>>
    there exists some symmetric, positive definite matrix
    <math|M<around*|(|t|)>> such that for all
    <math|A\<in\>\<bbb-R\><rsup|2\<times\>2><rsub|sym>>:

    <\equation*>
      Q<rsub|2><around*|(|t,A|)>=a<rsup|\<top\>>*M<around*|(|t|)>*a.
    </equation*>

    Define the moments of <math|M> as in Lemma <reference|lem:momenta-of-M>,
    as well as the vectors

    <\equation*>
      b<rsub|1>\<assign\><big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>M<around*|(|t|)>*b<around*|(|t|)>*\<mathd\>t,<application-space|1em>b<rsub|2>\<assign\><big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>t*M<around*|(|t|)>*b<around*|(|t|)>*\<mathd\>t
    </equation*>

    and the scalar

    <\equation*>
      \<beta\><rsub|0>\<assign\><big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>b<around*|(|t|)><rsup|\<top\>>*M<around*|(|t|)>*b<around*|(|t|)>*\<mathd\>t.
    </equation*>

    By Lemma <reference|lem:momenta-of-M>, <math|M<rsub|0>> and
    <math|M<rsub|2>> are positive definite. Now, because <math|E,F> are
    independent of <math|t>:

    <\eqnarray*>
      <tformat|<table|<row|<cell|<big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>Q<rsub|2><around*|(|t,E+t*F+<wide|B|\<check\>><around*|(|t|)>|)>>|<cell|=>|<cell|
      <big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>><around*|{|Q<rsub|2><around*|(|t,E|)>+t<rsup|2>*Q<rsub|2><around*|(|t,F|)>+Q<rsub|2><around*|(|t,<wide|B|\<check\>><around*|(|t|)>|)>|\<nobracket\>>>>|<row|<cell|>|<cell|>|<cell|<application-space|1em>+2*t*Q<rsub|2><around*|[|t,E,F|]>+2*Q<rsub|2><around*|[|t,E,<wide|B|\<check\>><around*|(|t|)>|]>>>|<row|<cell|>|<cell|>|<cell|<around*|\<nobracket\>|<application-space|1em>+2*t*Q<rsub|2><around*|[|t,F,<wide|B|\<check\>><around*|(|t|)>|]>|}>*\<mathd\>t>>|<row|<cell|>|<cell|=>|<cell|e<rsup|\<top\>>*M<rsub|0>*e+f<rsup|\<top\>>*M<rsub|2>*f+\<beta\><rsub|0>>>|<row|<cell|>|<cell|>|<cell|<application-space|1em>+2*e<rsup|\<top\>>*M<rsub|1>*f+2*e\<cdot\>b<rsub|1>+2*f\<cdot\>b<rsub|2>>>|<row|<cell|>|<cell|=:>|<cell|q<rsub|2><around*|(|e,f,b|)>.>>>>
    </eqnarray*>

    We can then write

    <\equation*>
      <wide|Q|\<wide-bar\>><rsup|\<star\>><rsub|2><around*|(|F|)>=<below|min|e\<in\>\<bbb-R\><rsup|3>>
      q<rsub|2><around*|(|e,f,b|)>.
    </equation*>

    Setting the derivative <math|\<partial\><rsub|e>
    q<rsub|2><around*|(|e,f,b|)>=2*M<rsub|0>*e+2*M<rsub|1>*f+2*b<rsub|1>>
    equal to zero we obtain the minimiser
    <math|e<rsub|m>=-M<rsub|0><rsup|-1>*<around*|(|M<rsub|1>*f+b<rsub|1>|)>>
    and the expression

    <\equation*>
      <wide|Q|\<wide-bar\>><rsup|\<star\>><rsub|2><around*|(|F|)>=e<rsub|m><rsup|\<top\>>*M<rsub|0>*e<rsub|m>+f<rsup|\<top\>>*M<rsub|2>*f+2*e<rsub|m><rsup|\<top\>>*M<rsub|1>*f+2*e<rsub|m>\<cdot\>b<rsub|1>+2*f\<cdot\>b<rsub|2>+\<beta\><rsub|0>.
    </equation*>

    Substituting the value of <math|e<rsub|m>> into this expression we can
    complete the square: for some vector <math|f<rsub|0>\<in\>\<bbb-R\><rsup|3>>
    we have

    <\eqnarray*>
      <tformat|<table|<row|<cell|<wide|Q|\<wide-bar\>><rsup|\<star\>><rsub|2><around*|(|F|)>>|<cell|=>|<cell|f<rsup|\<top\>>*<wide*|<around*|(|M<rsub|2>-M<rsub|1>*M<rsub|0><rsup|-1>*M<rsub|1>|)>|\<wide-squnderbrace\>><rsub|=:M<rsup|\<ast\>>>*f-2*b<rsub|1><rsup|\<top\>>*M<rsub|0><rsup|-1>*M<rsub|1>*f+2*f\<cdot\>b<rsub|2>>>|<row|<cell|>|<cell|>|<cell|<application-space|1em>-b<rsub|1><rsup|\<top\>>*M<rsub|0><rsup|-1>*b<rsub|1>+\<beta\><rsub|0>>>|<row|<cell|>|<cell|=>|<cell|<around*|(|f-f<rsub|0>|)><rsup|\<top\>>*M<rsup|\<ast\>>*<around*|(|f-f<rsub|0>|)>-f<rsub|0><rsup|\<top\>>*M<rsup|\<ast\>>*f<rsub|0>+2*f<rsup|\<top\>>*M<rsup|\<ast\>>*f<rsub|0>>>|<row|<cell|>|<cell|>|<cell|<application-space|1em>-2*b<rsub|1><rsup|\<top\>>*M<rsub|0><rsup|-1>*M<rsub|1>*f+2*f\<cdot\>b<rsub|2>-b<rsub|1><rsup|\<top\>>*M<rsub|0><rsup|-1>*b<rsub|1>+\<beta\><rsub|0>.>>>>
    </eqnarray*>

    The matrix <math|M<rsup|\<ast\>>> is positive definite by Lemma
    <reference|lem:momenta-of-M>, hence invertible so we can choose

    <\equation*>
      f<rsub|0>\<assign\><around*|(|M<rsup|\<ast\>>|)><rsup|-1>*<around*|(|M<rsub|1>*M<rsub|0><rsup|-1>*b<rsub|1>-b<rsub|2>|)>,
    </equation*>

    so that <math|2*f<rsup|\<top\>>*M<rsup|\<ast\>>*f<rsub|0>-2*b<rsub|1><rsup|\<top\>>*M<rsub|0><rsup|-1>*M<rsub|1>*f+2*f\<cdot\>b<rsub|2>=0>.
    Then, grouping all constants together into

    <\equation*>
      a<rsub|0>\<assign\>-f<rsub|0><rsup|\<top\>>*M<rsup|\<ast\>>*f<rsub|0>-b<rsub|1><rsup|\<top\>>*M<rsub|0><rsup|-1>*b<rsub|1>+\<beta\><rsub|0>
    </equation*>

    we obtain:

    <\equation>
      <label|eq:q2-star-bar><wide|Q|\<wide-bar\>><rsup|\<star\>><rsub|2><around*|(|F|)>=<around*|(|f-f<rsub|0>|)><rsup|\<top\>>*M<rsup|\<ast\>>*<around*|(|f-f<rsub|0>|)>+a<rsub|0>.
    </equation>

    The result now follows if we let <math|Q<rsub|2><rsup|\<ast\>>> stand for
    the quadratic form with associated matrix <math|M<rsup|\<ast\>>>:

    <\equation*>
      Q<rsub|2><rsup|\<ast\>><around*|(|F|)>\<assign\>f<rsup|\<top\>>*M<rsup|\<ast\>>*f<text|
      for all >F\<in\>\<bbb-R\><rsup|2\<times\>2><rsub|sym>.
    </equation*>
  </render-proof>

  <\proof-of>
    Corollary <reference|cor:lki-homogeneous>
  </proof-of|With the notation of the proof of Proposition
  <reference|pro:effective-q2bar>, we have
  <math|M<rsub|0>=M,M<rsub|1>=M*<big|int>t=0> and
  <math|M<rsub|2>=M*<big|int>t<rsup|2>=<frac|1|12>*M>, so
  <math|M<rsup|\<ast\>>=<frac|1|12>*M>. Furthermore, letting
  <math|i=<matrix|<tformat|<table|<row|<cell|1>|<cell|1>|<cell|0>>>>><rsup|\<top\>>>,
  we obtain <math|b<rsub|1>=0>, <math|b<rsub|2>=<frac|1|12>*M*i> and
  <math|\<beta\><rsub|0>=<frac|1|12>*i<rsup|\<top\>>*M*i>, so
  <math|f<rsub|0>=12*M<rsup|-1>*b<rsub|2>=i> and
  <math|a<rsub|0>=-f<rsub|0><rsup|\<top\>>*M<rsup|\<ast\>>*f<rsub|0>+\<beta\><rsub|0>=0>.
  Substituting into <eqref|eq:q2-star-bar>, and because <math|F<rsub|0>=I>,
  the statement follows.>

  To recapitulate, according to Theorem <reference|thm:gamma-hierarchy> and
  Proposition <reference|pro:effective-q2bar> the limit functional for
  <math|\<alpha\>\<in\><around*|(|2,3|)>> is

  <\equation>
    <label|eq:lki-effective-functional>\<cal-I\><rsub|l\<nospace\>K\<nospace\>i><around*|(|v|)>=<choice|<tformat|<cwith|1|-1|1|1|cell-halign|r>|<table|<row|<cell|<frac|1|2>*<big|int><rsub|\<omega\>>Q<rsub|2><rsup|\<ast\>><around*|(|\<nabla\><rsup|2>v<around*|(|x<rprime|'>|)>-F<rsub|0>|)>*\<mathd\>x<rprime|'>+<frac|a<rsub|0>|2>*<around*|\||\<omega\>|\|>>|<cell|<text|
    if >v\<in\>W<rsup|2,2><rsub|s\<space\>h>,>>|<row|<cell|\<infty\>>|<cell|<text|
    otherwise>,>>>>>
  </equation>

  where <math|Q<rsub|2><rsup|\<ast\>>> is a strictly convex quadratic form
  and <math|F<rsub|0>,a<rsub|0>> are constant functions of the moments of
  <math|Q<rsub|2>> and <math|B>.

  The next difficulty for the proof of the first main result, Theorem
  <reference|thm:lki-minimizers>, lies in excluding the possibility of
  constructing a minimiser by piecing together functions whose Hessian
  belongs to the set <math|\<cal-N\>>, all with minimal energy but lacking a
  nice global structure. A careful analysis of the proof of
  <cite-detail|schmidt_plate_2007|Lemma 3.3> shows that it is possible to
  obtain a global representation of the Hessian which shows that it must be
  constant over <math|\<omega\>> so that minimisers are (up to an affine
  transformation) indeed cylindrical. In order to do this we require:

  <\definition>
    <label|def:bodies-arms>A connected maximal subdomain of <math|\<omega\>>
    where <math|\<nabla\>v> is constant and <math|v> is affine whose boundary
    contains more than two segments inside <math|\<omega\>> is called a
    <dfn|body>. A <dfn|leading curve> is a curve orthogonal to the preimages
    of <math|\<nabla\>v> on the open regions where <math|\<nabla\>v> is not
    constant, parametrised by arc-length. We define an <dfn|arm> to be a
    maximal subdomain <math|\<omega\><around*|(|\<gamma\>|)>> which is
    <dfn|covered> (parametrised) by some leading curve <math|\<gamma\>> as
    follows:

    <\equation*>
      \<omega\><around*|(|\<gamma\>|)>\<subset\><around*|{|\<phi\><rsub|\<gamma\>><around*|(|t,s|)>\<assign\>\<gamma\><around*|(|t|)>+s*n<around*|(|t|)>:s\<in\>\<bbb-R\>,t\<in\><around*|[|0,l|]>|}>,
    </equation*>

    where <math|n<around*|(|t|)>=\<gamma\><rprime|'><around*|(|t|)><rsup|\<perp\>>>.
  </definition>

  <\theorem>
    <label|thm:repr-hessian>Let <math|v\<in\>W<rsup|2,2><rsub|s\<nospace\>h><around*|(|\<omega\>|)>>.
    Over covered domains <math|\<omega\><around*|(|\<gamma\>|)>>, there exist
    functions <math|<wide|\<lambda\>|~>,\<kappa\>:\<bbb-R\>\<rightarrow\>\<bbb-R\>>
    such that:

    <\equation>
      <label|eq:thm:repr-matrix:hessian>\<nabla\><rsup|2>v<around*|(|t,s|)>=<frac|<wide|\<lambda\>|~><around*|(|t|)>|1-s*\<kappa\><around*|(|t|)>>*\<gamma\><rprime|'><around*|(|t|)>\<otimes\>\<gamma\><rprime|'><around*|(|t|)>.
    </equation>

    <todo|domain, regularity, etc.>.
  </theorem>

  <\proof>
    We adapt the necessary steps of <cite-detail|schmidt_plate_2007|Lemma
    3.3> to our setting. <todo|check that what I've done substituting
    <math|v> for <math|y> does work!>. Notice that
    <math|\<omega\><around*|(|\<gamma\>|)>> consists of segments along which
    <math|\<nabla\>v> is constant. We let <math|\<kappa\><around*|(|t|)>> be
    the curvature of <math|\<gamma\><around*|(|t|)>>, i.e.<\footnote>
      Because <math|\<gamma\>> is parametrised by arc-length, we have
      <math|0=<frac|\<mathd\>|\<mathd\>t>
      <frac|1|2>*<around*|\||\<gamma\><rprime|'>|\|><rsup|2>=<frac|\<mathd\>|\<mathd\>t>
      <frac|1|2>*<around*|\<langle\>|\<gamma\><rprime|'>,\<gamma\><rprime|'>|\<rangle\>>=<around*|\<langle\>|\<gamma\><rprime|''>,\<gamma\><rprime|'>|\<rangle\>>\<Rightarrow\>\<gamma\><rprime|''>\<perp\>\<gamma\><rprime|'>\<Rightarrow\>\<gamma\><rprime|''>\<parallel\>n>.
      For the second equality note that <math|n<rprime|'>=<around*|(|\<gamma\><rprime|''>|)><rsup|\<perp\>>=\<kappa\>*n<rsup|\<perp\>>=-\<kappa\>*\<gamma\><rprime|'>>.
    </footnote>

    <\equation*>
      \<gamma\><rprime|''><around*|(|t|)>=\<kappa\><around*|(|t|)>*n<around*|(|t|)><text|<space|1em>and<space|1em>>n<rprime|'><around*|(|t|)>=-\<kappa\><around*|(|t|)>*\<gamma\><rprime|'><around*|(|t|)>.
    </equation*>

    <cite-detail|pakzad_sobolev_2004|Proposition 1.1> proves that
    <math|\<nabla\>v> induces a partition of <math|\<omega\>> into bodies and
    arms and <cite-detail|pakzad_sobolev_2004|Lemmas 3.8 and 3.9> and the
    arguments leading to <cite-detail|schmidt_plate_2007|Proposition 2.3>
    show that the set of maps <math|v> inducing finite partitions is
    <math|W<rsup|2,2>>-dense in <math|W<rsup|2,2><rsub|s\<nospace\>h>>, so we
    may w.l.o.g. for the arguments below assume that we have such a map.
    Furthermore, we may assume that at any point
    <math|\<gamma\><around*|(|t|)>+s*n<around*|(|t|)>\<in\>\<omega\><around*|(|\<gamma\>|)>>
    with <math|\<nabla\><rsup|2>v\<neq\>0> we have
    <math|1-s*\<kappa\><around*|(|t|)>\<geqslant\>\<rho\>\<gtr\>0>.

    <big-figure|<with|gr-mode|<tuple|edit|line>|gr-frame|<tuple|scale|1cm|<tuple|0.676685gw|0.539995gh>>|gr-geometry|<tuple|geometry|0.633684par|0.479822par|center>|gr-line-width|0.5ln|<graphics||<with|fill-color|pastel
    yellow|<line|<point|-2.87554570710412|-2.3675089297526>|<point|0.0818162689288608|-2.75808775220069>|<point|1.92866119857123|-1.38887418970763>>>|<with|fill-color|pastel
    yellow|<line|<point|-3.96096|2.38332>|<point|-1.56111057927499|1.62252751501752>|<point|1.92866119857123|-1.38887418970763>>>|<with|fill-color|pastel
    yellow|<line|<point|-2.87555|-2.36751>|<point|-4.48440252992604|0.273170771853557>|<point|-3.96096|2.38332>>>|<cspline|<point|-3.96096|2.38332>|<point|-2.87554570710411|-2.36750892975261>|<point|1.92866119857124|-1.38887418970763>>|<line|<point|-3.96096|2.38332>|<point|-2.87554570710411|-2.3675089297526>|<point|1.92866119857123|-1.38887418970763>|<point|-3.96095999999999|2.38331999999998>>|<line|<point|-3.96096|2.38332>|<point|-3.96096|2.38332>>|<with|line-width|0.5ln|<line|<point|-3.96096|2.38332>|<point|-2.00755642008201|-2.19069629721106>>>|<with|line-width|0.5ln|<line|<point|-3.96096|2.38332>|<point|-0.931690932057569|-1.97153851261349>>>|<with|line-width|0.5ln|<line|<point|-3.96096|2.38332>|<point|0.338862919826128|-1.71272198722978>>>|<spline|<point|-3.35043|-0.288941>|<point|-2.86477095506998|-0.183475007381245>|<point|-2.30311928160406|1.84169657710838e-5>|<point|-1.46704259822728|0.417432861489615>|<point|-1.25167986304288|0.648075839747512>>|<math-at|\<omega\>|<point|1.35631801957931|-0.158817691228999>>|<math-at|\<gamma\>|<point|-1.32393753406535|0.191246002357455>>|<with|line-width|0.5ln|<line|<point|-3.96096|2.38332>|<point|-4.58631203956776|0.817651046906349>>>|<with|line-width|0.5ln|<line|<point|-3.96096|2.38332>|<point|-4.62167627204581|1.22732656619469>>>|<with|line-width|0.5ln|<line|<point|-3.96096|2.38332>|<point|-4.57261894057068|1.76315102513801>>>|<with|line-width|0.5ln|<line|<point|-4.4844|0.273171>|<point|-3.31796226841668|-2.0189441831435>>>|<with|line-width|0.5ln|<line|<point|-4.48439|0.273144>|<point|-3.63827185718657|-1.66160946564763>>>|<with|line-width|0.5ln|<line|<point|-2.87555|-2.36751>|<point|-0.771140742486181|-2.85888908760793>>>|<with|line-width|0.5ln|<line|<point|0.0818163|-2.75809>|<point|1.94870290187194|-1.63001411004591>>>|<with|line-width|0.5ln|<line|<point|0.0818163|-2.75809>|<point|1.84445552415042|-1.94650560388707>>>|<with|line-width|0.5ln|<line|<point|1.92866|-1.38887>|<point|-0.34036372497431|0.871934889604248>>>|<with|line-width|0.5ln|<line|<point|1.92866|-1.38887>|<point|0.823220277766581|0.0159356811722091>>>|<with|line-width|0.5ln|<line|<point|-3.96096|2.38332>|<point|-2.17063728635081|1.94092333516273>>>|<with|line-width|0.5ln|<line|<point|-3.96096|2.38332>|<point|-2.74303818738241|2.18828914142888>>>>>|The
    partition of <math|\<omega\>> into bodies and arms. <math|\<nabla\>v> is
    constant in the bodies (colored) and along each of the straight lines
    making up the arms (white).>

    Because <math|\<nabla\>v> is constant on the <strong|front lines>
    <math|F<around*|(|t|)>=<around*|{|\<gamma\><around*|(|t|)>+s*n<around*|(|t|)>:s\<in\>\<bbb-R\>|}>\<cap\>\<omega\>>
    we have that

    <\equation*>
      \<Gamma\><around*|(|t|)>\<assign\>\<nabla\>v<around*|(|t,s|)>=\<nabla\>v<around*|(|\<gamma\><around*|(|t|)>+s*n<around*|(|t|)>|)>
    </equation*>

    is independent of <math|s> and consequently

    <\equation*>
      <wide|0|\<vect\>>=<frac|\<mathd\>|\<mathd\>s>
      \<Gamma\><around*|(|t|)>=\<nabla\><rsup|2>v<around*|(|\<gamma\><around*|(|t|)>+s*n<around*|(|t|)>|)>*n<around*|(|t|)>=:H<around*|(|t,s|)>*n<around*|(|t|)>,
    </equation*>

    which means that the rows of <math|H> are orthogonal to <math|n> or

    <\equation*>
      H<rsub|i:><around*|(|t,s|)>\<parallel\>\<gamma\><rprime|'><around*|(|t|)><text|
      for all >s<space|1em>\<Rightarrow\><space|1em>\<exists\>\<alpha\><rsub|i><around*|(|t|)>\<in\>\<bbb-R\>:H<rsub|i:><around*|(|t,s|)>=\<alpha\><rsub|i><around*|(|t|)>*\<gamma\><rprime|'><around*|(|t|)>.
    </equation*>

    On the one hand, because <math|H\<in\>\<bbb-R\><rsup|2\<times\>2><rsub|sym>>
    we must have <math|H<rsub|1\<nocomma\>2>=\<alpha\><rsub|1>*\<gamma\><rprime|'><rsub|2>=H<rsub|2\<nocomma\>1>=\<alpha\><rsub|2>*\<gamma\><rsub|1><rprime|'>>,
    hence <math|\<alpha\><rsub|i>=\<gamma\><rprime|'><rsub|i>>, i.e.

    <\equation*>
      H<around*|(|t,s|)>=\<lambda\><around*|(|t,s|)>*<matrix|<tformat|<table|<row|<cell|\<gamma\><rsub|1><rprime|'>*\<gamma\><rsub|1><rprime|'>>|<cell|\<gamma\><rsub|1><rprime|'>*\<gamma\><rsub|2><rprime|'>>>|<row|<cell|\<gamma\><rsub|1><rprime|'>*\<gamma\><rsub|2><rprime|'>>|<cell|\<gamma\><rsub|2><rprime|'>*\<gamma\><rsub|2><rprime|'>>>>>><rsub|\|t>=\<lambda\><around*|(|t,s|)>*\<gamma\><rprime|'><around*|(|t|)>\<otimes\>\<gamma\><rprime|'><around*|(|t|)>,
    </equation*>

    for some function <math|\<lambda\><around*|(|t,s|)>>, which is continuous
    because <math|v\<in\>C<rsup|2>>. On the other hand, the derivative

    <\eqnarray*>
      <tformat|<table|<row|<cell|\<Gamma\><rprime|'><around*|(|t|)>>|<cell|=>|<cell|\<nabla\><rsup|2>v<around*|(|\<gamma\><around*|(|t|)>+s*n<around*|(|t|)>|)>*<around*|(|\<gamma\><rprime|'><around*|(|t|)>+s*n<rprime|'><around*|(|t|)>|)>>>|<row|<cell|>|<cell|=>|<cell|H<around*|(|t,s|)>*<around*|(|1-s*\<kappa\><around*|(|t|)>|)>*\<gamma\><rprime|'><around*|(|t|)>>>|<row|<cell|>|<cell|=>|<cell|\<lambda\><around*|(|t,s|)>*\<gamma\><rprime|'><around*|(|t|)>\<otimes\>\<gamma\><rprime|'><around*|(|t|)>*<around*|(|1-s*\<kappa\><around*|(|t|)>|)>*\<gamma\><rprime|'><around*|(|t|)>>>>>
    </eqnarray*>

    is also independent of <math|s>, which implies
    <math|\<lambda\><around*|(|t,s|)>=<frac|<wide|\<lambda\>|~><around*|(|t|)>|1-s*\<kappa\><around*|(|t|)>>>
    for some function <math|<wide|\<lambda\>|~><around*|(|t|)>>. This leads
    to the representation <eqref|eq:thm:repr-matrix:hessian>.
  </proof>

  \;

  Finally, we come to the proof of Theorem <reference|thm:lki-minimizers>,
  which follows closely that of <cite-detail|schmidt_plate_2007|Proposition
  4.2>:

  <\render-proof|Proof of Theorem <reference|thm:lki-minimizers>>
    We observe first that the set <math|\<cal-N\>=argmin
    <around*|{|Q<rsub|2><rsup|\<ast\>><around*|(|F-F<rsub|0>|)>:F\<in\>\<bbb-R\><rsup|2\<times\>2><rsub|sym>,det
    F=0|}>> is not empty because <math|F\<mapsto\>Q<rsub|2><rsup|\<ast\>><around*|(|F-F<rsub|0>|)>>
    is non-negative and strictly convex, but it also need not consist of just
    one point because of the constraint. Note next that <math|v> is a
    minimiser of <eqref|eq:lki-effective-functional> iff
    <math|\<nabla\><rsup|2>v<around*|(|x<rprime|'>|)>\<in\>\<cal-N\>> for
    almost every <math|x<rprime|'>\<in\>\<omega\>>: On the one hand, every
    minimiser has finite energy and thus <math|\<nabla\><rsup|2>v> must be
    pointwise a.e. in the set <math|<around*|{|F\<in\>\<bbb-R\><rsup|2\<times\>2><rsub|sym>:det
    F=0|}>>. On the other, any function <math|F:\<omega\>\<rightarrow\>\<bbb-R\><rsup|2\<times\>2><rsub|sym>>
    with <math|F<around*|(|x<rprime|'>|)>\<in\>\<cal-N\>> a.e. minimises the
    integrand in <eqref|eq:lki-effective-functional> pointwise and thus the
    energy.

    Next we show that any two elements <math|F,G> of <math|\<cal-N\>> are
    linearly independent. Indeed, by strict convexity we have for all
    <math|\<lambda\>\<in\><around*|(|0,1|)>>:

    <\equation*>
      Q<rsub|2><rsup|\<ast\>><around*|(|\<lambda\>*F+<around*|(|1-\<lambda\>|)>*G|)>\<less\>\<lambda\>*Q<rsub|2><rsup|\<ast\>><around*|(|F|)>+<around*|(|1-\<lambda\>|)>*Q<rsub|2><rsup|\<ast\>><around*|(|G|)>.
    </equation*>

    Hence <math|\<lambda\>*F+<around*|(|1-\<lambda\>|)>*G\<nin\>\<cal-N\>> or
    else <math|F,G> would not be minimisers. Because
    <math|Q<rsub|2><rsup|\<ast\>>> attains a lower value here we must have
    <math|det<around*|(|\<lambda\>*F+<around*|(|1-\<lambda\>|)>*G|)>\<neq\>0>.
    But then it cannot be that <math|G=\<rho\>*F> for any scalar
    <math|\<rho\>\<in\>\<bbb-R\>> or else it would hold that
    <math|det<around*|(|\<lambda\>*F+<around*|(|1-\<lambda\>|)>*G|)>=det<around*|(|\<lambda\>*F+<around*|(|1-\<lambda\>|)>*\<rho\>*F|)>=C*det
    F=0>, a contradiction. Consequently, we have in particular
    <math|0\<nin\>\<cal-N\>> unless <math|\<cal-N\>=<around*|{|0|}>>. But in
    that case <math|\<nabla\><rsup|2>v\<equiv\>0> and there is nothing to do.

    Let now <math|v\<in\>W<rsup|2,2><rsub|s h>> be a minimiser for
    <math|\<cal-I\><rsub|l\<nospace\>K\<nospace\>i>>. We claim that there
    cannot be any bodies in the partition of <math|\<omega\>>, because in
    these, <math|\<nabla\>v> is constant and for a minimiser the condition
    <math|\<nabla\><rsup|2>v=0> is excluded as we just saw that w.l.o.g.
    <math|0\<nin\>\<cal-N\>>. Consider next a covered domain
    <math|\<omega\><around*|(|\<gamma\>|)>> and use the representation
    <eqref|eq:thm:repr-matrix:hessian>. We have seen that, pointwise:

    <\equation*>
      0\<neq\>\<nabla\><rsup|2>v<around*|(|t,s|)>=<frac|<wide|\<lambda\>|~><around*|(|t|)>|1-s*\<kappa\><around*|(|t|)>>*\<gamma\><rprime|'><around*|(|t|)>\<otimes\>\<gamma\><rprime|'><around*|(|t|)>.
    </equation*>

    Assume now <math|\<kappa\><around*|(|t<rsub|0>|)>\<neq\>0> for some
    <math|t<rsub|0>>. By varying <math|s> we obtain distinct, linearly
    dependent matrices <math|\<nabla\><rsup|2>v<around*|(|t<rsub|0>,s<rsub|1>|)>>
    and <math|\<nabla\><rsup|2>v<around*|(|t<rsub|0>,s<rsub|2>|)>>. Because
    <math|\<nabla\><rsup|2>v\<in\>\<cal-N\>> pointwise, this cannot be, so
    that such a <math|t<rsub|0>> does not exist: the curvature
    <math|\<kappa\>> vanishes everywhere and consequently
    <math|\<gamma\><rprime|'>> must be constant. Analogously,
    <math|<wide|\<lambda\>|~>> is also constant or again we would have points
    at which <math|\<nabla\><rsup|2>v> is linearly dependent. Since this
    holds locally around every <math|x<rprime|'>=\<gamma\><around*|(|t|)>+s*n<around*|(|t|)>>,
    we obtain <math|\<nabla\><rsup|2>v<around*|(|t,s|)>\<equiv\>F<rsub|\<gamma\>>>
    on <math|\<omega\><around*|(|\<gamma\>|)>>. Now, since there are no
    bodies, the arms in <math|\<omega\>> share common sides, so that
    <math|\<nabla\><rsup|2>v\<equiv\>F\<in\>\<cal-N\>> over all of
    <math|\<omega\>>.
  </render-proof>

  Jumping now to the regime <math|\<alpha\>\<gtr\>3>, we proceed first to
  compute a simpler representation of the effective quadratic form where the
  misfit is absorbed into a constant.

  <\proposition>
    <label|pro:representation-q2bar>Let <math|\<alpha\>\<gtr\>3> and
    <math|<wide|Q|\<wide-bar\>><rsub|2>> be given as in <eqref|def:Q-bar>:

    <\equation*>
      <wide|Q|\<wide-bar\>><rsub|2><around*|(|E,F|)>\<assign\><big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>Q<rsub|2><around*|(|t,E+t*F+<wide|B|\<check\>><around*|(|t|)>|)>*\<mathd\>t.
    </equation*>

    There are explicitly computable constants
    <math|E<rsub|0>,F<rsub|0>\<in\>\<bbb-R\><rsup|2\<times\>2><rsub|sym>> and
    <math|c<rsub|0>\<in\>\<bbb-R\>> depending on <math|B> and
    <math|Q<rsub|2>>, such that

    <\equation*>
      <wide|Q|\<wide-bar\>><rsub|2><around*|(|E-E<rsub|0>,F-F<rsub|0>|)>=<big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>Q<rsub|2><around*|(|t,E+t*F|)>+c<rsub|0>.
    </equation*>
  </proposition>

  <\proof>
    Suppose first that one can compute <math|E<rsub|0>,F<rsub|0>\<in\>\<bbb-R\><rsup|2,2><rsub|sym>>
    such that the following orthogonality conditions hold

    <\equation>
      <label|eq:orth-qbar2-x><choice|<tformat|<table|<row|<cell|<big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>Q<rsub|2><around*|[|t;<wide|B|\<check\>><around*|(|t|)>-E<rsub|0>-t*F<rsub|0>,X|]>*\<mathd\>t=0,>>|<row|<cell|<big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>Q<rsub|2><around*|[|t;<wide|B|\<check\>><around*|(|t|)>-E<rsub|0>-t*F<rsub|0>,t*X|]>*\<mathd\>t=0,>>>>><text|for
      all >X\<in\>\<bbb-R\><rsup|2\<times\>2><rsub|sym>.
    </equation>

    If this is the case, then we can expand the products and after some
    computations arrive at the conclusion:

    <\eqnarray*>
      <tformat|<table|<row|<cell|<wide|Q|\<wide-bar\>><rsub|2><around*|(|E-E<rsub|0>,F-F<rsub|0>|)>>|<cell|=>|<cell|<big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>Q<rsub|2><around*|(|t,E-E<rsub|0>+t*<around*|(|F-F<rsub|0>|)>|)>*\<mathd\>t>>|<row|<cell|>|<cell|<above|=|<eqref|eq:orth-qbar2-x>>>|<cell|<big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>Q<rsub|2><around*|(|t,E+t*F|)>*\<mathd\>t+c<rsub|0>,>>>>
    </eqnarray*>

    with <math|c<rsub|0>=><math|<big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>><math|Q<rsub|2><around*|(|t,<wide|B|\<check\>><around*|(|t|)>-E<rsub|0>-t*F<rsub|0>|)>*\<mathd\>t>.

    It remains to prove the conditions <eqref|eq:orth-qbar2-x>. In order to
    do this we use the moments of <math|M> as in Lemma
    <reference|lem:momenta-of-M>, as well as the vectors
    <math|b<rsub|0>,b<rsub|1>>, the scalar <math|\<beta\>> and the
    identifications <eqref|eq:identification-matrix-vector> in the proof of
    Proposition <reference|pro:effective-q2bar>. With these we can write e.g.
    <math|Q<rsub|2><around*|[|t;X,Y|]>=x<rsup|\<top\>>*M<around*|(|t|)>*y>.
    The equations <eqref|eq:orth-qbar2-x> then read

    <\equation*>
      <choice|<tformat|<table|<row|<cell|x<rsup|\<top\>>*<big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>M<around*|(|t|)>*<around*|(|b<around*|(|t|)>-e<rsub|0>-t*f<rsub|0>|)>*\<mathd\>t=0,>>|<row|<cell|x<rsup|\<top\>>*<big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>t*M<around*|(|t|)>*<around*|(|b<around*|(|t|)>-e<rsub|0>-t*f<rsub|0>|)>*\<mathd\>t=0,>>>>><text|for
      all >x\<in\>\<bbb-R\><rsup|3>,
    </equation*>

    which is to say that the integrals themselves vanish. Distributing the
    product and rearranging, this means for the first equation

    <\eqnarray*>
      <tformat|<table|<row|<cell|0>|<cell|=>|<cell|<big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>M<around*|(|t|)>*b<around*|(|t|)>*\<mathd\>t-<big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>M<around*|(|t|)>*\<mathd\>t*e<rsub|0>-<big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>t*M<around*|(|t|)>*\<mathd\>t*f<rsub|0>>>|<row|<cell|>|<cell|=>|<cell|b<rsub|1>-M<rsub|0>*e<rsub|0>-M<rsub|1>*f<rsub|0>>>>>
    </eqnarray*>

    or (with Lemma <reference|lem:momenta-of-M>)

    <\equation*>
      e<rsub|0>=M<rsub|0><rsup|-1>*b<rsub|1>-M<rsub|0><rsup|-1>*M<rsub|1>*f<rsub|0>.
    </equation*>

    For the second equation we have

    <\equation*>
      0=b<rsub|2>-M<rsub|1>*e<rsub|0>-M<rsub|2>*f<rsub|0>
    </equation*>

    and plugging in the value of <math|e<rsub|0>> and
    <math|M<rsup|\<ast\>>=M<rsub|2>-M<rsub|1>*M<rsub|0><rsup|-1>*M<rsub|1>>:

    <\eqnarray*>
      <tformat|<table|<row|<cell|0>|<cell|=>|<cell|b<rsub|2>-M<rsub|1>*M<rsub|0><rsup|-1>*b<rsub|1>+M<rsub|1>*M<rsub|0><rsup|-1>*M<rsub|1>*f<rsub|0>-M<rsub|2>*f<rsub|0>>>|<row|<cell|>|<cell|=>|<cell|b<rsub|2>-M<rsub|1>*M<rsub|0><rsup|-1>*b<rsub|1>-M<rsup|\<ast\>>*f<rsub|0>.>>>>
    </eqnarray*>

    Again with Lemma <reference|lem:momenta-of-M> we can solve for
    <math|f<rsub|0>>:

    <\equation*>
      f<rsub|0>=<around*|(|M<rsup|\<ast\>>|)><rsup|-1>*<around*|(|b<rsub|2>-M<rsub|1>*M<rsub|0><rsup|-1>*b<rsub|1>|)>
    </equation*>

    and consequently for <math|e<rsub|0>>, concluding the proof.
  </proof>

  Theorem <reference|thm:lvk-minimisers> is now an inmediate consequence of
  the previous proposition:

  <\render-proof|Proof of Theorem <reference|thm:lvk-minimisers>>
    Let <math|u,u<rsub|0>\<in\>W<rsup|1,2><around*|(|\<omega\>;\<bbb-R\><rsup|2>|)>>
    and <math|v,v<rsub|0>\<in\>W<rsup|1,2><around*|(|\<omega\>|)>> choosing
    <math|u<rsub|0>,v<rsub|0>> such that <math|<value|grs>u<rsub|0>=-E<rsub|0>>
    and <math|\<nabla\><rsup|2>v<rsub|0>=F<rsub|0>> for the matrices
    <math|E<rsub|0>> and <math|F<rsub|0>> of Proposition
    <reference|pro:representation-q2bar>. Then

    <\eqnarray*>
      <tformat|<table|<row|<cell|\<cal-I\><rsub|l\<nospace\>v\<nospace\>K><around*|(|u+u<rsub|0>,v+v<rsub|0>|)>>|<cell|=>|<cell|<frac|1|2>*<big|int><rsub|\<omega\>><wide|Q|\<wide-bar\>><rsub|2><around*|(|<grs>
      u-E<rsub|0>,-\<nabla\><rsup|2>v-F<rsub|0>|)>*\<mathd\>x<rprime|'>>>|<row|<cell|>|<cell|=>|<cell|<frac|1|2>*<big|int><rsub|\<omega\>><wide|Q|\<wide-bar\>><rsub|2><around*|(|<grs>
      u-E<rsub|0>,-\<nabla\><rsup|2>v-F<rsub|0>|)>*\<mathd\>x<rprime|'>>>|<row|<cell|>|<cell|=>|<cell|<frac|1|2>*<big|int><rsub|\<omega\>><big|int><rsub|<frac*|-1|2>><rsup|<frac*|1|2>>Q<rsub|2><around*|(|x<rsub|3>,E+x<rsub|3>*F|)>*\<mathd\>x<rsub|3>*\<mathd\>x<rprime|'>+<wide|c|~><rsub|0>,>>|<row|<cell|>|<cell|=>|<cell|\<cal-I\><rsup|B\<equiv\>0><rsub|l\<nospace\>v\<nospace\>K><around*|(|u,v|)>+<wide|c|~><rsub|0>,>>>>
    </eqnarray*>

    where <math|\<cal-I\><rsup|B\<equiv\>0><rsub|l\<nospace\>v\<nospace\>K>>
    denotes <math|\<cal-I\><rsub|l\<nospace\>v\<nospace\>K>> with constant
    zero internal misfit <math|B\<equiv\>0>.

    We can drop the constant <math|<wide|c|~><rsub|0>> for minimisation and
    rewrite the previous computation as

    <\equation*>
      0\<leqslant\>inf \<cal-I\><rsub|l\<nospace\>v\<nospace\>K><around*|(|u,v|)>=inf
      \<cal-I\><rsup|B\<equiv\>0><rsub|l\<nospace\>v\<nospace\>K><around*|(|u-u<rsub|0>,v-v<rsub|0>|)>,
    </equation*>

    and this quantity is zero exactly when <math|<grs>u=<grs>u<rsub|0>> (i.e
    <math|u=u<rsub|0>> modulo infinitesimal rotations) and
    <math|\<nabla\><rsup|2>v=\<nabla\><rsup|2>v<rsub|0>> (i.e.
    <math|v=v<rsub|0>> modulo affine transformations).
  </render-proof>

  <section|The structure of minimisers for
  <math|\<cal-I\><rsup|\<theta\>><rsub|v\<nospace\>K>>><label|sec:structure-minimisers-interpolating>

  The second main contribution of this chapter is a first study of the
  properties of minimisers in the interpolating regime, \Pclose\Q to the
  linearised von K�rm�n model, in the <strong|homogeneous setting> with
  <math|Q<rsub|2>> independent of <math|x<rsub|3>> and linear misfit
  <math|B<around*|(|t|)>=t*I>:

  <\equation*>
    \<cal-I\><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|u,v|)>=<frac|\<theta\>|2>*<big|int><rsub|\<omega\>>Q<rsub|2><around|(|<grs>
    u+<tfrac|1|2>*\<nabla\>v\<otimes\>\<nabla\>v|)>*\<mathd\>x+<frac|1|24><big|int><rsub|\<omega\>>Q<rsub|2><around*|(|\<nabla\><rsup|2>v-I|)>*\<mathd\>x.
  </equation*>

  Natural subsequent steps along this line of work, which we do not take
  here, are to consider the regime <math|\<theta\>\<rightarrow\>\<infty\>>
  and to investigate the existence of the conjectured critical value
  <math|\<theta\><rsub|c>>, as well as to incorporate dependence on the
  out-of-plane component or a more general misfit.<\footnote>
    In Chapter <reference|chap:numerics> we conduct numerical experiments
    supporting the conjecture that this critical value exists.
  </footnote>

  The first goal is to show existence and uniqueness for
  <math|\<theta\>\<ll\>1>. Here the main difficulty lies in the fact that
  minimisers at <math|\<theta\>=0> are not unique. \ Indeed,

  <\equation>
    <label|eq:structure-minimisers:line-at-v0><around*|(|u,v<rsub|0>|)>\<in\>argmin
    \<cal-I\><rsup|0><rsub|v\<nospace\>K><text|, for >u<text| arbitrary and
    >v<rsub|0><around*|(|x|)>=<tfrac|1|2>*<around*|\||x|\|><rsup|2>+a\<cdot\>x+b,
  </equation>

  for any <math|a\<in\>\<bbb-R\><rsup|2>,b\<in\>\<bbb-R\>>, as can be readily
  checked by substituting. The second goal is proving that in fact these
  minimisers are global by an application of a Taylor expansion for a
  carefully perturbed functional.

  As before in Section <reference|sec:gamma-convergence-interpolation>, we
  must restrict the functions <math|w> to lie in the Banach space

  <\equation*>
    X\<assign\>X<rsub|u>\<times\>X<rsub|v>,
  </equation*>

  with <math|X<rsub|u>,X<rsub|v>> as in Definition
  <reference|def:xu-xv-spaces>, in order to apply Korn's and Poincar�'s
  inequalities. We give below a more natural interpretation of these
  requirements. The fact that this does not alter the properties of existence
  and uniqueness is a consequence of the arguments in Remark
  <reference|rem:xu-xv-spaces-energy-same>.

  <subsection|Existence and uniqueness for <math|\<theta\>\<ll\>1>>

  <\notation*>
    In this section, the parameter <math|\<theta\>> will be explicitly
    included in the arguments of the functional and differentiation is
    understood to be wrt. the variables <math|w=<around*|(|u,v|)>>, unless
    otherwise stated, i.e.

    <\equation*>
      D\<cal-I\><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|u,v;\<theta\>|)>=D<rsub|u,v>\<space\>\<cal-I\><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|u,v;\<theta\>|)>.
    </equation*>
  </notation*>

  We are interested in the existence and uniqueness of solutions
  <math|w=<around*|(|u,v|)>> to the equation

  <\equation*>
    D\<cal-I\><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|u,v;\<theta\>|)>=0
  </equation*>

  as a function of <math|\<theta\>\<in\><around*|[|0,\<varepsilon\>|)>> with
  <math|\<cal-I\><rsup|\<theta\>><rsub|v\<nospace\>K>> given by
  <eqref|eq:energy-btI>. We will in fact prove the existence of a point
  <math|<around*|(|u<rsub|0>,v<rsub|0>|)>\<in\>X> such that there exists a
  (locally) unique function <math|\<phi\><around*|(|\<theta\>|)>>, starting
  for <math|\<theta\>=0> at <math|<around*|(|u<rsub|0>,v<rsub|0>|)>>, such
  that every <math|\<phi\><around*|(|\<theta\>|)>\<in\>X> is a critical point
  for <math|\<cal-I\><rsup|\<theta\>><rsub|v\<nospace\>K>>. However, lack of
  uniqueness of minimisers at <math|\<theta\>=0>
  <eqref|eq:structure-minimisers:line-at-v0> will thwart what would be a
  natural application of the implicit function theorem. The problem manifests
  itself as a lack of injectivity of the first derivative at
  <math|<around*|(|u,v|)>\<in\>X> for <math|\<theta\>=0>, which from equation
  <eqref|eq:first-directional-derivative> in the appendix we know to be

  <\equation*>
    D\<cal-I\><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|u,v;0|)><around*|[|<around*|(|\<varphi\>,\<psi\>|)>|]>=<frac|-1|12>*<big|int><rsub|\<omega\>>Q<rsub|2><around*|[|\<nabla\><rsup|2>v-I,\<nabla\><rsup|2>\<psi\>|]>,
  </equation*>

  and this vanishes at every

  <\equation*>
    u\<in\>X<rsub|u>,<application-space|1em>v<rsub|0><around*|(|x|)>=<frac*|1|2>*<around*|\||x|\|><rsup|2>+a\<cdot\>x+b,
  </equation*>

  with <math|a\<in\>\<bbb-R\><rsup|2>,b\<in\>\<bbb-R\>> such that
  <math|<big|int>v<rsub|0>=0> and <math|<big|int>\<nabla\>v<rsub|0>=0>.
  Because of this the equation

  <\equation*>
    D\<cal-I\><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|u,v;\<theta\>|)>=0<text|
    in >\<cal-L\><around*|(|X,\<bbb-R\>|)>
  </equation*>

  cannot be uniquely solvable for <math|<around*|(|u,v|)>\<in\>X> as a
  function of <math|\<theta\>>, even locally. Nevertheless, after some
  computations one can see that the problem in
  <eqref|eq:first-directional-derivative> is the presence of a leading factor
  <math|\<theta\>> which we can dispense with, because we may apply the
  implicit function theorem to the set of equivalent equations

  <equation-lab|<label|eq:unique-minimisers-intro-equivalent-eqs><around*|(|<tfrac|1|\<theta\>>*\<partial\><rsub|u>|)>\<cal-I\><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|u,v;\<theta\>|)>=0,<space|1em>\<partial\><rsub|v>
  \<cal-I\><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|u,v;\<theta\>|)>=0.|\<diamond\>>

  These equations are equivalent to <math|D\<cal-I\><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|u,v;\<theta\>|)>=0>
  for any <math|\<theta\>\<gtr\>0> and by an application of the implicit
  function theorem around a specific point
  <math|<around*|(|u<rsub|0>,v<rsub|0>;0|)>> we determine the existence of a
  solution function <math|\<phi\>:\<Theta\>\<rightarrow\>U\<times\>V> with
  <math|<around*|[|0,\<varepsilon\>|)>\<subset\>\<Theta\>,\<varepsilon\>\<gtr\>0,U\<times\>V\<subset\>X>
  open, <math|\<phi\><around*|(|0|)>=<around*|(|u<rsub|0>,v<rsub|0>|)>> and
  <math|<around*|(|<tfrac|1|\<theta\>>*\<partial\><rsub|u>,\<partial\><rsub|v>|)>\<cal-I\><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|\<phi\><around*|(|\<theta\>|)>;\<theta\>|)>=0>.
  Then we have <math|D\<cal-I\><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|\<phi\><around*|(|\<theta\>|)>;\<theta\>|)>=0>
  for <math|\<theta\>\<gtr\>0> because of the equivalence mentioned and
  <math|D\<cal-I\><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|\<phi\><around*|(|0|)>;0|)>=0>
  by the choice of <math|<around*|(|u<rsub|0>,v<rsub|0>|)>>.

  We can now comment on the additional assumptions on <math|X>: without them,
  the derivatives in <eqref|eq:unique-minimisers-intro-equivalent-eqs> would
  not define an isomorphism. The fact that we need to discard constant
  displacements is clear, since otherwise the plate could shift away withouth
  incurring an energy cost. An integral condition ensures that the only
  allowed constant is <math|u\<equiv\>0>:

  <\equation*>
    <big|int><rsub|\<omega\>>u=0<text| for all >u\<in\>X<rsub|u>.
  </equation*>

  Given any displacement <math|w:\<omega\>\<rightarrow\>\<bbb-R\><rsup|2>>
  with <math|<grs> w=0>, we can shift <math|u> without changing the strain:
  <math|<grs>u=<grs><around*|(|u+w|)>>, so one must exclude (at least) this
  kind of in-plane displacements from the admissible set <math|X<rsub|u>> in
  order to even expect injectivity. Recalling that we can always decompose
  the displacement gradient in <em|strain tensor> and <em|rotation tensor>,
  <math|\<nabla\>u=<grs> u+<gra> u>, we see that we want to exclude those
  <math|u> which are either constant (above) or have a vanishing strain
  tensor and non zero rotation tensor. Such <math|u> are called
  <em|infinitesimal rigid displacements>. They would be automatically
  excluded by imposing Dirichlet boundary conditions on a subset of
  <math|\<partial\>\<omega\>> with positive measure, but imposing a pointwise
  constraint introduces serious complications for the identification of the
  minimisers, as we saw in the proof of Theorem
  <reference|thm:lki-minimizers>. Intuitively, the reason is that it means
  imposing \Pinfinitely many\Q constraints, thus making the function space
  much harder to work with. A weaker, scalar, condition is sufficient:

  <\equation*>
    <big|int><rsub|\<omega\>><gra> u=0<text| for all >u\<in\>X<rsub|u>.
  </equation*>

  Analogously, due to the bending energy term that will reappear in the
  derivative we need to exclude functions
  <math|v:\<omega\>\<rightarrow\>\<bbb-R\>> such that <math|\<nabla\><rsup|2>
  v=0>, i.e. any affine transformation <math|v<around*|(|x|)>=a*x+b>. The
  proper scalar conditions, which are those required to apply Poincar�'s
  inequality in <math|W<rsup|2,2>> are:

  <\equation*>
    <big|int><rsub|\<omega\>>v=0<text| and
    ><big|int><rsub|\<omega\>>\<nabla\>v=0<text| for all >v\<in\>X<rsub|v>.
  </equation*>

  Finally, we will work with:<no-break-here>

  <\assumptions>
    <label|assumption:domain-S>The domain <math|\<omega\>> fulfils all of
    Assumptions <reference|domain-assumptions> plus

    <\enumerate-alpha>
      <item>It is convex.

      <item>It is symmetric around the origin.

      <item>It has diameter <math|d\<assign\>diam <around*|(|\<omega\>|)>>
      fulfilling:

      <\equation>
        <label|eq:domain-condition-injectivity>d<rsup|4>\<leqslant\><frac|4|5>*<frac|m|M>,
      </equation>

      where

      <\equation>
        <label|eq:bounds-Q2>m\<assign\><below|min|F\<in\>\<bbb-R\><rsup|2\<times\>2><rsub|sym>,<around*|\||F|\|>=1>
        Q<rsub|2><around*|(|F|)><space|1em><text|and><space|1em>M\<assign\><below|max|F\<in\>\<bbb-R\><rsup|2\<times\>2><rsub|sym>,<around*|\||F|\|>=1>
        Q<rsub|2><around*|(|F|)>.
      </equation>
    </enumerate-alpha>
  </assumptions>

  Convexity is inessential in the current context but it will provide the
  optimal Poincar� constant for the domain
  <cite-detail|payne_optimal_1960|eq. (1.9)>:

  <\equation>
    <label|eq:Poincar�-convex><around*|\<\|\|\>|u|\<\|\|\>><rsub|0,2>\<leqslant\><frac|d|\<mathpi\>>*<around*|\<\|\|\>|\<nabla\>u|\<\|\|\>><rsub|0,2><text|
    for >all u\<in\>W<rsup|1,2><around*|(|\<omega\>|)><text| such that
    ><with|math-display|false|<big|int><rsub|\<omega\>>> u=0.
  </equation>

  This helps in obtaining more precise estimates and in particular the
  concrete value in <eqref|eq:domain-condition-injectivity>, but it should be
  straightforward to dispense with it for the results of this section.

  The symmetry condition provides two things that we will be using below:
  first, the estimate <math|<big|int><rsub|\<omega\>><around*|\||x|\|><rsup|2>\<leqslant\>d<rsup|2>*<around*|\||\<omega\>|\|>>
  and second, it implies that <math|<big|int><rsub|\<omega\>>x=0>, hence the
  displacement

  <\equation*>
    v<rsub|0><around*|(|x<rprime|'>|)>\<assign\><tfrac|1|2>*<around*|\||x<rprime|'>|\|><rsup|2>-c<rsub|0>,
  </equation*>

  with <math|c<rsub|0>\<assign\><frac|1|2>*<around*|(|<around*|\||x|\|><rsup|2>|)><rsub|\<omega\>>>
  is in <math|X<rsub|v>> and is the only minimiser of the bending energy
  <math|<frac|1|24><big|int><rsub|\<omega\>>Q<rsub|2><around*|(|\<nabla\><rsup|2>v-I|)>*\<mathd\>x.>

  Finally, condition <eqref|eq:domain-condition-injectivity> as it stands
  will only be used later as for the next theorem the precise factor is
  irrelevant. Nevertheless, it encodes the requirement that stresses do not
  vary greatly per unit area and it is likely that it is necessary in some
  form or another.

  \;

  <\theorem>
    <label|th:implicit-function>Assume the domain <math|\<omega\>> fulfills
    Assumptions <reference|assumption:domain-S>. There exists a uniquely
    determined map <math|\<phi\>:\<Theta\>\<rightarrow\>U\<times\>V> with
    <math|<around*|[|0,\<varepsilon\>|)>\<subset\>\<Theta\>\<subset\>\<bbb-R\>>,
    \ <math|\<varepsilon\>\<gtr\>0>, open sets
    <math|U\<times\>V\<subset\>X<rsub|u>\<times\>X<rsub|v>> and
    <math|\<phi\><around*|(|0|)>=<around*|(|u<rsub|0>,v<rsub|0>|)>> such that

    <\equation*>
      D\<cal-I\><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|\<phi\><around*|(|\<theta\>|)>;\<theta\>|)>=0<text|
      for every >\<theta\>\<in\><around*|[|0,\<varepsilon\>|)>
    </equation*>

    and <todo|<math|\<phi\>\<in\>C<rsup|\<ldots\>><around*|(|U\<times\>V\<times\>\<Theta\>|)>>>.
    Reciprocally, if <math|D\<cal-I\><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|u,v;\<theta\>|)>=0<text|
    for every ><around*|(|u,v,\<theta\>|)>\<in\>U\<times\>V\<times\><around*|[|0,\<varepsilon\>|)>>,
    then <math|<around*|(|u,v|)>=\<phi\><around*|(|\<theta\>|)>> in this set.
  </theorem>

  <\proof>
    We first define a new set of equations to solve, then show that the
    second derivative of <math|\<cal-I\><rsup|\<theta\>><rsub|v\<nospace\>K>>
    is one to one and then the conclusion is exactly that of the implicit
    function theorem, <todo|Theorem <inactive|<reference|>>>. For brevity we
    write

    <\equation*>
      <around*|\<langle\>|F,G|\<rangle\>>\<assign\><big|int><rsub|\<omega\>>Q<rsub|2><around*|[|F,G|]><text|
      and ><around*|\<langle\>|F|\<rangle\>>\<assign\><around*|\<langle\>|F,F|\<rangle\>>=<big|int><rsub|\<omega\>>Q<rsub|2><around*|(|F|)>.
    </equation*>

    These define a scalar product and a norm in
    <math|L<rsup|2><around*|(|\<omega\>;\<bbb-R\><rsup|2\<times\>2><rsub|sym>|)>>
    by Lemma <reference|lem:q2-scalar-product>. Even though <math|Q<rsub|2>>
    vanishes on antisymmetric matrices, during the proof we keep track of
    symmetrised arguments to these functions for the sake of clarity.

    <\step|Equivalent equations>
      From the computations leading to <eqref|eq:first-directional-derivative>
      we have:

      <\equation*>
        <around*|(|<tfrac|1|\<theta\>>*\<partial\><rsub|u>|)>
        \<cal-I\><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|u,v;\<theta\>|)><around*|[|\<varphi\>|]>=<around|\<langle\>|<value|grs>
        u+<tfrac|1|2>*\<nabla\>v\<otimes\>\<nabla\>v,<grs>
        \<varphi\>|\<rangle\>>,
      </equation*>

      and

      <\eqnarray*>
        <tformat|<table|<row|<cell|\<partial\><rsub|v>
        \<cal-I\><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|u,v;\<theta\>|)><around*|[|\<psi\>|]>>|<cell|=>|<cell|\<theta\>*<around|\<langle\>|<value|grs>
        u+<tfrac|1|2>*\<nabla\>v\<otimes\>\<nabla\>v,<around*|(|\<nabla\>v\<otimes\>\<nabla\>\<psi\>|)><rsub|sym>|\<rangle\>>>>|<row|<cell|>|<cell|>|<cell|<application-space|1em>+<tfrac|1|12>*<around*|\<langle\>|\<nabla\><rsup|2>
        v-I,\<nabla\><rsup|2>\<psi\>|\<rangle\>>.>>>>
      </eqnarray*>

      We observe first that, because <math|<around*|(|<frac|1|\<theta\>>*\<partial\><rsub|u>|)>
      \<cal-I\><rsup|\<theta\>><rsub|v\<nospace\>K>> is independent of
      <math|\<theta\>> the right hand side makes sense even if
      <math|\<theta\>=0>. Now, on the one hand, for any fixed value of
      <math|\<theta\>\<geqslant\>0> solving the system

      <\equation*>
        <choice|<tformat|<cwith|1|-1|1|1|cell-halign|r>|<table|<row|<cell|<around*|(|<tfrac|1|\<theta\>>*\<partial\><rsub|u>|)>
        \<cal-I\><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|u,v;\<theta\>|)>>|<cell|=>|<cell|0,>|<cell|<text|in
        >\<cal-L\><around*|(|X<rsub|u>,\<bbb-R\>|)>,>>|<row|<cell|\<partial\><rsub|v>
        \<cal-I\><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|u,v;\<theta\>|)>>|<cell|=>|<cell|0,>|<cell|<text|in
        >\<cal-L\><around*|(|X<rsub|v>,\<bbb-R\>|)>,>>>>>
      </equation*>

      implies solving:

      <\equation>
        <label|eq:th:implicit-function:equiv-eqs>f<around*|(|u,v;\<theta\>|)><around*|[|\<varphi\>,\<psi\>|]>=0<text|
        for every ><around*|(|\<varphi\>,\<psi\>|)>\<in\>X,
      </equation>

      where <math|f:X\<times\>\<bbb-R\>\<rightarrow\>\<cal-L\><around*|(|X,\<bbb-R\>|)>>
      is given by

      <\eqnarray*>
        <tformat|<table|<row|<cell|f<around*|(|u,v;\<theta\>|)><around*|[|\<varphi\>,\<psi\>|]>>|<cell|=>|<cell|<around|\<langle\>|<value|grs>
        u+<tfrac|1|2>*\<nabla\>v\<otimes\>\<nabla\>v,<grs>
        \<varphi\>|\<rangle\>>>>|<row|<cell|>|<cell|>|<cell|<space|1em>+\<theta\>*<around|\<langle\>|<value|grs>
        u+<tfrac|1|2>*\<nabla\>v\<otimes\>\<nabla\>v,<around*|(|\<nabla\>v\<otimes\>\<nabla\>\<psi\>|)><rsub|sym>|\<rangle\>>>>|<row|<cell|>|<cell|>|<cell|<space|1em>+<tfrac|1|12>*<around*|\<langle\>|\<nabla\><rsup|2>v-I,\<nabla\><rsup|2>\<psi\>|\<rangle\>>.>>>>
      </eqnarray*>

      On the other hand, solving <math|f<around*|(|u,v;\<theta\>|)>=0> for
      <math|\<theta\>\<gtr\>0> is equivalent to solving the original problem
      <math|D\<cal-I\><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|u,v;\<theta\>|)>=0>
      as we desired.
    </step>

    <\step|A zero and the derivative of <math|f>>
      \ Since we are interested in the behaviour around <math|\<theta\>=0>,
      we evaluate here and obtain

      <\equation*>
        f<around*|(|u,v;0|)><around*|[|\<varphi\>,\<psi\>|]>=<around|\<langle\>|<value|grs>
        u+<tfrac|1|2>*\<nabla\>v\<otimes\>\<nabla\>v,<grs>
        \<varphi\>|\<rangle\>>+<tfrac|1|12>*<around*|\<langle\>|\<nabla\><rsup|2>v-I,\<nabla\><rsup|2>\<psi\>|\<rangle\>>.
      </equation*>

      We can compute a zero of <math|f<around*|(|\<cdot\>,\<cdot\>;0|)>> by
      first considering the last term, which vanishes if and only if

      <\equation*>
        v<rsub|0><around*|(|x|)>=<tfrac|1|2>*<around*|\||x|\|><rsup|2>-c<rsub|0>,
      </equation*>

      with <math|c<rsub|0>=<frac|1|2>*<around*|(|<around*|\||x|\|><rsup|2>|)><rsub|\<omega\>>>.
      We next observe that the first term encodes the orthogonality of
      <math|<value|grs> u+<tfrac|1|2>*\<nabla\>v<rsub|0>\<otimes\>\<nabla\>v<rsub|0>>
      to the space of symmetric gradients
      <math|SG<rsub|u>\<assign\><around*|{|<grs>
      \<varphi\>:\<varphi\>\<in\>X<rsub|u>|}>> wrt. the scalar product
      induced by <math|Q<rsub|2>>. The <math|u\<in\>X<rsub|u>> realizing this
      is attained by projecting onto <math|SG<rsub|u>>, i.e.

      <\equation*>
        <value|grs> u<rsub|0>=-\<pi\><around*|(|<tfrac|1|2>*\<nabla\>v<rsub|0>\<otimes\>\<nabla\>v<rsub|0>|)>,
      </equation*>

      where <math|\<pi\>> is the orthogonal projection defined in Lemma
      <reference|lem:proj-q2-symgrad>. We have then
      <math|f<around*|(|u<rsub|0>,v<rsub|0>;0|)>=0> in
      <math|\<cal-L\><around*|(|X,\<bbb-R\>|)>>.

      Finally, we compute <math|<frac|\<mathd\>|\<mathd\>\<varepsilon\>><move|\|<rsub|\<varepsilon\>=0>||-1.4spc>
      f<around*|(|u+\<varepsilon\>*\<varphi\><rsub|2>,v+\<varepsilon\>*\<psi\><rsub|2>;0|)><around*|[|\<varphi\><rsub|1>,\<psi\><rsub|1>|]>>
      to have the derivative of <math|f>:

      <\eqnarray*>
        <tformat|<table|<row|<cell|F<around*|(|\<varphi\><rsub|1>,\<psi\><rsub|1>|)><around*|[|\<varphi\><rsub|2>,\<psi\><rsub|2>|]>>|<cell|\<assign\>>|<cell|D<rsub|u,v>
        f<around*|(|u<rsub|0>,v<rsub|0>;0|)><around*|[|<around*|(|\<varphi\><rsub|1>,\<psi\><rsub|1>|)>,<around*|(|\<varphi\><rsub|2>,\<psi\><rsub|2>|)>|]>>>|<row|<cell|>|<cell|=>|<cell|<around*|\<langle\>|<value|grs>
        \<varphi\><rsub|1>,<value|grs> \<varphi\><rsub|2>|\<rangle\>>+<around*|\<langle\>|<value|grs>
        \<varphi\><rsub|1>,<around*|(|\<nabla\>v<rsub|0>\<otimes\>\<nabla\>\<psi\><rsub|2>|)><rsub|sym>|\<rangle\>>>>|<row|<cell|>|<cell|>|<cell|<space|1em>+<tfrac|1|12>*<around*|\<langle\>|\<nabla\><rsup|2>\<psi\><rsub|1>,\<nabla\><rsup|2>\<psi\><rsub|2>|\<rangle\>>.>>>>
      </eqnarray*>
    </step>

    <\step|The map <math|F:X\<rightarrow\>\<cal-L\><around*|(|X,\<bbb-R\>|)>>
    is an isomorphism>
      <math|F> is obviously linear and it is bounded by repeated application
      of Cauchy-Schwarz in <math|\<bbb-R\><rsup|2\<times\>2>> and
      <math|L<rsup|2>>: fix <math|<around*|(|\<varphi\><rsub|1>,\<psi\><rsub|1>|)>\<in\>X>
      and let <math|<around*|(|\<varphi\><rsub|2>,\<psi\><rsub|2>|)>\<in\>X>
      have norm <math|<around*|\<\|\|\>|\<varphi\><rsub|2>|\<\|\|\>><rsup|2><rsub|1,2>+<around*|\<\|\|\>|\<psi\><rsub|2>|\<\|\|\>><rsub|2,2><rsup|2>\<leqslant\>1>,
      then we can bound the first term with

      <\equation*>
        <around*|\<langle\>|<grs> \<varphi\><rsub|1>,<grs>
        \<varphi\><rsub|2>|\<rangle\>>\<leqslant\><big|int><rsub|\<omega\>>C*<around*|\||<grs>
        \<varphi\><rsub|1>|\|>*<around*|\||<grs>
        \<varphi\><rsub|2>|\|>\<leqslant\>C*<around*|\<\|\|\>|<grs>
        \<varphi\><rsub|1>|\<\|\|\>><rsub|0,2>*<around*|\<\|\|\>|<grs>
        \<varphi\><rsub|2>|\<\|\|\>><rsub|0,2>\<leqslant\>C*<around*|\<\|\|\>|\<varphi\><rsub|1>|\<\|\|\>><rsub|1,2>,
      </equation*>

      and the second one with

      <\eqnarray*>
        <tformat|<table|<row|<cell|<around*|\<langle\>|<value|grs>
        \<varphi\><rsub|1>,<around*|(|\<nabla\>v<rsub|0>\<otimes\>\<nabla\>\<psi\><rsub|2>|)><rsub|sym>|\<rangle\>>>|<cell|\<lesssim\>>|<cell|<around*|\<\|\|\>|<grs>
        \<varphi\><rsub|1>|\<\|\|\>><rsub|0,2>*<around*|\<\|\|\>|<around*|(|\<nabla\>v<rsub|0>\<otimes\>\<nabla\>\<psi\><rsub|2>|)><rsub|sym>|\<\|\|\>><rsub|0,2>>>|<row|<cell|>|<cell|\<lesssim\>>|<cell|<around*|\<\|\|\>|<grs>
        \<varphi\><rsub|1>|\<\|\|\>><rsub|0,2>*<around*|\<\|\|\>|\<nabla\>v<rsub|0>\<otimes\>\<nabla\>\<psi\><rsub|2>|\<\|\|\>><rsub|0,2>>>|<row|<cell|>|<cell|<above|\<lesssim\>|<around*|(|\<ast\>|)>>>|<cell|<around*|\<\|\|\>|<grs>
        \<varphi\><rsub|1>|\<\|\|\>><rsub|0,2>*<around*|\<\|\|\>|\<nabla\>v<rsub|0>|\<\|\|\>><rsub|0,\<infty\>>*<around*|\<\|\|\>|\<nabla\>\<psi\><rsub|2>|\<\|\|\>><rsub|0,2>>>|<row|<cell|>|<cell|\<lesssim\>>|<cell|<around*|\<\|\|\>|\<varphi\><rsub|1>|\<\|\|\>><rsub|1,2>,>>>>
      </eqnarray*>

      where <math|<around*|(|\<ast\>|)>> is a direct computation<\footnote>
        <math|<around*|(|\<nabla\>v\<otimes\>\<nabla\>\<psi\>|)><rsub|sym>:<around*|(|\<nabla\>v\<otimes\>\<nabla\>\<psi\>|)><rsub|sym>=<around*|(|v<rsub|,1>*\<psi\><rsub|,1>|)><rsup|2>+2*<frac|1|4>*<around*|(|v<rsub|,1>*\<psi\><rsub|,2>+v<rsub|,2>*\<psi\><rsub|,1>|)><rsup|2>+<around*|(|v<rsub|,2>*\<psi\><rsub|,2>|)><rsup|2>\<leqslant\><around*|\<\|\|\>|\<nabla\>v|\<\|\|\>><rsub|\<infty\>><rsup|2>*<around*|(|*\<psi\><rsub|,1><rsup|2>+<frac|1|2>*<around*|(|\<psi\><rsub|,1>+\<psi\><rsub|,2>|)><rsup|2>+\<psi\><rsub|,2><rsup|2>|)>\<leqslant\><around*|\<\|\|\>|\<nabla\>v|\<\|\|\>><rsub|\<infty\>><rsup|2>*<around*|(|*\<psi\><rsub|,1><rsup|2>+<frac|1|2>*<around*|(|2*\<psi\><rsup|2><rsub|,1>+2*\<psi\><rsup|2><rsub|,2>|)>+\<psi\><rsub|,2><rsup|2>|)>\<leqslant\>2*<around*|\<\|\|\>|\<nabla\>v|\<\|\|\>><rsub|\<infty\>><rsup|2>*<around*|\||\<nabla\>\<psi\>|\|><rsup|2>>.
      </footnote> of the product <math|\<nabla\>v<rsub|0>\<otimes\>\<nabla\>\<psi\><rsub|2>:\<nabla\>v<rsub|0>\<otimes\>\<nabla\>\<psi\><rsub|2>>.
      For the third term we have

      <\equation*>
        <around*|\<langle\>|\<nabla\><rsup|2>\<psi\><rsub|1>,\<nabla\><rsup|2>\<psi\><rsub|2>|\<rangle\>>\<leqslant\>C*<around*|\<\|\|\>|\<nabla\><rsup|2>\<psi\><rsub|1>|\<\|\|\>><rsub|0,2>*<around*|\<\|\|\>|\<nabla\><rsup|2>*\<psi\><rsub|2>|\<\|\|\>><rsub|0,2>\<leqslant\>C*<around*|\<\|\|\>|\<psi\><rsub|1>|\<\|\|\>><rsub|2,2>.
      </equation*>

      Hence

      <\equation*>
        <around*|\<\|\|\>|F<around*|(|\<varphi\><rsub|1>,\<psi\><rsub|1>|)>|\<\|\|\>>\<assign\>sup<rsub|<around*|\<\|\|\>|<around*|(|\<varphi\>,\<psi\>|)>|\<\|\|\>><rsub|X>\<leqslant\>1><around*|\||F<around*|(|\<varphi\><rsub|1>,\<psi\><rsub|1>|)><around*|[|\<varphi\><rsub|2>,\<psi\><rsub|2>|]>|\|>\<leqslant\>C*<around*|\<\|\|\>|<around*|(|\<varphi\><rsub|1>,\<psi\><rsub|1>|)>|\<\|\|\>><rsub|X>.
      </equation*>

      To prove injectivity, let <math|<around*|(|\<varphi\><rsub|1>,\<psi\><rsub|1>|)>,<around|(|<wide|\<varphi\>|~><rsub|1>,<wide|\<psi\>|~><rsub|1>|)>\<in\>X>
      and suppose <math|F<around*|(|\<varphi\><rsub|1>,\<psi\><rsub|1>|)>=F<around*|(|<wide|\<varphi\>|~><rsub|1>,<wide|\<psi\>|~><rsub|1>|)>>,
      that is, for all <math|<around*|(|\<varphi\><rsub|2>,\<psi\><rsub|2>|)>\<in\>X>
      the following holds:

      <\eqnarray*>
        <tformat|<table|<row|<cell|0>|<cell|=>|<cell|<around*|\<langle\>|<value|grs>
        <around*|(|\<varphi\><rsub|1>-<wide|\<varphi\>|~><rsub|1>|)>,<value|grs>
        \<varphi\><rsub|2>|\<rangle\>>>>|<row|<cell|>|<cell|>|<cell|<space|1em>+<around*|\<langle\>|<value|grs>
        <around*|(|\<varphi\><rsub|1>-<wide|\<varphi\>|~><rsub|1>|)>,<around*|(|\<nabla\>v<rsub|0>\<otimes\>\<nabla\>\<psi\><rsub|2>|)><rsub|sym>|\<rangle\>>>>|<row|<cell|>|<cell|>|<cell|<space|1em>+<tfrac|1|12>*<around|\<langle\>|\<nabla\><rsup|2><around|(|\<psi\><rsub|1>-<wide|\<psi\>|~><rsub|1>|)>,\<nabla\><rsup|2>\<psi\><rsub|2>|\<rangle\>>.<eq-number><text|<label|eq[th:ift]:injectivity>>>>>>
      </eqnarray*>

      Choose <math|\<varphi\><rsub|2>=\<varphi\><rsub|1>-<wide|\<varphi\>|~><rsub|1>,\<psi\><rsub|2>=\<psi\><rsub|1>-<wide|\<psi\>|~><rsub|1>>
      and let <math|\<varepsilon\>\<gtr\>0> (to be chosen later). By Lemma
      <reference|lem:q2-scalar-product> and the bound
      <math|Q<rsub|2><around*|(|F|)>\<leqslant\>M*<around*|\||F|\|><rsup|2>>
      we have:

      <\eqnarray*>
        <tformat|<table|<row|<cell|<around*|\<langle\>|<value|grs>
        \<varphi\><rsub|2>,<around*|(|\<nabla\>v<rsub|0>\<otimes\>\<nabla\>\<psi\><rsub|2>|)><rsub|sym>|\<rangle\>>>|<cell|\<geqslant\>>|<cell|-\<varepsilon\>*<around*|\<langle\>|<value|grs>
        \<varphi\><rsub|2>|\<rangle\>>>>|<row|<cell|>|<cell|>|<cell|<space|1em>-<frac|1|4*\<varepsilon\>>*<around*|\<langle\>|<around*|(|\<nabla\>v<rsub|0>\<otimes\>\<nabla\>\<psi\><rsub|2>|)><rsub|sym>|\<rangle\>>>>|<row|<cell|>|<cell|\<geqslant\>>|<cell|-\<varepsilon\>*<around*|\<langle\>|<value|grs>
        \<varphi\><rsub|2>|\<rangle\>>>>|<row|<cell|>|<cell|>|<cell|<space|1em>-<frac|M|4*\<varepsilon\>>*<around*|\<\|\|\>|<around*|(|\<nabla\>v<rsub|0>\<otimes\>\<nabla\>\<psi\><rsub|2>|)><rsub|sym>|\<\|\|\>><rsub|0,2><rsup|2>.>>>>
      </eqnarray*>

      Now use the reverse bound <math|Q<rsub|2><around*|(|F|)>\<geqslant\>m*<around*|\||F|\|><rsup|2>>
      to estimate

      <\equation*>
        <frac|1|12>*<around|\<langle\>|\<nabla\><rsup|2>\<psi\><rsub|2>,\<nabla\><rsup|2>\<psi\><rsub|2>|\<rangle\>>\<geqslant\><frac|m|12>*<around*|\<\|\|\>|\<nabla\><rsup|2>\<psi\><rsub|2>|\<\|\|\>><rsup|2>.
      </equation*>

      Since we assume that <math|0\<in\>\<omega\>>, we have
      <math|d\<geqslant\><around*|\||x|\|>> for all <math|x\<in\>\<omega\>>.
      Using this and Poincar�'s inequality <eqref|eq:Poincar�-convex> in
      <math|X<rsub|v>> yields:

      <\eqnarray*>
        <tformat|<table|<row|<cell|<around*|\<langle\>|<around*|(|\<nabla\>v<rsub|0>\<otimes\>\<nabla\>\<psi\><rsub|2>|)><rsub|sym>|\<rangle\>>>|<cell|\<leqslant\>>|M*<around*|\<\|\|\>|<around*|(|\<nabla\>v<rsub|0>\<otimes\>\<nabla\>\<psi\><rsub|2>|)><rsub|sym>|\<\|\|\>><rsub|0,2><rsup|2>>|<row|<cell|>|<cell|\<leqslant\>>|<cell|2*M*<around*|\<\|\|\>|\<nabla\>v<rsub|0>|\<\|\|\>><rsub|0,\<infty\>><rsup|2>*<around*|\<\|\|\>|\<nabla\>\<psi\><rsub|2>|\<\|\|\>><rsub|0,2><rsup|2>>>|<row|<cell|>|<cell|\<leqslant\>>|<cell|2*M*d<rsup|2>*<around*|\<\|\|\>|\<nabla\>\<psi\><rsub|2>|\<\|\|\>><rsub|0,2><rsup|2>>>|<row|<cell|>|<cell|\<leqslant\>>|<cell|<frac|2*M*d<rsup|4>|\<mathpi\><rsup|2>>*<around*|\<\|\|\>|\<nabla\><rsup|2>\<psi\><rsub|2>|\<\|\|\>><rsub|0,2><rsup|2>.>>>>
      </eqnarray*>

      We plug these estimates into <eqref|eq[th:ift]:injectivity> to obtain

      <\eqnarray*>
        <tformat|<table|<row|<cell|0>|<cell|\<geqslant\>>|<cell|<around*|\<langle\>|<value|grs>
        \<varphi\><rsub|2>|\<rangle\>>+<frac|1|12>*<around|\<langle\>|\<nabla\><rsup|2>\<psi\><rsub|2>|\<rangle\>-\<varepsilon\>*<around*|\<langle\>|<value|grs>
        \<varphi\><rsub|2>|\<rangle\>>>-<frac|1|4*\<varepsilon\>>*<around*|\<langle\>|<around*|(|\<nabla\>v<rsub|0>\<otimes\>\<nabla\>\<psi\><rsub|2>|)><rsub|sym>|\<rangle\>>>>|<row|<cell|>|<cell|\<geqslant\>>|<cell|<around*|(|1-\<varepsilon\>|)>*<around*|\<langle\>|<value|grs>
        \<varphi\><rsub|2>|\<rangle\>>+<around*|(|<frac|m|12>-<frac|M*d<rsup|4>|2*\<varepsilon\>*\<mathpi\><rsup|2>>|)>*<around*|\<\|\|\>|\<nabla\><rsup|2>\<psi\><rsub|2>|\<\|\|\>><rsub|0,2><rsup|2>.>>>>
      </eqnarray*>

      In order to conclude, we must choose
      <math|0\<less\>\<varepsilon\>\<less\>1>, so we require

      <\equation*>
        0\<less\><frac|m|12>-<frac|M*d<rsup|4>|2*\<varepsilon\>*\<mathpi\><rsup|2>>\<Leftrightarrow\>\<varepsilon\>\<gtr\><frac|6*M*d<rsup|4>|m*\<mathpi\><rsup|2>>,
      </equation*>

      and this means that we must have

      <\equation*>
        <frac|6*M*d<rsup|4>|m*\<mathpi\><rsup|2>>\<less\>1\<Leftrightarrow\>d<rsup|4>\<less\><frac|m*\<mathpi\><rsup|2>|6*M>.
      </equation*>

      But because <math|\<mathpi\><rsup|2>/6\<gtr\>1> it is enough to have
      <math|d<rsup|4>\<leqslant\><frac|m|M>> or, even more,
      <math|d<rsup|4>\<leqslant\><frac|4|5>*<frac|m|M>> as stated in
      <eqref|eq:domain-condition-injectivity>.<\footnote>
        The (somewhat arbitrary) factor <math|4/5> will be used later on.
      </footnote> With these choices we obtain that\ 

      <\equation*>
        <around*|\<langle\>|<value|grs> \<varphi\><rsub|2>|\<rangle\>>=0<text|
        and ><around*|\<\|\|\>|\<nabla\><rsup|2>\<psi\><rsub|2>|\<\|\|\>><rsub|0,2><rsup|2>=0.
      </equation*>

      The first equality implies <math|\<varphi\><rsub|2>=0> a.e. by
      Corollary <reference|cor:korn-poincare>. The second implies
      <math|\<psi\><rsub|2>=0> a.e. by one application of Poincar�'s
      inequality and the second condition in the definition of
      <math|X<rsub|v>>. Consequently <math|F> is injective.

      It remains to prove that <math|F> is surjective.<\footnote>
        Notice that <math|<around*|(|\<varphi\><rsub|1>,\<psi\><rsub|1>|)>,<around*|(|\<varphi\><rsub|2>,\<psi\><rsub|2>|)>\<mapsto\>F<around*|(|\<varphi\><rsub|1>,\<psi\><rsub|1>|)><around*|[|\<varphi\><rsub|2>,\<psi\><rsub|2>|]>>
        is not a scalar product in <math|X> because due to the factor
        <math|<frac|1|\<theta\>>> in the first derivative it is not
        symmetric, hence Riesz' representation theorem cannot be of use.
      </footnote> <todo|To this end we show that it has closed range and that
      its orthogonal complement is <math|<around*|{|0|}>>.>
    </step>
  </proof>

  Of the two pieces missing in the proof above, the first was constructing
  the orthogonal projection onto the space of symmetric gradients:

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

  <subsection|Local minimisers are global>

  In addition to the previous local result, we can prove that critical points
  are in fact global for small non zero values of the parameter
  <math|\<theta\>>. We do this in two steps: close to the origin
  <math|<around*|(|u<rsub|0>,v<rsub|0>|)>> of the branch of solutions found
  in the previous section, we would like to perform a Taylor expansion and
  use that the second differential at <math|<around*|(|u<rsub|0>,v<rsub|0>|)>>
  is \Palmost\Q positive definite.

  The key idea is to slightly modify the energy by a shift and a rescaling in
  order to obtain derivatives as those appearing in the equivalent equations
  <eqref|eq:th:implicit-function:equiv-eqs> of Theorem
  <reference|th:implicit-function>, thus obtaining a positive definite second
  derivative. We set

  <\equation*>
    <wide|\<cal-I\>|~><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|u,v|)>\<assign\>\<cal-I\><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|u<rsub|0>+<tfrac|u|\<theta\>>,v|)>
  </equation*>

  and then <math|<around*|(|<wide|u|~><rsub|\<theta\>>,<wide|v|~><rsub|\<theta\>>|)>>
  is a minimiser of <math|<wide|\<cal-I\>|~><rsup|\<theta\>><rsub|v\<nospace\>K>>
  if and only if <math|<around|(|u<rsub|0>+<wide|u|~><rsub|\<theta\>>/\<theta\>,<wide|v|~><rsub|\<theta\>>|)>>
  is a minimiser of <math|\<cal-I\><rsup|\<theta\>><rsub|v\<nospace\>K>>. In
  other words, if <math|<around*|(|u<rsub|\<theta\>>,v<rsub|\<theta\>>|)>> is
  a minimiser of <math|\<cal-I\><rsup|\<theta\>><rsub|v\<nospace\>K>>, then
  <math|<wide|u|~><rsub|\<theta\>>=\<theta\>*<around*|(|u<rsub|\<theta\>>-u<rsub|0>|)>>
  and <math|<wide|v|~><rsub|\<theta\>>=v<rsub|\<theta\>>> minimise
  <math|<wide|\<cal-I\>|~><rsup|\<theta\>><rsub|v\<nospace\>K>>. For the
  specific case of <math|<around*|(|u<rsub|0>,v<rsub|0>|)>> we have the new
  minimiser for <math|<wide|\<cal-I\>|~><rsup|\<theta\>><rsub|v\<nospace\>K>>

  <\equation>
    <label|eq:minimizer-rescaled-shifted-I><wide|w|~><rsub|0>\<assign\><around*|(|<wide|u|~><rsub|0>,<wide|v|~><rsub|0>|)>=<around*|(|0,v<rsub|0>|)>.
  </equation>

  <\theorem>
    <label|thm:loc-min-are-glob>There exists <math|\<theta\><rsub|c>\<gtr\>0>
    such that for every <math|\<theta\>\<in\><around*|(|0,\<theta\><rsub|c>|)>>,
    every local minimiser of <math|<wide|\<cal-I\>|~><rsup|\<theta\>><rsub|v\<nospace\>K>>,
    and consequently of <math|\<cal-I\><rsup|\<theta\>><rsub|v\<nospace\>K>>,
    is a global minimiser.
  </theorem>

  <\proof>
    We proceed in three steps. First we prove that there is some
    <math|\<theta\><rsub|c>\<gtr\>0> such that
    <math|D<rsup|2><wide|\<cal-I\>|~><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|<wide|w|~><rsub|0>|)>>,
    with <math|<wide|w|~><rsub|0>=<around*|(|0,v<rsub|0>|)>> as defined in
    <eqref|eq:minimizer-rescaled-shifted-I> is positive definite for all
    <math|\<theta\>\<in\><around*|(|0,\<theta\><rsub|c>|)>> and we use this
    to determine a neighbourhood of <math|<wide|w|~><rsub|0>> where (local)
    minimisers of <math|<wide|\<cal-I\>|~><rsup|\<theta\>><rsub|v\<nospace\>K>>
    will be global. Then we consider the case of points close to one such
    minimiser and finally that of those far away. We will need the first two
    derivatives of <math|<wide|\<cal-I\>|~><rsup|\<theta\>><rsub|v\<nospace\>K>>
    (see Appendix <reference|sec:derivatives-galore> for detailed, analogous
    computations):

    By the chain rule, <math|D<rsub|u>\<nospace\><wide|\<cal-I\>|~><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|u,v|)>=<frac|1|\<theta\>>*D<rsub|u>\<nospace\>\<cal-I\><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|u<rsub|0>+<frac|u|\<theta\>>,v|)>>
    and:

    <\eqnarray*>
      <tformat|<table|<row|<cell|D\<nospace\><wide|\<cal-I\>|~><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|u,v|)><around*|[|\<varphi\>,\<psi\>|]>>|<cell|=>|<cell|<around|\<langle\>|<value|grs>
      u<rsub|0>+<tfrac|1|\<theta\>>*<grs>
      u+<tfrac|1|2>*\<nabla\>v\<otimes\>\<nabla\>v,<value|grs>
      \<varphi\>|\<rangle\>>>>|<row|<cell|>|<cell|>|<cell|+\<theta\>*<around|\<langle\>|<value|grs>
      u<rsub|0>+<tfrac|1|\<theta\>>*<grs>
      u+<tfrac|1|2>*\<nabla\>v\<otimes\>\<nabla\>v,<around*|(|\<nabla\>v\<otimes\>\<nabla\>\<psi\>|)><rsub|sym>|\<rangle\>>>>|<row|<cell|>|<cell|>|<cell|+<tfrac|1|12>*<around*|\<langle\>|\<nabla\><rsup|2>
      v-I,\<nabla\><rsup|2> \<psi\>|\<rangle\>>.>>>>
    </eqnarray*>

    For the second differential we compute

    <\eqnarray*>
      <tformat|<cwith|1|1|1|1|cell-row-span|1>|<cwith|1|1|1|1|cell-col-span|3>|<cwith|1|1|1|1|cell-hyphen|n>|<cwith|1|1|1|1|cell-halign|l>|<table|<row|<cell|<space|2.5em><frac|\<mathd\>|\<mathd\>\<varepsilon\>><move|\|<rsub|\<varepsilon\>=0>||-1.4spc>
      D\<nospace\><wide|\<cal-I\>|~><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|u+\<varepsilon\>*\<varphi\><rsub|2>,v+\<varepsilon\>*\<psi\><rsub|2>|)><around*|[|\<varphi\><rsub|1>,\<psi\><rsub|1>|]>>|<cell|=>|<cell|>>|<row|<cell|>|<cell|=>|<cell|<around|\<langle\>|<tfrac|1|\<theta\>>*<grs>
      \<varphi\><rsub|2>+<around*|(|\<nabla\>v\<otimes\>\<nabla\>\<psi\><rsub|2>|)><rsub|sym>,<value|grs>
      \<varphi\><rsub|1>|\<rangle\>>>>|<row|<cell|>|<cell|>|<cell|+<around*|\<langle\>|<grs>
      \<varphi\><rsub|2>+\<theta\>*<around*|(|\<nabla\>v\<otimes\>\<nabla\>\<psi\><rsub|2>|)><rsub|sym>,|\<nobracket\>><around*|\<nobracket\>|<around*|(|\<nabla\>v\<otimes\>\<nabla\>\<psi\><rsub|1>|)><rsub|sym>|\<rangle\>>>>|<row|<cell|>|<cell|>|<cell|+\<theta\>*<around|\<langle\>|<grs>
      u<rsub|0>+<tfrac|1|2>*\<nabla\>v\<otimes\>\<nabla\>v,<around*|(|\<nabla\>\<psi\><rsub|2>\<otimes\>\<nabla\>\<psi\><rsub|1>|)><rsub|sym>|\<rangle\>>>>|<row|<cell|>|<cell|>|<cell|+<tfrac|1|12>*<around*|\<langle\>|\<nabla\><rsup|2>\<psi\><rsub|2>,\<nabla\><rsup|2>
      \<psi\><rsub|1>|\<rangle\>>.>>>>
    </eqnarray*>

    <\step|<math|D<rsup|2><wide|\<cal-I\>|~><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|<wide|w|~><rsub|0>|)>>
    is positive definite for <math|\<theta\>\<gtr\>0> small enough>
      Observe first that it is enough to prove the statement for arguments
      <math|\<Phi\>\<assign\><around*|(|\<varphi\>,\<psi\>|)>> such that
      <math|<around*|\<\|\|\>|\<varphi\>|\<\|\|\>><rsub|1,2>=1> and
      <math|<around*|\<\|\|\>|\<psi\>|\<\|\|\>><rsub|2,2>=1>, i.e. we want to
      show that there exists some <math|c<rsub|0>\<gtr\>0> such that

      <\equation*>
        D<rsup|2><wide|\<cal-I\>|~><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|<wide|w|~><rsub|0>|)><around*|[|\<Phi\>,\<Phi\>|]>\<geqslant\>c<rsub|0>,
      </equation*>

      for all <math|\<theta\>> in some interval and all <math|\<Phi\>> of the
      given form. For general <math|\<Phi\>\<in\>X> the result follows by
      linearity. For brevity, we will sometimes write
      <math|D<rsup|2><wide|\<cal-I\>|~><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|<wide|w|~><rsub|0>|)>\<geqslant\>c<rsub|0>>.
      We start proving the preceding estimate by evaluating:

      <\eqnarray*>
        <tformat|<cwith|1|1|1|1|cell-row-span|1>|<cwith|1|1|1|1|cell-col-span|3>|<cwith|1|1|1|1|cell-hyphen|n>|<cwith|1|1|1|1|cell-halign|l>|<table|<row|<cell|<space|2.5em>D<rsup|2><wide|\<cal-I\>|~><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|<wide|w|~><rsub|0>|)><around*|[|\<Phi\>,\<Phi\>|]>>|<cell|>|<cell|>>|<row|<cell|>|<cell|=>|<cell|<wide*|<tfrac|1|\<theta\>>*<around*|\<langle\>|<grs>
        \<varphi\>|\<rangle\>>|\<wide-squnderbrace\>><rsub|<around*|(|a|)>>+<wide*|2*<around*|\<langle\>|<value|grs>
        \<varphi\>,<around*|(|\<nabla\>v<rsub|0>\<otimes\>\<nabla\>\<psi\>|)><rsub|sym>|\<rangle\>>|\<wide-squnderbrace\>><rsub|<around*|(|b|)>>+<wide*|\<theta\>*<around*|\<langle\>|<around*|(|\<nabla\>v<rsub|0>\<otimes\>\<nabla\>\<psi\>|)><rsub|sym>|\<rangle\>>|\<wide-squnderbrace\>><rsub|<around*|(|c|)>><space|1em>>>|<row|<cell|>|<cell|>|<cell|<space|1em><wide*|+\<theta\>*<around|\<langle\>|<value|grs>
        u<rsub|0>+<tfrac|1|2>*\<nabla\>v<rsub|0>\<otimes\>\<nabla\>v<rsub|0>,\<nabla\>\<psi\>\<otimes\>\<nabla\>\<psi\>|\<rangle\>>|\<wide-squnderbrace\>><rsub|<around*|(|d|)>>+<wide*|<tfrac|1|12>*<around*|\<langle\>|\<nabla\><rsup|2>
        \<psi\>|\<rangle\>>|\<wide-squnderbrace\>><rsub|<around*|(|e|)>>.>>>>
      </eqnarray*>

      The first and last terms can be estimated using Corollary
      <reference|cor:korn-poincare>, the bounds <eqref|eq:bounds-Q2> for
      <math|Q<rsub|2>> and Poincar�'s inequality
      <eqref|eq:Poincar�-convex>:

      <\equation*>
        <around*|(|a|)>\<geqslant\><frac|m|\<theta\>>*<around*|\<\|\|\>|<value|grs>
        \<varphi\>|\<\|\|\>><rsub|0,2><rsup|2>\<geqslant\><frac|m|\<theta\>>*K*<around*|\<\|\|\>|\<varphi\>|\<\|\|\>><rsup|2><rsub|1,2>,
      </equation*>

      <\equation*>
        <around*|(|e|)>\<geqslant\><frac|m|12>*<around*|\<\|\|\>|\<nabla\><rsup|2>
        \<psi\>|\<\|\|\>><rsub|0,2><rsup|2>\<geqslant\><frac|m|12>*C<rsub|1>*<around*|\<\|\|\>|\<psi\>|\<\|\|\>><rsup|2><rsub|2,2>\<gtr\><frac|m|12>*<around*|\<\|\|\>|\<psi\>|\<\|\|\>><rsup|2><rsub|2,2>,
      </equation*>

      where <math|C<rsub|1>=1+d<rsup|2>/\<mathpi\><rsup|2>+d<rsup|4>/\<mathpi\><rsup|4>\<gtr\>1>.
      Using the following computation:

      <\eqnarray*>
        <tformat|<table|<row|<cell|<around*|\<langle\>|<around*|(|\<nabla\>v<rsub|0>\<otimes\>\<nabla\>\<psi\>|)><rsub|sym>|\<rangle\>>>|<cell|\<leqslant\>>|<cell|M*<around*|\<\|\|\>|<around*|(|\<nabla\>v<rsub|0>\<otimes\>\<nabla\>\<psi\>|)>|\<\|\|\>><rsub|0><rsup|2>>>|<row|<cell|>|<cell|=>|<cell|<big|int><rsub|\<omega\>><around*|\||x\<otimes\>\<nabla\>\<psi\>|\|><rsup|2>>>|<row|<cell|>|<cell|=>|<cell|<big|int><rsub|\<omega\>><around*|\||x|\|><rsup|2>*<around*|\||\<nabla\>\<psi\>|\|><rsup|2>>>|<row|<cell|>|<cell|\<leqslant\>>|<cell|d<rsup|2>*<around*|\<\|\|\>|\<nabla\>\<psi\>|\<\|\|\>><rsub|0,2><rsup|2>,>>>>
      </eqnarray*>

      and arguments analogous to the previous ones we have the second
      estimate:

      <\eqnarray*>
        <tformat|<table|<row|<cell|<around*|(|b|)>>|<cell|\<geqslant\>>|<cell|-<around*|\<langle\>|<value|grs>
        \<varphi\>|\<rangle\>>-<around*|\<langle\>|<around*|(|\<nabla\>v<rsub|0>\<otimes\>\<nabla\>\<psi\>|)><rsub|sym>|\<rangle\>>>>|<row|<cell|>|<cell|\<geqslant\>>|<cell|-M*<around*|\<\|\|\>|<value|grs>
        \<varphi\>|\<\|\|\>><rsub|0,2><rsup|2>-M*<around*|\<\|\|\>|\<nabla\>v<rsub|0>\<otimes\>\<nabla\>\<psi\>|\<\|\|\>><rsub|0,2><rsup|2>>>|<row|<cell|>|<cell|\<geqslant\>>|<cell|-M*K<around*|\<\|\|\>|\<varphi\>|\<\|\|\>><rsub|1,2><rsup|2>-M*d<rsup|2>*<around*|\<\|\|\>|\<nabla\>\<psi\>|\<\|\|\>><rsub|0,2><rsup|2>>>|<row|<cell|>|<cell|\<geqslant\>>|<cell|-M*K*<around*|\<\|\|\>|\<varphi\>|\<\|\|\>><rsup|2><rsub|1,2>-M*<frac|d<rsup|4>|\<mathpi\><rsup|2>>*<around*|\<\|\|\>|\<nabla\><rsup|2>
        \<psi\>|\<\|\|\>><rsup|2><rsub|0,2>.>>>>
      </eqnarray*>

      The third estimate is trivial, <math|<around*|(|c|)>\<geqslant\>0>, and
      for the fourth one we use the projection <math|\<pi\>> from Lemma
      <reference|lem:proj-q2-symgrad>: <math|<around*|\<\|\|\>|<value|grs>
      u<rsub|0>|\<\|\|\>><rsub|0>=<around|\<\|\|\>|\<pi\><around|(|<frac*|1|2>*\<nabla\>v<rsub|0>\<otimes\>\<nabla\>v<rsub|0>|)>|\<\|\|\>><rsub|0,2>\<leqslant\><around|\<\|\|\>|<frac*|1|2>*\<nabla\>v<rsub|0>\<otimes\>\<nabla\>v<rsub|0>|\<\|\|\>><rsub|0,2>>.
      Therefore:

      <\eqnarray*>
        <tformat|<table|<row|<cell|<around|\<langle\>|<value|grs>
        u<rsub|0>+<tfrac|1|2>*\<nabla\>v<rsub|0>\<otimes\>\<nabla\>v<rsub|0>|\<rangle\>>>|<cell|\<leqslant\>>|<cell|2*<around*|\<langle\>|<grs>
        u<rsub|0>|\<rangle\>>+2*<around|\<langle\>|<tfrac|1|2>*\<nabla\>v<rsub|0>\<otimes\>\<nabla\>v<rsub|0>|\<rangle\>>>>|<row|<cell|>|<cell|\<leqslant\>>|<cell|M*<around*|(|2*<around*|\<\|\|\>|<value|grs>
        u<rsub|0>|\<\|\|\>><rsub|0,2><rsup|2>+2*<around|\<\|\|\>|<tfrac|1|2>*x\<otimes\>x|\<\|\|\>><rsup|2><rsub|0,2>|)>>>|<row|<cell|>|<cell|\<leqslant\>>|<cell|4*M*<around|\<\|\|\>|<tfrac|1|2>*x\<otimes\>x|\<\|\|\>><rsup|2><rsub|0,2>>>|<row|<cell|>|<cell|=>|<cell|M<big|int><rsub|\<omega\>><around*|\||x|\|><rsup|4>.>>>>
      </eqnarray*>

      Additionally, by the Sobolev embedding
      <math|W<rsup|1,2><around*|(|\<omega\>|)>\<hookrightarrow\>L<rsup|4><around*|(|\<omega\>|)>>
      applied to <math|\<nabla\>\<psi\>>, there exists a constant
      <math|C<rsub|s>=C<around*|(|\<omega\>|)>> such that:

      <\equation*>
        <around*|\<langle\>|\<nabla\>\<psi\>\<otimes\>\<nabla\>\<psi\>|\<rangle\>>\<leqslant\>M<big|int><rsub|\<omega\>><around*|\||\<nabla\>\<psi\>|\|><rsup|4>\<leqslant\>M*C<rsub|s>*<around*|\<\|\|\>|\<nabla\>\<psi\>|\<\|\|\>><rsub|1,2><rsup|4>,
      </equation*>

      Finally, Poincar�'s inequality implies

      <\eqnarray*>
        <tformat|<table|<row|<cell|<around*|(|d|)>>|<cell|\<geqslant\>>|<cell|-<frac|\<theta\>|4>*<around*|(|<around*|\<langle\>|\<nabla\>v<rsub|0>\<otimes\>\<nabla\>v<rsub|0>|\<rangle\>>+<around*|\<langle\>|\<nabla\>\<psi\>\<otimes\>\<nabla\>\<psi\>|\<rangle\>>|)>>>|<row|<cell|>|<cell|\<geqslant\>>|<cell|-<frac|\<theta\>|4>*M*<around*|(|<around*|\<\|\|\>|x|\<\|\|\>><rsup|4><rsub|0,4>+<around*|\<\|\|\>|\<nabla\>\<psi\>|\<\|\|\>><rsup|4><rsub|0,4>|)>>>|<row|<cell|>|<cell|\<geqslant\>>|<cell|-<frac|\<theta\>|4>*M*<around*|(|d<rsup|4>+C<rsub|s>*<around*|\<\|\|\>|\<nabla\><rsup|2>*\<psi\>|\<\|\|\>><rsup|4><rsub|0,2>|)>>>>>
      </eqnarray*>

      Because we assumed <math|<around*|\<\|\|\>|\<nabla\><rsup|2>
      \<psi\>|\<\|\|\>><rsub|0>\<leqslant\>1>, bringing the previous
      computations together we have:

      <\equation*>
        D<rsup|2><wide|\<cal-I\>|~><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|<wide|w|~><rsub|0>|)>\<geqslant\><wide*|<around*|(|<frac|m|\<theta\>>-M|)>|\<wide-squnderbrace\>><rsub|<around*|(|1|)>>*K+<wide*|<frac|m|12>-M*<frac|d<rsup|4>|\<mathpi\><rsup|2>>|\<wide-squnderbrace\>><rsub|<around*|(|2|)>>-<frac|\<theta\>|4>*M*<around*|(|d<rsup|4>+C<rsub|s>|)>.
      </equation*>

      In order to have a positive lower bound, the factor <math|(1)> leads to
      the condition

      <\equation*>
        \<theta\>\<less\><frac|m|M>=d<rsup|4>,
      </equation*>

      while <math|<around*|(|2|)>> implies that we must have
      <math|<tfrac|m|M>\<gtr\>12*<frac|d<rsup|4>|\<mathpi\><rsup|2>>>.
      Because <math|<frac|12|\<mathpi\><rsup|2>>\<less\><frac|5|4>> it is
      sufficient to have <math|<frac|m|M>\<geqslant\><frac|5|4>*d<rsup|4>>,
      i.e. <eqref|eq:domain-condition-injectivity>. Then
      <math|\<theta\><rsub|c>> has to be chosen small enough that
      <math|<around*|(|2|)>-<frac|\<theta\><rsub|c>|4>*M*<around*|(|d<rsup|4>+C<rsub|s>|)>\<gtr\>0>
      and we obtain a constant <math|c<rsub|0>\<gtr\>0>

      <\equation*>
        D<rsup|2><wide|\<cal-I\>|~><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|<wide|w|~><rsub|0>|)>\<geqslant\>c<rsub|0>,
      </equation*>

      uniformly in <math|\<theta\>\<in\><around*|(|0,\<theta\><rsub|c>|)>>.
      Because <math|D<rsup|2>\<nospace\><wide|\<cal-I\>|~><rsup|\<theta\>><rsub|v\<nospace\>K>>
      is a continuous map <math|X\<rightarrow\>\<cal-L\><around*|(|X\<times\>X,\<bbb-R\>|)>>,
      there exists some <math|\<eta\>=\<eta\><around*|(|\<theta\><rsub|c>|)>\<gtr\>0>
      such that for all <math|w=<around*|(|u,v|)>\<in\>X> with
      <math|<around*|\<\|\|\>|w-<wide|w|~><rsub|0>|\<\|\|\>><rsub|X>\<leqslant\>\<eta\>>,
      one has

      <\equation*>
        D<rsup|2><wide|\<cal-I\>|~><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|w|)>\<geqslant\>c<rsub|0>/2,
      </equation*>

      for all <math|\<theta\>\<in\><around*|(|0,\<theta\><rsub|c>|)>>. From
      now on, we let <math|<wide|w|~><rsub|\<theta\>>=<around*|(|<wide|u|~><rsub|\<theta\>>,<wide|v|~><rsub|\<theta\>>|)>>
      be a local minimiser of <math|<wide|\<cal-I\>|~><rsup|\<theta\>><rsub|v\<nospace\>K>>
      with

      <\equation-lab|<label|eq:thm:loc-min-are-glob:1><around*|\<\|\|\>|<wide|w|~><rsub|\<theta\>>-<wide|w|~><rsub|0>|\<\|\|\>><rsub|X>\<leqslant\>\<eta\>/3>
        \<dagger\>
      </equation-lab>

      and we prove that it is in fact a global one.
    </step>

    <\step|Estimates close to <math|<wide|w|~><rsub|\<theta\>>>>
      Consider first some <math|w\<in\>X> which is close to
      <math|<wide|w|~><rsub|\<theta\>>>:

      <equation-lab|<label|eq:thm:loc-min-are-glob:2><around*|\<\|\|\>|w-<wide|w|~><rsub|\<theta\>>|\<\|\|\>><rsub|X>\<leqslant\>2*\<eta\>/3.|\<star\>>

      With a Taylor expansion we see:

      <\equation*>
        <wide|\<cal-I\>|~><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|w|)>=<wide|\<cal-I\>|~><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|<wide|w|~><rsub|\<theta\>>|)>+<wide*|D<wide|\<cal-I\>|~><rsup|\<theta\>><rsub|vK><around*|(|<wide|w|~><rsub|\<theta\>>|)>
        <around*|[|w-<wide|w|~><rsub|\<theta\>>|]>|\<wide-squnderbrace\>><rsub|=\<space\>0>+<frac|1|2>*D<rsup|2><wide|\<cal-I\>|~><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|z|)>\<space\><around*|[|w-<wide|w|~><rsub|\<theta\>>,w-<wide|w|~><rsub|\<theta\>>|]>,
      </equation*>

      where <math|z\<in\><around*|{|\<alpha\>*w+<around*|(|1-\<alpha\>|)>*<wide|w|~><rsub|\<theta\>>:\<alpha\>\<in\><around*|[|0,1|]>|}>>.
      Notice that this segment is in the <math|\<eta\>>-ball around
      <math|<wide|w|~><rsub|\<theta\>>> since
      <math|<around*|\<\|\|\>|z-<wide|w|~><rsub|\<theta\>>|\<\|\|\>><rsub|X>\<leqslant\><around*|\<\|\|\>|z-<wide|w|~><rsub|\<theta\>>|\<\|\|\>><rsub|X>+<around*|\<\|\|\>|<wide|w|~><rsub|\<theta\>>-<wide|w|~><rsub|0>|\<\|\|\>><rsub|X>\<leqslant\><around*|\<\|\|\>|w-<wide|w|~><rsub|\<theta\>>|\<\|\|\>><rsub|X>+\<eta\>/3\<leqslant\>\<eta\>>,
      and consequently <math|D<rsup|2><wide|\<cal-I\>|~><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|z|)>\<geqslant\>c<rsub|0>/2>.

      <big-figure|<with|gr-mode|<tuple|group-edit|props>|gr-frame|<tuple|scale|1cm|<tuple|0.460002gw|0.669985gh>>|gr-geometry|<tuple|geometry|0.632605par|0.441778par|center>|gr-grid|<tuple|empty>|gr-grid-old|<tuple|cartesian|<point|0|0>|1>|gr-edit-grid-aspect|<tuple|<tuple|axes|none>|<tuple|1|none>|<tuple|10|none>>|gr-edit-grid|<tuple|empty>|gr-edit-grid-old|<tuple|cartesian|<point|0|0>|1>|gr-fill-color|orange|gr-opacity|30%|gr-line-width|0.5ln|<graphics||<with|opacity|30%|fill-color|pastel
      yellow|line-width|0.5ln|<carc|<point|-3.5|-0.6>|<point|-0.5|-3.4>|<point|2.5|-0.6>>>|<with|opacity|30%|fill-color|orange|line-width|0.5ln|<carc|<point|0|1>|<point|1.0|0.0>|<point|0.0|-1.0>>>|<point|0|0>|<point|-0.5|-0.6>|<with|dash-style|10|<carc|<point|0|-4>|<point|-4.0|0.0>|<point|0.0|4.0>>>|<point|-0.2|-3>|<with|dash-style|10|line-width|0.5ln|<line|<point|0|0>|<point|3.82323731858297|1.17594915102419>>>|<with|dash-style|10|line-width|0.5ln|<line|<point|-0.5|-0.6>|<point|-3.28454075805271|-1.52830460091433>>>|<with|dash-style|10|line-width|0.5ln|<line|<point|0|0>|<point|-0.771000667087247|0.636834335876308>>>|<with|line-width|0.5ln|<line|<point|-0.5|-0.6>|<point|-0.2|-3.0>>>|<math-at|\<eta\>|<point|2.73555|1.18643>>|<math-at|<frac|2|3>*\<eta\>|<point|-3.09975081227676|-1.09402692485778>>|<math-at|<frac|\<eta\>|3>|<point|-0.327423997878026|0.49334906085461>>|<math-at|<wide|w|~><rsub|0>|<point|0.123710584191031|-0.313880474401376>>|<math-at|<wide|w|~><rsub|\<theta\>>|<point|-0.841645917184813|-0.289158665550999>>|<math-at|w|<point|-0.752216114155312|-3.01676881994973>>|<math-at|\<leqslant\>\<eta\>|<point|-0.260352186016669|-2.10011718878158>>>>|Minimizers
      <math|<wide|w|~><rsub|\<theta\>>> in the
      <move|<with|gr-mode|<tuple|group-edit|props>|gr-frame|<tuple|scale|1cm|<tuple|0tmpt|0tmpt>>|gr-geometry|<tuple|geometry|0.0200069par|0.0200058par|center>|gr-fill-color|orange|gr-opacity|30%|gr-grid|<tuple|empty>|gr-grid-old|<tuple|cartesian|<point|0|0>|1>|gr-edit-grid-aspect|<tuple|<tuple|axes|none>|<tuple|1|none>|<tuple|10|none>>|gr-edit-grid|<tuple|empty>|gr-edit-grid-old|<tuple|cartesian|<point|0|0>|1>|<graphics||<with|opacity|30%|fill-color|orange|<line|<point|0|0>|<point|0.0|0.3>|<point|0.3|0.3>|<point|0.3|0.0>|<point|0.0|0.0>>>>>||0.5ex>
      region are minimal at least in the <move|<with|gr-mode|<tuple|edit|line>|gr-frame|<tuple|scale|1cm|<tuple|0.0199981gw|0.0100303gh>>|gr-geometry|<tuple|geometry|0.0200069par|0.0266722par|center>|gr-fill-color|pastel
      yellow|gr-opacity|30%|gr-grid|<tuple|empty>|gr-grid-old|<tuple|cartesian|<point|0|0>|1>|gr-edit-grid-aspect|<tuple|<tuple|axes|none>|<tuple|1|none>|<tuple|10|none>>|gr-edit-grid|<tuple|empty>|gr-edit-grid-old|<tuple|cartesian|<point|0|0>|1>|<graphics||<with|opacity|30%|fill-color|pastel
      yellow|<line|<point|0|0>|<point|0.0|0.3>|<point|0.3|0.3>|<point|0.3|0.0>|<point|0.0|0.0>>>>>||1ex>
      region.>

      Substituting in the Taylor expansion above we obtain

      <\equation*>
        <wide|\<cal-I\>|~><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|w|)>\<geqslant\><wide|\<cal-I\>|~><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|<wide|w|~><rsub|\<theta\>>|)>+<frac|c<rsub|0>|4>*<around*|\<\|\|\>|w-<wide|w|~><rsub|\<theta\>>|\<\|\|\>><rsub|X><rsup|2>\<gtr\><wide|\<cal-I\>|~><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|<wide|w|~><rsub|\<theta\>>|)>,
      </equation*>

      as desired. In terms of the original energy
      <math|\<cal-I\><rsup|\<theta\>><rsub|v\<nospace\>K>>, this means:

      <\equation*>
        \<cal-I\><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|u<rsub|0>+<tfrac|u|\<theta\>>,v|)>\<gtr\>\<cal-I\><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|u<rsub|0>+<tfrac|<wide|u|~><rsub|\<theta\>>|\<theta\>>,<wide|v|~><rsub|\<theta\>>|)>=:\<cal-I\><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|u<rsub|\<theta\>>,v<rsub|\<theta\>>|)>,
      </equation*>

      where we know that <math|w<rsub|\<theta\>>=<around*|(|u<rsub|\<theta\>>,v<rsub|\<theta\>>|)>\<assign\><around*|(|u<rsub|0>+<tfrac|<wide|u|~><rsub|\<theta\>>|\<theta\>>,<wide|v|~><rsub|\<theta\>>|)>>
      is a minimiser of <math|\<cal-I\><rsup|\<theta\>><rsub|v\<nospace\>K>>
      because <math|<wide|w|~><rsub|\<theta\>>=<around*|(|<wide|u|~><rsub|\<theta\>>,<wide|v|~><rsub|\<theta\>>|)>=<around*|(|\<theta\>*<around*|(|u<rsub|\<theta\>>-u<rsub|0>|)>,v<rsub|0>|)>>
      is a minimiser of <math|<wide|\<cal-I\>|~><rsup|\<theta\>><rsub|v\<nospace\>K>>.
      Recalling that <math|<wide|w|~><rsub|0>=<around*|(|0,v<rsub|0>|)>>, we
      can rewrite condition <eqref|eq:thm:loc-min-are-glob:1> for the
      minimiser in terms of <math|<around*|(|u<rsub|\<theta\>>,v<rsub|\<theta\>>|)>>
      as

      <\equation*>
        <around*|\<\|\|\>|<around*|(|\<theta\>*<around*|(|u<rsub|\<theta\>>-u<rsub|0>|)>,v<rsub|\<theta\>>-v<rsub|0>|)>|\<\|\|\>><rsub|X>\<leqslant\><frac|\<eta\>|3>,
      </equation*>

      which is fulfilled in particular whenever

      <equation-lab|<label|eq:thm:loc-min-are-glob:3>\<theta\><around*|\<\|\|\>|u<rsub|\<theta\>>-u<rsub|0>|\<\|\|\>><rsub|1,2>\<leqslant\><frac|1|4>*<frac|\<eta\>|3><text|
      \ and \ ><around*|\<\|\|\>|v<rsub|\<theta\>>-v<rsub|0>|\<\|\|\>><rsub|2,2>\<leqslant\><frac|1|4>*<frac|\<eta\>|3>.|\<ddagger\>>

      Let <math|w=<around*|(|u,v|)>\<in\>X> be such that

      <\equation*>
        <around*|\<\|\|\>|w-<wide|w|~><rsub|0>|\<\|\|\>><rsub|X>\<leqslant\><frac|\<eta\>|<sqrt|6>>,
      </equation*>

      then, using <eqref|eq:thm:loc-min-are-glob:3>, we have that <math|w>
      fulfills condition <eqref|eq:thm:loc-min-are-glob:2>:

      <\eqnarray*>
        <tformat|<table|<row|<cell|<around*|\<\|\|\>|w-<wide|w|~><rsub|\<theta\>>|\<\|\|\>><rsup|2><rsub|X>>|<cell|=>|<cell|<around*|\<\|\|\>|<around*|(|u-\<theta\>*<around*|(|u<rsub|\<theta\>>-u<rsub|0>|)>,v-v<rsub|\<theta\>>|)>|\<\|\|\>><rsub|X><rsup|2>>>|<row|<cell|>|<cell|\<leqslant\>>|<cell|2*<around*|(|<around*|\<\|\|\>|u|\<\|\|\>><rsub|1,2><rsup|2>+\<theta\><rsup|2>*<around*|\<\|\|\>|u<rsub|\<theta\>>-u<rsub|0>|\<\|\|\>><rsub|1,2><rsup|2>|\<nobracket\>>>>|<row|<cell|>|<cell|>|<cell|<around*|\<nobracket\>|<space|1em>+<around*|\<\|\|\>|v-v<rsub|0>|\<\|\|\>><rsub|2,2><rsup|2>+<around*|\<\|\|\>|v<rsub|0>-v<rsub|\<theta\>>|\<\|\|\>><rsub|2,2><rsup|2>|)>>>|<row|<cell|>|<cell|\<leqslant\>>|<cell|2*<around*|(|<around*|\<\|\|\>|u|\<\|\|\>><rsub|1,2><rsup|2>+<around*|\<\|\|\>|v-v<rsub|0>|\<\|\|\>><rsup|2><rsub|2,2>|)>+<frac|\<eta\><rsup|2>|9>>>|<row|<cell|>|<cell|\<leqslant\>>|<cell|<frac|\<eta\><rsup|2>|3>+<frac|\<eta\><rsup|2>|9>\<leqslant\><frac|4*\<eta\><rsup|2>|9>.>>>>
      </eqnarray*>
    </step>

    <\step|Estimates far away from <math|<wide|w|~><rsub|\<theta\>>>>
      Consider now any <math|w\<in\>X> with

      <\equation*>
        <around*|\<\|\|\>|w-<wide|w|~><rsub|\<theta\>>|\<\|\|\>><rsub|X>\<gtr\>2*\<eta\>/3,
      </equation*>

      which in particular means that <math|<around*|\<\|\|\>|w-<wide|w|~><rsub|0>|\<\|\|\>><rsub|X>\<gtr\>\<eta\>/3>,
      so we can consider two cases:

      <no-indent><with|font-shape|italic|Case 1:
      <math|<around*|\<\|\|\>|v-v<rsub|0>|\<\|\|\>><rsub|2>\<geqslant\>\<eta\>/3>:>
      We discard the first term in the energy, recall that
      <math|v<rsub|0><around*|(|x|)>=<frac|1|2>*<around*|\||x|\|><rsup|2>+c<rsub|0>>
      and use the lower bound for <math|Q<rsub|2>> in <eqref|eq:bounds-Q2>
      and Poincar�'s inequality <eqref|eq:Poincar�-convex>:

      <\equation*>
        <wide|\<cal-I\>|~><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|w|)>\<geqslant\><frac|1|24>*<around*|\<langle\>|\<nabla\><rsup|2>v-I|\<rangle\>>\<geqslant\><frac|m|24>*<around*|\<\|\|\>|\<nabla\><rsup|2><around*|(|v-v<rsub|0>|)>|\<\|\|\>><rsub|0,2><rsup|2>\<geqslant\>C<around*|(|Q<rsub|2>,\<omega\>|)>*\<eta\><rsup|2>.
      </equation*>

      To compare this with the energy at <math|<wide|w|~><rsub|0>> we add and
      subtract <math|<wide|\<cal-I\>|~><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|<wide|w|~><rsub|0>|)>=<frac|\<theta\>|2>*<around|\<langle\>|<value|grs>
      u<rsub|0>+<tfrac|1|2>*\<nabla\>v<rsub|0>\<otimes\>\<nabla\>v<rsub|0>|\<rangle\>>=C<around*|(|Q<rsub|2>,\<omega\>|)>>:

      <\eqnarray*>
        <tformat|<table|<row|<cell|<wide|\<cal-I\>|~><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|w|)>>|<cell|\<geqslant\>>|<cell|<wide|\<cal-I\>|~><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|<wide|w|~><rsub|0>|)>+C<around*|(|Q<rsub|2>,\<omega\>|)>*<frac|\<eta\><rsup|2>|9>-<frac|\<theta\>|2>*<around|\<langle\>|<value|grs>
        u<rsub|0>+<tfrac|1|2>*\<nabla\>v<rsub|0>\<otimes\>\<nabla\>v<rsub|0>|\<rangle\>>>>|<row|<cell|>|<cell|\<gtr\>>|<cell|<wide|\<cal-I\>|~><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|<wide|w|~><rsub|0>|)>,<htab|5mm><text|for
        >\<theta\><text| small enough,><htab|5mm>>>|<row|<cell|>|<cell|\<geqslant\>>|<cell|<wide|\<cal-I\>|~><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|<wide|w|~><rsub|\<theta\>>|)>,>>>>
      </eqnarray*>

      where the last line is due to the fact that
      <math|<wide|w|~><rsub|\<theta\>>> minimises
      <math|<wide|\<cal-I\>|~><rsup|\<theta\>><rsub|v\<nospace\>K>> over the
      ball <math|B<rsub|<frac|2|3>*\<eta\>><around*|(|<wide|w|~><rsub|\<theta\>>|)>>.

      <no-indent><with|font-shape|italic|Case 2:
      <math|<around*|\<\|\|\>|v-v<rsub|0>|\<\|\|\>><rsub|2,2>\<less\>\<eta\>/3>:>
      In this situation we must have

      <\equation*>
        <around*|\<\|\|\>|u|\<\|\|\>><rsub|1,2><rsup|2>\<gtr\>\<eta\><rsup|2>/9-<around*|\<\|\|\>|v-v<rsub|0>|\<\|\|\>><rsup|2><rsub|2,2>\<geqslant\>C<around*|(|\<eta\>|)>\<gtr\>0.
      </equation*>

      We can now estimate the energy for <math|w> as follows:

      <\eqnarray*>
        <tformat|<table|<row|<cell|<wide|\<cal-I\>|~><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|w|)>>|<cell|=>|<cell|<frac|\<theta\>|2>*<around|\<langle\>|<value|grs>
        u<rsub|0>+<tfrac|1|\<theta\>>*<value|grs>
        u+<tfrac|1|2>*\<nabla\>v\<otimes\>\<nabla\>v|\<rangle\>>+<frac|1|24>*<around*|\<langle\>|\<nabla\><rsup|2>v-I|\<rangle\>>>>|<row|<cell|>|<cell|=>|<cell|<frac|1|2*\<theta\>>*<around*|\<langle\>|<value|grs>
        u|\<rangle\>>+<frac|\<theta\>|2>*<around|\<langle\>|<value|grs>
        u<rsub|0>+<tfrac|1|2>*\<nabla\>v\<otimes\>\<nabla\>v|\<rangle\>>>>|<row|<cell|>|<cell|>|<cell|<space|1em>+<around|\<langle\>|<value|grs>
        u,<value|grs> u<rsub|0>+<tfrac|1|2>*\<nabla\>v\<otimes\>\<nabla\>v|\<rangle\>>+<wide*|<frac|1|24>*<around*|\<langle\>|\<nabla\><rsup|2>v-I|\<rangle\>>|\<wide-squnderbrace\>><rsub|\<geqslant\>
        0>>>|<row|<cell|>|<cell|\<geqslant\>>|<cell|<around*|(|<frac|1|2*\<theta\>>-\<varepsilon\>|)>*<around*|\<langle\>|<value|grs>
        u|\<rangle\>>+<around*|(|<frac|\<theta\>|2>-<frac|1|4*\<varepsilon\>>|)>*<around|\<langle\>|<value|grs>
        u<rsub|0>+<tfrac|1|2>*\<nabla\>v\<otimes\>\<nabla\>v|\<rangle\>>>>|<row|<cell|>|<cell|=>|<cell|<frac|1|4*\<theta\>>*<around*|\<langle\>|<value|grs>
        u|\<rangle\>>-<frac|\<theta\>|2>*<around|\<langle\>|<value|grs>
        u<rsub|0>+<tfrac|1|2>*\<nabla\>v\<otimes\>\<nabla\>v|\<rangle\>>,>>>>
      </eqnarray*>

      where we chose <math|\<varepsilon\>\<assign\><frac|1|4*\<theta\>>>. The
      second term may be estimated once again by a combination of Cauchy's
      inequality, the bounds <eqref|eq:bounds-Q2> for <math|Q<rsub|2>>,
      Sobolev's embedding <math|W<rsup|1,2><around*|(|\<omega\>|)>\<hookrightarrow\>L<rsup|4><around*|(|\<omega\>|)>>
      and Poincar�'s inequality <eqref|eq:Poincar�-convex>:

      <\eqnarray*>
        <tformat|<table|<row|<cell|<around|\<langle\>|<value|grs>
        u<rsub|0>+<tfrac|1|2>*\<nabla\>v\<otimes\>\<nabla\>v|\<rangle\>>>|<cell|\<leqslant\>>|<cell|<tfrac|1|2>*<around*|\<langle\>|<value|grs>
        u<rsub|0>|\<rangle\>>+<tfrac|1|4>*<around*|\<langle\>|\<nabla\>v\<otimes\>\<nabla\>v|\<rangle\>>>>|<row|<cell|>|<cell|\<leqslant\>>|<cell|C<around*|(|Q<rsub|2>|)>*<around*|(|<around*|\<\|\|\>|<value|grs>
        u<rsub|0>|\<\|\|\>><rsub|1,2><rsup|2>+<around*|\<\|\|\>|\<nabla\>v|\<\|\|\>><rsub|0,4><rsup|2>|)>>>|<row|<cell|>|<cell|\<leqslant\>>|<cell|C<around*|(|Q<rsub|2>,\<omega\>|)>*<around*|(|<around*|\<\|\|\>|<value|grs>
        u<rsub|0>|\<\|\|\>><rsub|1,2><rsup|2>+<around*|\<\|\|\>|v|\<\|\|\>><rsub|2,2><rsup|2>|)>>>|<row|<cell|>|<cell|\<leqslant\>>|<cell|C<around*|(|Q<rsub|2>,\<omega\>|)>*<around*|(|<around*|\<\|\|\>|v-v<rsub|0>|\<\|\|\>><rsub|2,2><rsup|2>+<around*|\<\|\|\>|v<rsub|0>|\<\|\|\>><rsub|2,2><rsup|2>|)>>>|<row|<cell|>|<cell|\<leqslant\>>|<cell|C<around*|(|Q<rsub|2>,\<omega\>|)>*\<eta\><rsup|2>/9.>>>>
      </eqnarray*>

      Now plug this back into the previous estimate and insert
      <math|<wide|\<cal-I\>|~><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|<wide|w|~><rsub|0>|)>=<frac|\<theta\>|2>*<around|\<langle\>|<value|grs>
      u<rsub|0>+<tfrac|1|2>*\<nabla\>v<rsub|0>\<otimes\>\<nabla\>v<rsub|0>|\<rangle\>>=\<theta\>*C<around*|(|Q<rsub|2>,\<omega\>|)>>:

      <\eqnarray*>
        <tformat|<table|<row|<cell|<wide|\<cal-I\>|~><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|w|)>>|<cell|\<geqslant\>>|<cell|<frac|1|4*\<theta\>>*<around*|\<langle\>|<value|grs>
        u|\<rangle\>>-<frac|\<theta\>|2>*C<around*|(|Q<rsub|2>,\<omega\>|)>*\<eta\><rsup|2>/9>>|<row|<cell|>|<cell|\<geqslant\>>|<cell|C<around*|(|Q<rsub|2>,\<omega\>|)>*<around*|(|<tfrac|1|\<theta\>>*<around*|\<\|\|\>|u|\<\|\|\>><rsub|1,2><rsup|2>-\<theta\>*\<eta\><rsup|2>|)>>>|<row|<cell|>|<cell|=>|<cell|<wide|\<cal-I\>|~><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|<wide|w|~><rsub|0>|)>+C<around*|(|Q<rsub|2>,\<omega\>|)>*<around*|(|<tfrac|1|\<theta\>>*<around*|\<\|\|\>|u|\<\|\|\>><rsub|1,2><rsup|2>-\<theta\>*\<eta\><rsup|2>|)>-\<theta\>*C<around*|(|Q<rsub|2>,\<omega\>|)>>>|<row|<cell|>|<cell|\<geqslant\>>|<cell|<wide|\<cal-I\>|~><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|<wide|w|~><rsub|0>|)>+C<around*|(|Q<rsub|2>,\<omega\>|)>*<around*|(|<tfrac|1|\<theta\>>*<around*|\<\|\|\>|u|\<\|\|\>><rsub|1,2><rsup|2>-\<theta\>*<around*|(|\<eta\><rsup|2>+1|)>|)>>>|<row|<cell|>|<cell|\<gtr\>>|<cell|<wide|\<cal-I\>|~><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|<wide|w|~><rsub|0>|)>,<htab|5mm><text|for
        >\<theta\><text| small enough>,<htab|5mm>>>|<row|<cell|>|<cell|\<geqslant\>>|<cell|<wide|\<cal-I\>|~><rsup|\<theta\>><rsub|v\<nospace\>K><around*|(|<wide|w|~><rsub|\<theta\>>|)>.>>>>
      </eqnarray*>

      As above, the last line holds because <math|<wide|w|~><rsub|\<theta\>>>
      minimises <math|<wide|\<cal-I\>|~><rsup|\<theta\>><rsub|v\<nospace\>K>>
      in a <math|<frac|2|3>*\<eta\>>-neighbourhood of itself.
    </step>
  </proof>

  <chapter|Discretisation of the interpolating theory><label|chap:numerics>

  Our goal in this chapter is to study the qualitative behaviour of
  minimisers in the interpolating regime <math|\<alpha\>=3> for an isotropic
  energy density which is homogeneous along the out-of-plane component (see
  Section <reference|sec:linear-misfit-interpolating>). We experimentally
  evaluate the conjectured existence of a critical value
  <math|\<theta\><rsub|c>\<gtr\>0> for which the symmetry of minimisers is
  \Pstrongly\Q broken. We will not provide a full theoretical analysis, but
  instead adduce some empirical evidence to support the claim. To this end,
  we develop a simple numerical method to approximate minimisers and prove
  <math|\<Gamma\>>-convergence to the continuous problem.

  As can only be expected from a topic originating in structural mechanics,
  numerical methods for plate models are a vast field with a long history and
  as such a comprehensive review falls well beyond the scope of this thesis.
  However, it can be said that a significant swathe of finite element
  approaches focus on the Euler-Lagrange equations. For von K�rm�n-like
  theories like our interpolating regime, these are transformed into an
  equivalent form in terms of the <em|Airy stress function>
  <cite-detail|howell_applied_2008|�2.6.2>. The resulting system of equations
  is of fourth order and can be solved with conforming <math|C<rsup|1>>
  elements like Argyris or specifically taylored ones. To avoid the higher
  number of degrees of freedom, non-conforming methods can be
  used,<\footnote>
    See <cite|mallik_conforming_2016|mallik_nonconforming_2016> for
    particular instances of a conforming and a non-conforming method
    respectively, as well as reviews of recent literature.
  </footnote> but a poor choice of finite elements can suffer from
  <em|locking>, as briefly described in Section
  <reference|sec:fem-common-issues>. Some successful classical methods employ
  <math|C<rsup|0>> Discrete Kirchhoff triangles (DKT), which we describe and
  apply to simpler models in Appendix <reference|app:classical-models>, but
  it is also possible to employ standard Lagrange elements with penalty
  methods <cite|brenner_interior_2017>, as we will do.

  A recent line of work, upon which we heavily build in this chapter, is that
  of <cite|bartels_approximation_2013|bartels_numerical_2016>, where the
  author develops discrete gradient flows for the direct computation of
  (local) minimisers of non-linear Kirchhoff and von K�rm�n models.
  <math|\<Gamma\>>-convergence and compactness results are also proved
  showing the convergence of the discrete energies to the continuous ones, as
  well as their respective minimisers.<\footnote>
    For a concise introduction to <math|\<Gamma\>>-convergence for Galerkin
    discretisations and quadrature approximations of energy functionals, see
    <cite|ortner_gamma_2004>.
  </footnote> Crucially, these papers use DKTs for the discretisation of the
  out-of-plane displacements, allowing for a representation of derivatives at
  nodes in the mesh which is decoupled from function values. This enables
  e.g. the imposition of an isometry constraint for the non-linear Kirchhoff
  model, but also the computation of a discrete gradient
  <math|\<nabla\><rsub|\<varepsilon\>>> projecting the true gradient
  <math|\<nabla\>v<rsub|\<varepsilon\>>> of a discrete function
  <math|v<rsub|\<varepsilon\>>> into a standard piecewise <math|P<rsub|2>>
  space. The operator <math|\<nabla\><rsub|\<varepsilon\>>> has good
  interpolation properties circumventing the lack of <math|C<rsup|1>>
  smoothness of DKTs which would otherwise make them unsuitable to
  approximate solutions in <math|H<rsup|2>>.<\footnote>
    As an illustration of these ideas, in Appendix
    <reference|app:classical-models> we describe our implementation of a pure
    bending model (Kirchhoff, without constraints) using both Hermite and DKT
    elements developed for <name|FEniCS>. See also our online code repository
    <todo|<inactive|<cite|>>> for a preliminary implementation of
    <cite|bartels_approximation_2013>.
  </footnote> We refer to the book <cite|bartels_numerical_2015> for a
  systematic and mostly self-contained introduction to these methods.

  <section|Discretisation>

  We wish to investigate minimal energy configurations of the following
  functional, derived in Section <reference|sec:linear-misfit-interpolating>:

  <\equation*>
    \<cal-I\><rsup|\<theta\>><rsub|vK><around*|(|u,v|)>=<frac|\<theta\>|2><big|int><rsub|\<omega\>>Q<rsub|2><around*|(|<grs>u+<tfrac|1|2>*\<nabla\>v\<otimes\>\<nabla\>v|)>*\<mathd\>x+<frac|1|24>*<big|int><rsub|\<omega\>>Q<rsub|2><around*|(|\<nabla\><rsup|2>v-B|)>*\<mathd\>x,
  </equation*>

  where <math|<around*|(|u,v|)>\<in\>W<rsup|1,2><around*|(|\<omega\>;\<bbb-R\><rsup|2>|)>\<times\>W<rsup|2,2><around*|(|\<omega\>;\<bbb-R\><rsup|2>|)>>
  and <math|B\<in\>\<bbb-R\><rsup|2\<times\>2><rsub|sym>> is constant. We
  implement gradient descent in a non-conforming method using
  <math|C<rsup|0>> linear Lagrange elements.<\footnote>
    Alas, despite significant advances in the integration of DKT elements
    into the <name|FEniCS> framework (cf. Section <reference|sec:dkts> and
    our code repositories <todo|<inactive|<cite|>>>), we were not able to
    implement in time a functioning version of the decoupled gradient flow in
    <cite|bartels_numerical_2016> adapted to
    <math|\<cal-I\><rsup|\<theta\>><rsub|vK>>.
  </footnote> The first step is to transform the problem into one of
  constrained minimisation:

  <\problem>
    <label|prob:cont-constrained-vk>Find minimisers of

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
  to obtain a truly conforming discretisation, we add a penalty term
  <math|\<mu\><rsub|\<varepsilon\>>*<around*|\<\|\|\>|curl
  z<rsub|\<varepsilon\>>|\<\|\|\>><rsup|2>> to ensure that the solutions
  <math|z<rsub|\<varepsilon\>>> are close to gradients.

  Assume from now on that <math|\<omega\>> is a polygonal domain. For fixed
  <math|\<varepsilon\>\<gtr\>0>, introduce a <dfn|quasi-uniform>
  triangulation <math|\<cal-T\><rsub|\<varepsilon\>>> of <math|\<omega\>>
  with triangles <math|T> of uniformly bounded diameter
  \ <math|c<rsup|-1>*\<varepsilon\>\<leqslant\>\<varepsilon\><rsub|T>\<leqslant\>c*\<varepsilon\>>
  for some <math|c\<gtr\>0> and all <math|\<varepsilon\>\<gtr\>0> and
  <math|T\<in\>\<cal-T\><rsub|\<varepsilon\>>>.<\footnote>
    \ Note that this does not allow for arbitrary local refinements or
    <dfn|grading> (a different scaling of simplices along different
    directions as <math|\<varepsilon\>\<rightarrow\>0>), but the fact that
    this is not optimal is not of concern here.
  </footnote> Such a mesh is in particular said to be, in virtue of the
  uniform upper bound, <dfn|shape-regular>. We denote by
  <math|\<cal-N\><rsub|\<varepsilon\>>> the set of all nodes of the
  triangulation. The goal is to solve:

  <\problem>
    <label|prob:discrete-vk>Compute minimisers for the discrete energy

    <\eqnarray*>
      <tformat|<table|<row|<cell|J<rsup|\<theta\>><rsub|\<varepsilon\>><around*|(|u<rsub|\<varepsilon\>>,z<rsub|\<varepsilon\>>|)>>|<cell|=>|<cell|<frac|\<theta\>|2><big|int><rsub|\<omega\>>Q<rsup|\<varepsilon\>><rsub|2><around*|(|<grs>u<rsub|\<varepsilon\>>+<tfrac|1|2>*z<rsub|\<varepsilon\>>\<otimes\>z<rsub|\<varepsilon\>>|)>*\<mathd\>x+<frac|1|24>*<big|int><rsub|\<omega\>>Q<rsub|2><around*|(|\<nabla\>z<rsub|\<varepsilon\>>-B|)>*\<mathd\>x>>|<row|<cell|>|<cell|>|<cell|<application-space|1em>+\<mu\><rsub|\<varepsilon\>>*<big|int><rsub|\<omega\>><around*|\||curl
      z<rsub|\<varepsilon\>>|\|><rsup|2>*\<mathd\>x,<eq-number><label|eq:discrete-vk-curl-energy>>>>>
    </eqnarray*>

    defined for <math|u<rsub|\<varepsilon\>>,z<rsub|\<varepsilon\>>\<in\>V<rsub|\<varepsilon\>>\<times\>V<rsub|\<varepsilon\>>>,
    with

    <\equation*>
      V<rsub|\<varepsilon\>>\<assign\><around*|{|v<rsub|\<varepsilon\>>\<in\>C<around*|(|<wide|\<omega\>|\<wide-bar\>>;\<bbb-R\><rsup|2>|)>:v<rsub|\<varepsilon\>\|T>\<in\>P<rsub|1><around*|(|T|)><rsup|2><text|
      for all >T\<in\>\<cal-T\><rsub|\<varepsilon\>>|}>.
    </equation*>
  </problem>

  <math|V<rsub|\<varepsilon\>>> is the standard continuous Lagrange
  <math|P<rsub|1>> finite element space <math|\<cal-S\><rsup|1><around*|(|\<cal-T\><rsub|\<varepsilon\>>|)>>
  in two dimensions.<\footnote>
    Because functions in this space are Lipschitz over each compact triangle,
    they are globally Lipschitz and <math|V<rsub|\<varepsilon\>>\<subset\>W<rsup|1,2><around*|(|\<omega\>;\<bbb-R\><rsup|2>|)>>.
    However <math|V<rsub|\<varepsilon\>>\<nsubset\>Z> of Problem
    <reference|prob:cont-constrained-vk> since we do not impose any
    constraints, so the method will not be conforming.
  </footnote> Quadrature rules will be chosen to be exact for this polynomial
  degree and the integrands interpolated for this to apply by means of the
  <dfn|interpolated quadratic form>

  <\equation*>
    Q<rsup|\<varepsilon\>><rsub|2><around*|(|F|)>=<wide|I|^><rsub|\<varepsilon\>><around*|(|Q<rsub|2><around*|(|F|)>|)>,
  </equation*>

  defined (with a slight abuse of notation) component-wise using the
  <dfn|Cl�ment interpolant> <math|<wide|I|^><rsub|\<varepsilon\>>:L<rsup|1><around*|(|\<omega\>|)>\<rightarrow\>V<rsub|\<varepsilon\>>>:
  For each vertex <math|z\<in\>\<cal-N\><rsub|\<varepsilon\>>> define
  <math|\<omega\><rsub|z>> to be the union of all cells having <math|z> as a
  vertex and <math|\<pi\><rsub|z>> the local <math|L<rsup|2>> projection
  operator <math|L<rsup|1><around*|(|\<omega\><rsub|z>|)>\<rightarrow\>P<rsub|1><around*|(|\<omega\><rsub|z>|)>>,
  i.e. for <math|v\<in\>L<rsup|1><around*|(|\<omega\><rsub|z>|)>> it computes
  the the solution of <math|<around*|(|\<pi\><rsub|z><around*|(|v|)>-v,q|)><rsub|0,2>=0>
  for every <math|q\<in\>P<rsub|1><around*|(|\<omega\><rsub|z>|)>>. Define
  then

  <\equation>
    <label|eq:nodal-interpolant><wide|I|^><rsub|\<varepsilon\>><around*|(|v|)>=<big|sum><rsub|z\<in\>\<cal-N\><rsub|\<varepsilon\>>>\<pi\><rsub|z><around*|(|v|)><around*|(|z|)>*\<varphi\><rsub|z>,
  </equation>

  where <math|\<varphi\><rsub|z>> is the nodal basis function at node
  <math|z\<in\>\<cal-N\><rsub|\<varepsilon\>>>.<\footnote>
    Note that we cannot simply use the standard nodal interpolant because the
    integrands are not necessarily continuous after taking gradients. An
    alternative would be to replace <math|V<rsub|\<varepsilon\>>> by a
    discontinuous <math|P<rsub|1>> space where nodal interpolation is
    possible, but we still would not be able to apply a standard
    interpolation estimate which requires higher regularity.
  </footnote>

  In order to control the error incurred by the interpolation, one uses the
  following standard estimates:

  <\lemma>
    <dueto|Cl�m�nt interpolation>Assume the mesh
    <math|\<cal-T\><rsub|\<varepsilon\>>> is quasi-uniform and let
    <math|<wide|I|^><rsub|\<varepsilon\>>> be the Cl�m�nt interpolant
    <eqref|eq:nodal-interpolant>. For any
    <math|v\<in\>W<rsup|k,p><around*|(|\<omega\>|)>>,
    <math|1\<leqslant\>p\<leqslant\>\<infty\>> and
    <math|0\<leqslant\>l\<leqslant\>k\<leqslant\>2> one has

    <\equation*>
      <around|\<\|\|\>|D<rsup|l>*<around|(|v-<wide|I|^><rsub|\<varepsilon\>><around|(|v|)>|)>|\<\|\|\>><rsub|0,p>\<leqslant\>C*\<varepsilon\><rsup|k-l>*<around|\<\|\|\>|D<rsup|k>*v|\<\|\|\>><rsub|0,p>.
    </equation*>
  </lemma>

  <\proof>
    <inactive|<cite|>>
  </proof>

  <\remark>
    <dueto|Scaling of the constants>The penalty
    <math|\<mu\><rsub|\<varepsilon\>>=\<mu\><around*|(|\<varepsilon\>|)>>
    needs to explode as <math|\<varepsilon\>\<rightarrow\>0> in order for the
    functionals to <math|\<Gamma\>>-converge (Theorem
    <reference|thm:discrete-vk-gamma-convergence>). However, large penalties
    negatively affect the condition number of the system, so that an adequate
    choice for <math|\<mu\><rsub|\<varepsilon\>>>, dependent on the mesh size
    <math|\<varepsilon\>>, is required <cite-detail|grossmann_numerical_2007|p.416>.
    We have not explictly investigated how this requirement interacts with
    the <math|\<Gamma\>>-convergence of the functionals, but in our proof we
    require only that <math|\<mu\><rsub|\<varepsilon\>>\<rightarrow\>\<infty\>>
    not faster than <math|\<varepsilon\><rsup|-2>>.<\footnote>
      <todo|Additionally, it is known that the condition number of elliptic
      problems grows as <math|\<varepsilon\><rsup|-2>>. Our problem is 4th
      order, then conjecture: <math|\<varepsilon\><rsup|-2>> scaling won't
      kill the condition number.>
    </footnote>

    Analogously, large values of the Lam� constants have a similar effect and
    therefore hinder convergence, so one needs to scale them to the order of
    the problem. Finally, the method is sensitive to the magnitude of the
    parameter <math|\<theta\>>, which one needs to keep in a range in
    accordance with the rest of the constants. It is also not clear what
    represents a \Plarge\Q value of <math|\<theta\>> for the purposes of the
    investigation. <todo|However, a heuristic analysis of the order of
    magnitude of the energy can provide some insight>
  </remark>

  <\remark>
    <dueto|Automatic fulfilment of the constraint>Experiments seemed to
    indicate that under some circumstances, in particular not too
    unfavourable initialisations, one can set <math|\<mu\>=0> and still
    obtain minimisers with vanishing <math|curl>. However, when
    <math|\<theta\>> is increased and approaches the (conjectured) critical
    value, long energy plateaus are traversed after which large, markedly non
    physical deformations take place. Because the constraint is part of the
    discretisation, we did not further investigate this phenomenon.
  </remark>

  <section|<math|\<Gamma\>>-convergence of the discrete energies>

  The first step in the proof that <math|J<rsup|\<theta\>><rsub|\<varepsilon\>><above|\<rightarrow\>|\<Gamma\>>J<rsup|\<theta\>>>
  is dispensing with the interpolation operators for numerical integration:
  due to the good properties of <math|<wide|I|^><rsub|\<varepsilon\>>>, we
  can assume that we work with the true integrals <math|<big|int>Q<rsub|2>>
  instead of <math|<big|int>Q<rsub|2><rsup|\<varepsilon\>>>.

  <\lemma>
    <label|lem:numerical-integration><dueto|Numerical integration>Let
    <math|<around*|(|z<rsub|\<varepsilon\>>|)><rsub|\<varepsilon\>\<gtr\>0>\<subset\>W<rsup|1,2><around*|(|\<omega\>;\<bbb-R\><rsup|2>|)>>
    be a bounded sequence and let <math|Q<rsub|2><rsup|\<varepsilon\>>=<wide|I|^><rsub|\<varepsilon\>><around*|(|Q<rsub|2>|)>>
    as above. Then:

    <\equation*>
      <around*|\<\|\|\>|Q<rsub|2><rsup|\<varepsilon\>><around*|(|A<rsub|\<varepsilon\>>|)>-Q<rsub|2><around*|(|A<rsub|\<varepsilon\>>|)>|\<\|\|\>><rsub|0,1>=o<around*|(|\<varepsilon\>|)>.
    </equation*>
  </lemma>

  <\proof>
    Observe first that <math|Q<rsub|2><around*|(|A<rsub|\<varepsilon\>>|)>>
    is bounded in <math|W<rsup|1,1>> since

    <\equation*>
      <big|int><rsub|\<omega\>><around*|\||Q<rsub|2><around*|(|A<rsub|\<varepsilon\>>|)>|\|>\<leqslant\>C*<around*|\<\|\|\>|A<rsub|\<varepsilon\>>|\<\|\|\>><rsup|2><rsub|0,2>\<leqslant\>C
    </equation*>

    and, by Cauchy's inequality for <math|Q<rsub|2>> in Lemma
    <reference|lem:q2-scalar-product>:

    <\equation*>
      <around*|\<\|\|\>|D\<nospace\>Q<rsub|2><around*|(|A<rsub|\<varepsilon\>>|)>|\<\|\|\>><rsub|0,1>\<simeq\><around*|\<\|\|\>|Q<rsub|2><around*|[|A<rsub|\<varepsilon\>>,D\<nospace\>A<rsub|\<varepsilon\>>|]>|\<\|\|\>><rsub|0,1>\<lesssim\><around*|\<\|\|\>|A<rsub|\<varepsilon\>>|\<\|\|\>><rsub|0,2>+<around*|\<\|\|\>|D\<nospace\>A<rsub|\<varepsilon\>>|\<\|\|\>><rsub|0,2>.
    </equation*>

    The result then follows from the interpolation estimate in Lemma
    <reference|lem:interpolation-estimate> and the same computation as
    before:

    <\eqnarray*>
      <tformat|<table|<row|<cell|<around*|\<\|\|\>|Q<rsub|2><rsup|\<varepsilon\>><around*|(|A<rsub|\<varepsilon\>>|)>-Q<rsub|2><around*|(|A<rsub|\<varepsilon\>>|)>|\<\|\|\>><rsub|0,1>>|<cell|\<lesssim\>>|<cell|\<varepsilon\>*<around*|\<\|\|\>|D
      Q<rsub|2><around*|(|A<rsub|\<varepsilon\>>|)>|\<\|\|\>><rsub|0,1>>>|<row|<cell|>|<cell|\<lesssim\>>|<cell|\<varepsilon\>*<around*|\<\|\|\>|Q<rsub|2><around*|[|A<rsub|\<varepsilon\>>,D
      A<rsub|\<varepsilon\>>|]>|\<\|\|\>><rsub|0,1>>>|<row|<cell|>|<cell|\<lesssim\>>|<cell|\<varepsilon\>*<around*|\<\|\|\>|A<rsub|\<varepsilon\>>|\<\|\|\>><rsub|0,2>+\<varepsilon\>*<around*|\<\|\|\>|D\<nospace\>A<rsub|\<varepsilon\>>|\<\|\|\>><rsub|0,2>>>>>
    </eqnarray*>

    Because <around*|(|<math|A<rsub|\<varepsilon\>>>|)> is bounded in
    <math|W<rsup|1,2>>, the proof is complete.
  </proof>

  The second step is, as usual, to ensure that we can focus on smooth
  functions for simplicity in the construction of the upper bound:

  <\lemma>
    <label|lem:curl-free-smooth-functions-dense>The set
    <math|C<rsup|\<infty\>><around*|(|<wide|\<omega\>|\<wide-bar\>>|)>\<cap\>Z>
    is <math|W<rsup|1,2>>-dense in <math|Z\<assign\><around*|{|\<zeta\>\<in\>W<rsup|1,2><around*|(|\<omega\>;\<bbb-R\><rsup|2>|)>:curl
    \<zeta\>=0|}>>.
  </lemma>

  <\proof>
    The standard proof using mollifiers <math|\<rho\><rsub|\<varepsilon\>>>
    <cite-detail|demengel_functional_2012|Proposition 2.12> after extending
    to <math|\<bbb-R\><rsup|2>> <cite-detail|demengel_functional_2012|Proposition
    2.70> carries over due to the linearity of the constraint: for any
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
    <reference|lem:rec-seq-dense-set> it is enough to consider smooth
    functions for the upper bound. Set

    <\equation*>
      A\<assign\><value|grs>u+<frac|1|2>*z\<otimes\>z<text|<space|1em>and<space|1em>>A<rsub|\<varepsilon\>>\<assign\><value|grs>u<rsub|\<varepsilon\>>+<frac|1|2>*z<rsub|\<varepsilon\>>\<otimes\>z<rsub|\<varepsilon\>>.
    </equation*>

    <\step|Upper bound<\footnote>
      In the notation of Definition <reference|def:gamma-convergence-via-maps>,
      we have <math|X=W<rsup|1,2>,X<rsub|0>=Z,Y=Y<rsub|\<varepsilon\>>=V<rsub|\<varepsilon\>>>
      and we build maps <math|Q<rsup|\<varepsilon\>>:X<rsub|0>\<rightarrow\>V<rsub|\<varepsilon\>>>
      such that <math|<around*|(|u<rsub|\<varepsilon\>>,z<rsub|\<varepsilon\>>|)>\<assign\>P<rsup|\<varepsilon\>><around*|(|Q<rsup|\<varepsilon\>><around*|(|u,z|)>|)>\<rightarrow\><around*|(|u,z|)>>
      in <math|W<rsup|1,2>\<times\>W<rsup|1,2>> and
      <math|lsup<rsub|\<varepsilon\>\<rightarrow\>0>
      J<rsup|\<theta\>><rsub|\<varepsilon\>><around*|(|u<rsub|\<varepsilon\>>,z<rsub|\<varepsilon\>>|)>\<leqslant\>J<rsup|\<theta\>><around*|(|u,z|)>>.
    </footnote>>
      Let <math|<around*|(|u,z|)>\<in\>U\<times\>Z> be
      <math|C<rsup|\<infty\>>> up to the boundary and define
      <math|u<rsub|\<varepsilon\>>\<assign\><wide|I|^><rsub|\<varepsilon\>><around*|(|u|)>,z<rsub|\<varepsilon\>>\<assign\><wide|I|^><rsub|\<varepsilon\>><around*|(|z|)>>,
      where <math|<wide|I|^><rsub|\<varepsilon\>>> is the Cl�m�nt interpolant
      defined in <eqref|eq:nodal-interpolant>. The interpolation estimate in
      Lemma <reference|lem:interpolation-estimate> with <math|k=2> shows
      strong convergence in <math|W<rsup|1,2>> of these sequences towards
      <math|u> and <math|z> and by Lemma <reference|lem:nonlinear-membrane-strain-convergence>
      with <math|<wide|z|~><rsub|\<varepsilon\>>\<equiv\>z<rsub|\<varepsilon\>>>,
      we know that <math|z<rsub|\<varepsilon\>>\<otimes\>z<rsub|\<varepsilon\>>\<rightarrow\>z\<otimes\>z>
      in <math|L<rsup|2>>, so we have that
      <math|A<rsub|\<varepsilon\>>\<rightarrow\>A> in <math|L<rsup|2>> and by
      Cauchy's inequality for <math|Q<rsub|2>>, Lemma
      <reference|lem:q2-scalar-product>, for fixed <math|\<delta\>\<gtr\>0>
      we have

      <\eqnarray*>
        <tformat|<table|<row|<cell|<big|int><rsub|\<omega\>><around*|\||Q<rsub|2><around*|(|A<rsub|\<varepsilon\>>|)>-Q<rsub|2><around*|(|A|)>|\|>>|<cell|=>|<cell|<big|int><rsub|\<omega\>>Q<rsub|2><around*|[|A<rsub|\<varepsilon\>>+A,A<rsub|\<varepsilon\>>-A|]>>>|<row|<cell|>|<cell|\<leqslant\>>|<cell|\<delta\>*<big|int><rsub|\<omega\>>Q<rsub|2><around*|(|A<rsub|\<varepsilon\>>+A|)>+<frac|1|4*\<delta\>>*<big|int><rsub|\<omega\>>Q<rsub|2><around*|(|A<rsub|\<varepsilon\>>-A|)>>>|<row|<cell|>|<cell|\<lesssim\>>|<cell|\<delta\>*2*<around*|\<\|\|\>|A|\<\|\|\>><rsub|0,2><rsup|2>+<tfrac|1|4*\<delta\>>*<around*|\<\|\|\>|A<rsub|\<varepsilon\>>-A|\<\|\|\>><rsub|0,2><rsup|2>,>>>>
      </eqnarray*>

      where we also used the elementary bound for <math|Q<rsub|2>> in
      Proposition <reference|pro:elementary-quadratic-forms>. We can always
      choose <math|\<varepsilon\><rsub|0>=\<varepsilon\><rsub|0><around*|(|\<delta\>|)>>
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
      <reference|lem:nonlinear-membrane-strain-convergence> with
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
      weakly in <math|W<rsup|1,2>> to <math|u\<in\>U,z\<in\>W<rsup|1,2> \\
      Z>. Then, <math|curl z\<neq\>0> on a set of positive measure
      <math|E\<subset\>\<omega\>> and <math|J<rsup|\<theta\>><around*|(|u,z|)>=+\<infty\>>.
      We need to show that the energy <math|J<rsup|\<theta\>><rsub|\<varepsilon\>><around*|(|u<rsub|\<varepsilon\>>,z<rsub|\<varepsilon\>>|)>>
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
  bounded energy are (weakly) precompact. The fundamental theorem of
  <math|\<Gamma\>>-convergence Appendix <reference|sec:gamma-convergence-maps>
  then shows convergence of global minimisers. In order for this to work, we
  need to assume conditions in the space which provide Korn and Poincar�
  inequalities. We can do this using functions with zero mean, zero mean of
  the gradient or zero mean of the antisymmetric gradient, as we do in
  Section <reference|sec:gamma-convergence-interpolation> and Chapter
  <reference|chap:minimisers>, but including these conditions in the discrete
  spaces is not entirely trivial. Because the energies are invariant under
  the transformations which are factored out by taking quotient spaces as
  described in the sections mentioned, it is enough for our purposes to claim
  compactness modulo these transformations and to exclude them in the
  implementation in an ad hoc manner by fixing some degrees of freedom.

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

    Now, by the properties of <math|Q<rsub|2>> in Lemma
    <reference|lem:q2-scalar-product> and all terms being non-negative, we
    have <math|<around*|\<\|\|\>|\<nabla\>z<rsub|\<varepsilon\>>-B|\<\|\|\>><rsub|0,2>\<lesssim\><around*|\<\|\|\>|\<nabla\>z<rsub|\<varepsilon\>>-B|\<\|\|\>><rsub|Q<rsub|2>>\<leqslant\>J<rsup|\<theta\>><rsub|\<varepsilon\>>\<leqslant\>C>.
    Consequently, by Poincar�'s inequality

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

    By Corollary <reference|cor:korn-poincare>, the Sobolev embedding
    <math|W<rsup|1,2>\<hookrightarrow\>L<rsup|4>> and the bound on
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
  <cite-detail|bartels_numerical_2015|�4.3.1>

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

    is the Fr�chet derivative of <math|J<rsup|\<theta\>><rsub|\<varepsilon\>>>.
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
    Appendix <reference|sec:derivatives-galore>, where we work with analogous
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
    cf. Theorem <reference|thm:loc-min-are-glob>).<\footnote>
      One possibility to test the convergence of a sequence
      <math|<around*|(|w<rsup|\<star\>><rsub|\<varepsilon\>>|)>> of
      <em|local> minimisers to a <em|local> minimiser of
      <math|J<rsup|\<theta\>>>, \ would be to test whether there exists some
      fixed radius <math|\<eta\>\<gtr\>0>, independent of
      <math|\<varepsilon\>>, such that each
      <math|w<rsup|\<star\>><rsub|\<varepsilon\>>> is a minimiser of
      <math|J<rsup|\<theta\>><rsub|\<varepsilon\>>> over the ball
      <math|B<rsub|\<eta\>><around*|(|w<rsup|\<star\>><rsub|\<varepsilon\>>|)>>
      (setting the functional to <math|+\<infty\>> outside it).
      <math|<around*|\<\|\|\>|w<rsub|\<varepsilon\>><rsup|\<star\>>|\<\|\|\>>>
      being uniformly bounded, a subsequence would converge weakly to some
      <math|w<rsub|0><rsup|\<star\>>> which would minimis
      <math|J<rsup|\<theta\>>> locally.
    </footnote>
  </remark>

  <section|Experimental results>

  For the implementation of the discretisation discussed, we employ a vanilla
  <name|FEniCS> installation <em|without> our extensions described in the
  appendices, since we do not require special finite elements.

  We set <math|\<omega\>=<wide|B|^><rsub|1><around*|(|0|)>>, a (coarse)
  polygonal approximation of the unit disc with around 2000 nodes and test
  several initial conditions. We apply no body forces but fix one interior
  cell to fix the value of the free constants. The space
  <math|V<rsub|\<varepsilon\>>> has ~7000 dofs. For this domain we use as a
  simple measure of symmetry the quotient of the lengths of the principal
  axes. We implement a general <math|Q<rsub|2>> for isotropic homogeneous
  material with the two (scaled) Lam� constants set to those of steel at
  standard conditions. We compute minimisers for increasing values of
  <math|\<theta\>> and <math|\<mu\>=\<theta\>/10> and examine the symmetry of
  the final solution as well as the value of the penalty term.

  The first initial configuration is the trivial deformation
  <math|y<rsup|0><rsub|\<varepsilon\>>=0>. Note that because the model is
  prestrained, the ground state is non-trivial and the plate \Pwants\Q to
  reach a lower energy state.

  <big-figure|<inactive|<image|img/|1par|||>>|Final state starting with zero
  deformation, <math|\<theta\>=1> and <math|\<mu\>=0.1>.>

  The second initial condition tested is an orthotropically skewed
  paraboloid. Basically, a spherical cap is pressed from the sides to obtain
  a pringle:

  <big-figure|<inactive|<image|img/|1par|||>>|A pringle.>

  For the third initial condition we pick an undulating plane, akin to a
  curtain, with the addition of a fixed side. <todo|It is expected that
  wrinkles appear, etc... Will I see locking?>

  <big-figure|<inactive|<image|img/|1par|||>>|Not your average household
  curtain.>

  <subsection|An exploration of symmetry as a function of <math|\<theta\>>>

  In order to investigate the behaviour of <math|\<theta\>> we select the
  second initial condition (the \Ppringle\Q) and measure symmetry as the
  quotient of its two principal axes. The evolution as <math|\<theta\>> grows
  is depicted in Figure <reference|fig:thetas-symmetry>.

  <big-figure|<image|img/theta-symmetry.eps|1par|||>|<label|fig:thetas-symmetry>Symmetry
  of the minimiser as a function of <math|\<theta\>>. <math|\<mu\>> is set to
  <math|\<theta\>/10>.>

  An interesting magnitude to keep track of is the penalty
  <math|<around*|\||curl z|\|>>. Large values should indicate solutions of
  limited reliability, but the method failed to converge after 30000+
  iterations to better ones.\ 

  <big-figure|<image|img/theta-curl.eps|1par|||>|Deviation from the
  constraint as a function of <math|\<theta\>>. <math|\<mu\>> is set to
  <math|\<theta\>/10>. Note the abrupt change close to <math|\<theta\>=80>
  which is actually a flip in the sign of <math|curl z>. This coincides with
  the change in symmetry in Figure <reference|fig:thetas-symmetry>.>

  <section|Common issues with finite element methods for
  plates><label|sec:fem-common-issues>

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

  Another instance of unexpected behaviour is known as the Babu�ka paradox
  <cite|babuska_plate_1990>, again a failure to converge as expected, which
  can happen in e.g. the Kirchhoff model when both vertical and tangential
  displacements are fixed at the boundaries of a polygonal domain: these
  so-called \Phard\Q support constraints are not enforced in the same manner
  as in the continuous model because of the approximated domain.<\footnote>
    Cf. Appendix <reference|sec:euler-bernoulli> for the analogous definition
    for boundary conditions in beam models.
  </footnote>

  <\with-toc|hide-from-toc>
    <paragraph*|Consequences for our discretisation>We have not conducted any
    analysis of locking in our setting. However, we did not observe issues
    and conjecture that it does not clearly manifest itself partly because we
    do not solve for displacements and their derivatives simultaneously.
    Moreover our simulations will not suffer from Babu�ka's paradox because
    we do not prescribe boundary conditions. <todo|see the fenics shells
    project>
  </with-toc>

  <appendix|Coda: Discretization of classical beam and plate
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
  <cite-detail|brenner_mathematical_2008|�3.3.11>. The triangulation is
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
      standard basis of monomials <cite-detail|logg_automated_2012|�4.3.2>.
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
  current version of <name|FEniCS>. We work in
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
    discretisations, see <cite-detail|grossmann_numerical_2007|�4.5>.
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
    <cite-detail|solin_partial_2006|�6.4.3>. Property 1 follows from the fact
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
  <cite-detail|solin_partial_2006|�6.3.8>.

  <\enumerate>
    <item>If the data is smooth enough, compute the nodal interpolant.

    <item>Use nodal interpolation of vertex and derivatives plus local
    orthogonal projections in the element interiors. This improves the nodal
    interpolant in the interior for dimensions 2 or greater or higher order
    Hermite elements.

    <item>Use a global orthogonal projection to compute the best interpolant
    in the <math|H<rsup|2>>-sense. If the boundary conditions allow it (e.g.
    if we have Dirichlet and Poincar�'s inequality holds) then one can use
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
    <name|Python>, using <name|autograd> <cite|maclaurin_autograd_2017> it is
    straightforward to implemement a decorator extending any
    <python|Callable> for the evaluation of partial derivatives and this is
    the path we first take.
  </footnote> The <dfn|global interpolant> is defined analogously, over all
  triangles. In Lemma <reference|lem:interpolation-estimate> below we see
  that, assuming <math|g\<in\>W<rsup|2,2><around*|(|\<omega\>|)>>, this
  interpolant enjoys a global approximation property:

  <\equation*>
    \<varepsilon\><rsup|-1>*<around*|\<\|\|\>|I<around*|(|g|)>-g|\<\|\|\>><rsub|0,2>+<around*|\<\|\|\>|D<around*|(|I<around*|(|g|)>-g|)>|\<\|\|\>><rsub|0,2>\<lesssim\>\<varepsilon\>*<around*|\<\|\|\>|D<rsup|2>g|\<\|\|\>><rsub|0,2>.
  </equation*>

  <\lemma>
    <dueto|Nodal interpolation estimate><label|lem:interpolation-estimate>Let
    <math|v\<in\>W<rsup|m,p><around*|(|<wide|\<omega\>|\<wide-bar\>>|)>,1\<leqslant\>p\<leqslant\>\<infty\>,m*p\<gtr\>2>
    and let <math|\<cal-T\><rsub|\<varepsilon\>>> be a shape-regular
    triangulation of the polygonal domain
    <math|<wide|\<omega\>|\<wide-bar\>>>. Let
    <math|<wide|I|^><rsub|\<varepsilon\>>> be the
    <with|font-series|bold|nodal> interpolation operator onto
    <math|P<rsub|m-1>>. Then there exists some <math|C\<gtr\>0> independent
    of <math|\<varepsilon\>> such that for every
    <math|0\<leqslant\>r\<leqslant\>m>:

    <\equation*>
      <around*|\||<wide|I|^><rsub|\<varepsilon\>><around*|(|v|)>-v|\|><rsub|r,p>\<leqslant\>C*\<varepsilon\><rsup|m-r>*<around*|\<\|\|\>|D<rsup|m>v|\<\|\|\>><rsub|0,p>,
    </equation*>

    where <math|<around*|\||\<cdot\>|\|>> denotes the standard seminorm.
  </lemma>

  <\proof>
    This follows from a standard application of the Bramble - Hilbert lemma
    <cite-detail|grossmann_numerical_2007|Lemma 4.25> to each cell
    <math|K\<in\>\<cal-T\><rsub|\<varepsilon\>>> after an affine
    transformation to the reference cell <math|<wide|K|^>>. Thanks to the
    assumption that <math|\<cal-T\><rsub|\<varepsilon\>>> is shape-regular,
    all geometric quantities are uniformly bounded and summation over the
    whole triangulation yields the desired estimate. Note that there are
    counterexamples if the condition <math|m*p\<gtr\>2> is violated.
  </proof>

  <subsection|Imposing boundary conditions>

  A standard way of imposing Dirichlet boundary conditions (and the one used
  in <name|FEniCS>) is to force the coefficients of the discrete solution
  corresponding to nodal Lagrange shape functions at the boundary to have the
  desired values. If the solution has to equal some value <math|g<rsub|0>> at
  a point whose corresponding global dof has index <math|i<rsub|0>>, then
  this is easily achieved by setting <math|A<rsub|i<rsub|0>\<nocomma\>j>=\<delta\><rsub|i<rsub|0>\<nocomma\>j>>
  for all <math|j> and <math|b<rsub|i<rsub|0>>=g<rsub|0>> before solving the
  system, see <cite-detail|quarteroni_numerical_2009|�8.4.5>.<\footnote>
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
  requires computing some integral. For example, if we are discretising the
  biharmonic equation <math|\<Delta\><rsup|2>u=f>, assuming homogeneous
  boundary conditions, the corresponding bilinear form is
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
  dimensional model for which these provide a conforming approximation. Being
  a well known model, no convergence or stability analysis will be detailed
  here. For details, see e.g. <cite|solin_partial_2006>.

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
  equation <cite-detail|solin_partial_2006|�6.1.1>

  <\equation>
    <label|eq:euler-bernoulli><frac|\<mathd\><rsup|2>|\<mathd\>x<rsup|2>>
    <around*|(|b<around|(|x|)>*<frac|\<mathd\><rsup|2>|\<mathd\>x<rsup|2>>
    u<around|(|x|)>|)>=f<around*|(|x|)>,
  </equation>

  where <math|b<around|(|x|)>=E<around|(|x|)>*I<around|(|x|)>> is the product
  of <dfn|Young's modulus> <math|E> and the <dfn|area moment of inertia> of
  the beam <math|I>.<\footnote>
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

  A simple application of H�lder and Poincar� is required to check the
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

  <big-figure|<image|img/biharmonic-diffs.eps|0.9par|||>|As expected, the
  relative difference between the Lagrange and Hermite solutions decreases as
  the grid resolution increases.>

  <big-figure|<image|img/biharmonic-times.eps|1par|||>|<label|fig:cost-naive-dirichlet-hermite>Enforcing
  essential boundary conditions after assembly requires manipulation of the
  system matrix, invalidating its sparsity pattern. The cost of a naive <em|a
  posteriori> modification in <name|Python> is exponential in the number of
  degrees of freedom.>

  <section|Discrete Kirchhoff Triangles><label|sec:dkts>

  <todo|Description, application to plates, benefits.>

  \;

  <section|Discrete gradients>

  For our application of DKTs to the linearised von K�rm�n model in Section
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
    See <cite-detail|bartels_numerical_2015|�8.2.1>, which we closely follow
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
  conditions as those for Poincar� inequalities. See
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
  Differentitation with <name|autograd> <cite|maclaurin_autograd_2017> and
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

  In order to use nodeal interpolation on Hermite spaces, one needs to be
  able to evaluate partial derivatives of expressions. For consistency with
  the rest of <name|FEniCS> we extend the interface of
  <python|dolfin.Expression> to take partial derivatives. Of course we can
  only do this for expressions where we can actually compute these and this
  is most easily done with <name|autograd> applied to a <python|Callable>:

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

  <appendix|Auxiliary results><label|app:auxiliary>

  <section|Some elementary matrix properties>

  <subsection|The norm of a real matrix>

  A function <math|<around*|\||\<cdot\>|\|>:\<bbb-R\><rsup|n\<times\>n>\<rightarrow\>\<bbb-R\>>
  is a <dfn|matrix norm> iff it is a positive, homogenenous function such
  that the triangle inequality and <dfn|submultiplicativity> hold, the latter
  meaning

  <\equation*>
    <around*|\||A*B|\|>\<leqslant\><around*|\||A|\|>*<around*|\||B|\|>
  </equation*>

  for any matrices <math|A,B\<in\>\<bbb-R\><rsup|n\<times\>n>>. Every matrix
  norm is consequently a vector norm, but the converse is not true, as the
  example <math|<around*|\||A|\|><rsub|\<infty\>>\<assign\>max
  <around*|\||A<rsub|i\<nocomma\>j>|\|>> shows: consider
  <math|A<rsub|i\<nocomma\>j>=1> with <math|n=2>. Then <math|A<rsup|2>=2*A>
  and this norm is not submultiplicative; however,
  <math|n*<around*|\||A|\|><rsub|\<infty\>>> is.

  The <math|l<rsup|p>> vector norms for <math|p\<in\><around*|[|1,\<infty\>|)>>
  do define matrix norms. In particular, the <math|l<rsup|2>> norm

  <\equation*>
    <around*|\||A|\|>\<assign\><around|(|<big|sum><rsub|i,j>A<rsub|i\<nocomma\>j><rsup|2>|)><rsup|1/2>
  </equation*>

  is a matrix norm (submultiplicativity holds by Cauchy-Schwarz), which we
  call the <with|font-series|bold|Frobenius norm>. It is induced by the
  <dfn|Hilbert-Schmidt inner product>

  <\equation*>
    A:B\<assign\>tr <around*|(|B<rsup|\<top\>>*A|)>,
  </equation*>

  since <math|A:A=tr <around*|(|A<rsup|\<top\>>*A|)>=<big|sum><rsub|i,j>A<rsub|i\<nocomma\>j><rsup|2>>.
  That is:

  <\equation*>
    <around*|\||A|\|>=<sqrt|tr<around*|(|A<rsup|\<top\>>*A|)>>.
  </equation*>

  <\remark>
    <label|not an operator norm>Although this norm is, as any norm in a
    finite dimensional space, topologically equivalent to the Euclidean, it
    is not an <dfn|operator norm> in the sense that there is no vector norm
    <math|<around*|\<\|\|\>|\<cdot\>|\<\|\|\>>> in <math|\<bbb-R\><rsup|n>>
    such that

    <\equation*>
      <around|\<interleave\>|A|\<interleave\>>\<assign\><below|sup|x\<neq\>0>
      <frac|<around*|\<\|\|\>|A x|\<\|\|\>>|<around*|\<\|\|\>|x|\<\|\|\>>>
    </equation*>

    is equal to <math|<around*|\||A|\|>>. This is because
    <math|<around*|\||I|\|>=<sqrt|n>\<gtr\>1> for <math|n\<gtr\>1> but a
    necessary condition for a matrix norm to be <dfn|induced> by a vector
    norm (i.e. to be an operator norm) is clearly
    <math|<frac|<around*|\<\|\|\>|I x|\<\|\|\>>|<around*|\<\|\|\>|x|\<\|\|\>>>\<equiv\>1>.<\footnote>
      \ Furthermore, if we were to scale the Frobenius norm by
      <math|n<rsup|-1/2>>, then the property of submultiplicativity would be
      lost.
    </footnote> Operator norms are automatically <dfn|compatible> with their
    inducing vector norms in the sense that
    <math|<around*|\<\|\|\>|A*x|\<\|\|\>>\<leqslant\><around|\<interleave\>|A|\<interleave\>>*<around*|\<\|\|\>|x|\<\|\|\>>>.
    Nevertheless, the Frobenius norm does have this property since
    <math|<around*|\||A*x|\|><rsup|2>=<big|sum><rsub|i,j>A<rsub|i\<nocomma\>j><rsup|2>*x<rsub|j><rsup|2>\<leqslant\><big|sum><rsub|i,j>A<rsub|i\<nocomma\>j><rsup|2>*<around*|\||x<rsup|2>|\|>=<around*|\||A|\|><rsup|2>*<around*|\||x|\|><rsup|2>>.

    The <math|l<rsup|2>> or Frobenius norm is different from the norm
    <em|induced> by it, which can be proven to be the so called <dfn|spectral
    norm>: <math|<around*|\||A|\|><rsub|2>\<assign\>max
    <around*|{|<sqrt|\<lambda\>>:\<lambda\>\<in\>Spectrum<around*|(|A<rsup|\<top\>>*A|)>|}>>.
  </remark>

  <\proposition>
    Fundamental properties of the trace.

    <\enumerate>
      <item><math|<label|trace of linear combination>tr
      <around*|(|\<alpha\>*A+B|)>=\<alpha\>*tr A+tr B>.

      <item><math|<label|trace of the transpose>tr A=tr A<rsup|\<top\>>>.

      <item><label|trace of product><math|tr <around*|(|A*B|)>=tr
      <around*|(|B A|)>>.

      <item><label|trace of cyclic permutations><math|tr
      <around*|(|A*B*C|)>=tr <around*|(|B*C*A|)>=tr <around*|(|C*A*B|)>>.

      <item><label|trace of similarity transformation><math|tr
      <around*|(|S<rsup|-1>*A*S|)>=tr<around*|(|A|)>> for every invertible
      matrix <math|S\<in\>\<bbb-C\><rsup|n\<times\>n>>.
    </enumerate>
  </proposition>

  We say that a symmetric matrix <math|A\<in\>\<bbb-R\><rsup|n\<times\>n>> is
  <dfn|positive semidefinite> if <math|x<rsup|\<top\>>*A*x\<geqslant\>0> for
  all <math|x\<neq\>0>, and that it is <dfn|positive definite> if
  <math|x<rsup|\<top\>>*A*x\<gtr\>0> for all <math|x\<neq\>0>. A matrix
  <math|A> has a <dfn|square root> if there exists some matrix <math|B> such
  that <math|B<rsup|\<top\>>*B=A>. For positive semidefinite matrices we can
  define a partial order

  <\equation*>
    A\<geqslant\>B<text| iff >A-B<text| is positive semidefinite>.
  </equation*>

  As we will see below, the Frobenius norm is monotone wrt. this order.
  Further properties are (see e.g. <cite|bhatia_positive_2009>):

  <\proposition>
    <label|pro:properties-positive-matrices>Positive (semi-) definite
    matrices.

    <\enumerate>
      <item>A matrix is positive definite, resp. semidefinite, iff all of its
      eigenvalues are positive, resp. non-negative.

      <item>A positive semidefinite matrix has at least one square root and
      exactly one which itself positive semidefinite.

      <item> A positive definite matrix is invertible and its inverse is
      itself invertible.
    </enumerate>
  </proposition>

  Finally, we define the <dfn|absolute value> of
  <math|A\<in\>\<bbb-R\><rsup|n\<times\>n>> as the symmetric matrix:

  <\equation*>
    <around*|[|A|]>\<assign\><sqrt|A<rsup|\<top\>>*A>.
  </equation*>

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
    <with|font-shape|italic|<reference|trace of the square root>. >The matrix
    <math|<around*|\<llbracket\>|A|\<rrbracket\>>> is symmetric, therefore
    diagonalizable and its eigenvalues are
    <math|\<mu\><rsub|i>=<sqrt|\<lambda\><rsub|i>>> where the
    <math|\<lambda\><rsub|i>> are the eigenvalues of
    <math|A<rsup|\<ast\>>*A>. We have then <math|tr
    <around*|(|<around*|\<llbracket\>|A|\<rrbracket\>>|)>=<big|sum><rsub|i=1><rsup|n>\<mu\><rsub|i>>.
    Now let

    <\equation*>
      A=<big|sum><rsub|i=1><rsup|n>\<mu\><rsub|i>*<around*|\<langle\>|u<rsup|i>,\<cdot\>|\<rangle\>>*v<rsup|i>
    </equation*>

    be the singular value decomposition of <math|A> (Proposition
    <reference|pro:singular-value-decomposition>), where the
    <math|<around*|{|u<rsup|i>|}>> are an orthonormal basis of eigenvectors
    of <math|A<rsup|\<ast\>>*A> and <math|<around*|{|v<rsup|i>|}>> another
    orthonormal basis. Define the matrices
    <math|E<rsup|i>=<around*|\<langle\>|u<rsup|i>,\<cdot\>|\<rangle\>>*v<rsup|i>>,
    with <math|<around*|\||tr <around*|(|E<rsup|i>|)>|\|>=<around*|\||v<rsup|i><rsub|i>|\|>\<leqslant\>1>
    because <math|<around*|\||v<rsup|i>|\|>=1>. Then

    <\equation*>
      <around*|\||tr <around*|(|A|)>|\|>=<big|sum><rsub|i=1><rsup|n>\<mu\><rsub|i>*<around*|\||tr
      <around*|(|E<rsup|i>|)>|\|>\<leqslant\><big|sum><rsub|i=1><rsup|n>\<mu\><rsub|i>=tr
      <around*|(|<around*|\<llbracket\>|A|\<rrbracket\>>|)>
    </equation*>

    as desired.

    <with|font-shape|italic|<reference|trace of product inequality>. >Using
    the definition of the Frobenius norm (or property <reference|trace
    positive for positive matrix> directly) we compute:

    <\eqnarray*>
      <tformat|<table|<row|<cell|0>|<cell|\<leqslant\>>|<cell|<around*|\||A-B|\|><rsup|2>>>|<row|<cell|>|<cell|=>|<cell|tr
      <around*|[|<around*|(|A-B|)><rsup|T>*<around*|(|A-B|)>|]>>>|<row|<cell|>|<cell|=>|<cell|tr
      <around*|(|A<rsup|\<top\>>*A|)>+tr <around*|(|B<rsup|\<top\>>*B|)>-tr
      <around*|(|A<rsup|\<top\>>*B|)>-tr <around*|(|B<rsup|\<top\>>*A|)>>>|<row|<cell|>|<cell|=>|<cell|<around*|\||A|\|><rsup|2>+<around*|\||B|\|><rsup|2>-2*tr
      <around*|(|B<rsup|\<top\>>*A|)>.>>>>
    </eqnarray*>
  </proof>

  The <dfn|symmetric> and <dfn|antisymmetric part> of
  <math|A\<in\>\<bbb-R\><rsup|n\<times\>n>> are defined as

  <\equation*>
    A<rsub|s>=<frac|1|2>*<around*|(|A+A<rsup|\<top\>>|)>,<space|1em>A<rsub|a>=<frac|1|2>*<around*|(|A-A<rsup|\<top\>>|)>.
  </equation*>

  As a consequence of the definition one always has
  <math|A=A<rsub|s>+A<rsub|a>> as well as

  <\equation*>
    A<rsub|s>\<perp\>A<rsub|a>
  </equation*>

  since <math|<around*|\<langle\>|A<rsub|s>,A<rsub|a>|\<rangle\>>=tr<around*|(|A<rsub|a><rsup|T>*A<rsub|s>|)>=-tr<around*|(|A<rsub|a>*A<rsub|s>|)>=-tr<around*|(|A<rsub|s>*A<rsub|a>|)>=-<around*|\<langle\>|A<rsub|a>,A<rsub|s>|\<rangle\>>>.
  Therefore we have the following nice property:

  <\lemma>
    <label|lem:frobenius-norm-splitting>Let
    <math|A\<in\>\<bbb-R\><rsup|n\<times\>n>>. Then

    <\equation*>
      <around*|\||A|\|><rsup|2>=<around*|\||A<rsub|s>|\|><rsup|2>+<around*|\||A<rsub|a>|\|><rsup|2>.
    </equation*>
  </lemma>

  <\proof>
    Compute <math|<around*|\<langle\>|A-A<rsub|s>,A-A<rsub|s>|\<rangle\>>>.
  </proof>

  <\proposition>
    <dueto|Singular value decomposition><label|pro:singular-value-decomposition>Let
    <math|A\<in\>\<bbb-R\><rsup|n\<times\>n>>. There exist a diagonal matrix
    <math|D> and orthogonal matrices <math|U,V> such that

    <\equation*>
      A=U*D*V<rsup|\<top\>>.
    </equation*>
  </proposition>

  <\proof>
    The matrix <math|A<rsup|\<top\>>*A> is self adjoint and by the spectral
    theorem we can write for any <math|x\<in\>\<bbb-R\><rsup|n>>:

    <\equation*>
      A<rsup|\<top\>>*A*x=<big|sum><rsub|j=1><rsup|n>\<lambda\><rsub|j>**<around*|\<langle\>|u<rsup|j>,x|\<rangle\>>*u<rsup|j>
    </equation*>

    with <math|\<lambda\><rsub|j>\<geqslant\>0> the eigenvalues of
    <math|A<rsup|\<top\>>*A> and <math|<around*|{|u<rsup|j>|}><rsub|j=1><rsup|n>>
    an orthonormal basis of eigenvectors. Define

    <\equation*>
      \<mu\><rsub|j>\<assign\><sqrt|\<lambda\>><rsub|j><text| and
      >v<rsub|j>\<assign\><frac|1|\<mu\><rsub|j>>*A u<rsup|j>.
    </equation*>

    Notice that the <math|<around*|{|v<rsup|j>|}><rsub|j=1><rsup|n>> are an
    orthonormal basis too:

    <\equation*>
      <around*|\<langle\>|v<rsup|i>,v<rsup|j>|\<rangle\>>=<frac|1|\<mu\><rsub|i>*\<mu\><rsub|j>>*<around*|\<langle\>|A*u<rsup|i>,A*u<rsup|j>|\<rangle\>>=<frac|1|\<mu\><rsub|i>*\<mu\><rsub|j>>*<around*|\<langle\>|u<rsup|i>,A<rsup|\<top\>>*A*u<rsup|j>|\<rangle\>>=<frac|\<mu\><rsub|j>|\<mu\><rsub|i>>*<around*|\<langle\>|u<rsup|i>,u<rsup|j>|\<rangle\>>=\<delta\><rsub|i\<nocomma\>j>.
    </equation*>

    By definition it holds that <math|A*u<rsup|j>=\<mu\><rsub|j>*v<rsup|j>>
    for each <math|j=1,\<ldots\>,n> and consequently we have the
    decomposition

    <\equation*>
      A*x=<big|sum><rsub|j>\<lambda\><rsub|j>**<around*|\<langle\>|u<rsup|j>,x|\<rangle\>>*v<rsup|j>,
    </equation*>

    and the result follows with <math|D=diag<around*|(|\<lambda\><rsub|1>,\<ldots\>,\<lambda\><rsub|n>|)>>
    and <math|U,V> the orthogonal matrices whose columns are the vectors
    <math|u<rsup|j>,v<rsup|j>>.
  </proof>

  <subsection|Some matrix groups>

  We write <dfn|<math|O<around*|(|n|)>>> for the group of all orthogonal
  <math|n\<times\>n> matrices: <math|A<rsup|\<top\>>*A=I>. Its subgroup
  <dfn|<math|SO<around*|(|n|)>>> (the <dfn|special orthogonal group>)
  consists of those with positive determinant (i.e. the group of rotations in
  <math|\<bbb-R\><rsup|n>>). By definition this set is bounded since
  <math|<around*|\||A|\|>=<sqrt|n>> for all <math|A\<in\>O<around*|(|n|)>>.
  Finally <dfn|<math|so<around*|(|n|)>>> is the set of all real antisymmetric
  matrices <math|A=-A<rsup|\<top\>>>.

  The distance of a matrix <math|A\<in\>\<bbb-R\><rsup|n\<times\>n>> to any
  of these sets <math|\<cal-G\>\<in\><around*|{|O<around*|(|n|)>,SO<around*|(|n|)>,so<around*|(|n|)>|}>>
  is given by

  <\equation*>
    dist <around*|(|A,\<cal-G\>|)>=<below|inf|S\<in\>\<cal-G\>>
    <around*|\||A-S|\|>.
  </equation*>

  From this definition and the triangle inequality it immediately follows
  that

  <\equation>
    <label|eq:tr-ineq-dist>dist <around*|(|A+B,\<cal-G\>|)>=<below|inf|S\<in\>\<cal-G\>>
    <around*|\||A+B-S|\|>\<leqslant\><around*|\||A|\|>+dist
    <around*|(|B,\<cal-G\>|)>.
  </equation>

  <\lemma>
    <label|lem:distance-to-antisymmetric>Let
    <math|A\<in\>\<bbb-R\><rsup|n\<times\>n>>. Then

    <\equation*>
      dist <around*|(|A,so<around*|(|n|)>|)>=<around*|\||A<rsub|s>|\|>.
    </equation*>
  </lemma>

  <\proof>
    Let <math|S\<in\>so<around*|(|n|)>>. Because taking the symmetric and
    antisymmetric parts of a matrix are linear operations we have by Lemma
    <reference|lem:frobenius-norm-splitting>:

    <\equation*>
      <around*|\||A-S|\|><rsup|2>=<around*|\||<around*|(|A-S|)><rsub|s>|\|><rsup|2>+<around*|\||<around*|(|A-S|)><rsub|a>|\|><rsup|2>=<around*|\||A<rsub|s>|\|><rsup|2>+<around*|\||A<rsub|a>-S|\|><rsup|2>.
    </equation*>

    But then

    <\equation*>
      dist <around*|(|A,so<around*|(|n|)>|)>=<below|inf|S\<in\>so<around*|(|n|)>>
      <around*|\||A-S|\|><rsup|2>=<around*|\||A<rsub|s>|\|><rsup|2>+<below|inf|S\<in\>so<around*|(|n|)>>
      <around*|\||A<rsub|a>-S|\|><rsup|2>=<around*|\||A<rsub|s>|\|><rsup|2>.
    </equation*>
  </proof>

  <\lemma>
    <label|lem:exponential-antisymmetric>Let <math|A\<in\>so<around*|(|n|)>>.
    Then <math|\<mathe\><rsup|A>> is a rotation.
  </lemma>

  <\proof>
    <todo|>
  </proof>

  <\proposition>
    <label|distance properties>Some properties of the distance to
    <math|SO<around*|(|n|)>>. Let <math|A\<in\>\<bbb-R\><rsup|n\<times\>n>>:

    <\enumerate-numeric>
      <item>For every rotation <math|R\<in\>SO<around*|(|n|)>>:

      <\equation>
        <label|prop:rotation-invariance>dist
        <around*|(|R*A,SO<around*|(|n|)>|)>=dist
        <around*|(|A,SO<around*|(|n|)>|)>.
      </equation>

      <item>

      <\equation>
        <label|prop:lower-bound>dist <around*|(|A,SO<around*|(|n|)>|)>\<geqslant\><around*|\||<around*|[|A|]>-I|\|>.
      </equation>

      <item>If <math|det A\<gtr\>0>, then equality holds:

      <\equation*>
        dist <around*|(|A,SO<around*|(|n|)>|)>=<around*|\||<around*|[|A|]>-I|\|>=dist
        <around*|(|<around*|[|A|]>,SO<around*|(|n|)>|)>.
      </equation*>
    </enumerate-numeric>
  </proposition>

  <\proof>
    Because <math|x\<mapsto\>x<rsup|2>> is monotone we may as well work with
    the squares of the norms.

    <with|font-shape|italic|1. >If <math|R,S\<in\>SO<around*|(|n|)>> then by
    the invariance of the norm under unitary transformations:

    <\equation*>
      <around*|\||R*A-S|\|>=<around*|\||R<rsup|\<top\>>*<around*|(|R*A-S|)>|\|>=<around*|\||A-R<rsup|\<top\>>*S|\|>
    </equation*>

    Now observe that for any rotation <math|R>, one has
    <math|SO<around*|(|n|)>=<around*|{|R<rsup|\<top\>>*S:S\<in\>SO<around*|(|n|)>|}>>,
    so that in fact

    <\equation*>
      dist <around*|(|R*A,SO<around*|(|n|)>|)>=<below|min|S\<in\>SO<around*|(|n|)>>
      <around*|\||R*A-S|\|>=<below|min|Q\<in\>SO<around*|(|n|)>>
      <around*|\||A-Q|\|>=dist <around*|(|A,SO<around*|(|n|)>|)>.
    </equation*>

    <with|font-shape|italic|2. >To prove <eqref|prop:lower-bound> we let
    <math|S\<in\>SO<around*|(|n|)>> be arbitrary and compute using the
    properties of the trace:

    <\eqnarray*>
      <tformat|<table|<row|<cell|<around*|\||A-S|\|><rsup|2>>|<cell|=>|<cell|tr
      <around*|[|<around*|(|A-S|)><rsup|\<top\>>*<around*|(|A-S|)>|]>>>|<row|<cell|>|<cell|=>|<cell|tr
      <around*|[|A<rsup|\<top\>>*A+S<rsup|\<top\>>*S-<around*|(|S<rsup|\<top\>>*A+A<rsup|\<top\>>*S|)>|]>>>|<row|<cell|>|<cell|=>|<cell|tr
      <around*|(|A<rsup|\<top\>>*A|)>+n-2*tr
      <around*|(|A<rsup|\<top\>>*S|)>.>>|<row|<cell|>|<cell|=>|<cell|tr
      <around*|(|A*A<rsup|\<top\>>|)>+n-2*tr
      <around*|(|A*S<rsup|\<top\>>|)>.>>>>
    </eqnarray*>

    Therefore

    <\equation*>
      <below|min|S\<in\>SO<around*|(|n|)>> <around*|\||A-S|\|><rsup|2>=tr
      <around*|(|A*A<rsup|\<top\>>|)>+n-2*<below|max|S\<in\>SO<around*|(|n|)>>
      tr <around*|(|A*S<rsup|\<top\>>|)>.
    </equation*>

    Now using again the properties of the trace we have

    <\equation>
      tr <around*|(|A*S<rsup|\<top\>>|)>\<leqslant\>tr
      <around*|(|<around*|[|A*S<rsup|\<top\>>|]>|)>=tr
      <around*|(|<around*|[|A|]>|)><label|trace-ineq>
    </equation>

    and consequently

    <\equation*>
      <below|min|S\<in\>SO<around*|(|n|)>>
      <around*|\||A-S|\|><rsup|2>\<geqslant\>tr
      <around*|(|A*A<rsup|\<top\>>|)>+n-2*tr <around*|(|<around*|[|A|]>|)>=tr
      <around*|(|<around*|[|A|]>-I|)><rsup|2>=<around*|\||<around*|[|A|]>-I|\|><rsup|2>.
    </equation*>

    <with|font-shape|italic|3. >Let <math|A=R*<around*|[|A|]>> be the polar
    decomposition of <math|A>. Then <math|<around*|[|A|]>=R<rsup|\<top\>>*A>
    and if <math|det A\<gtr\>0> then we know that
    <math|R\<in\>SO<around*|(|n|)>> and the following inequality holds

    <\equation*>
      tr <around*|(|<around*|[|A|]>|)>=tr <around*|(|R<rsup|\<top\>>*A|)>=tr
      <around*|(|A*R<rsup|\<top\>>|)>\<leqslant\><below|max|S\<in\>SO<around*|(|n|)>>
      tr <around*|(|A*S<rsup|\<top\>>|)>.
    </equation*>

    Consequently, using <eqref|trace-ineq> we have

    <\equation*>
      tr <around*|(|<around*|[|A|]>|)>=<below|max|S\<in\>SO<around*|(|n|)>>
      tr <around*|(|A*S<rsup|\<top\>>|)>
    </equation*>

    and the first equality is proved. We can prove the second with arguments
    analogous to the previous ones or we can use the polar decomposition and
    <eqref|prop:rotation-invariance>:

    <\equation*>
      dist <around*|(|A,SO<around*|(|n|)>|)>=dist
      <around*|(|<text|>R*<around*|[|A|]>,SO<around*|(|n|)>|)>=dist
      <around*|(|<around*|[|A|]>,SO<around*|(|n|)>|)>.
    </equation*>
  </proof>

  <subsubsection|A linearisation at the identity>

  <\proposition>
    Linearising the function <math|dist <around*|(|\<cdot\>,SO<around*|(|n|)>|)>>
    at the identity <math|I> yields:

    <\equation*>
      dist <around*|(|A,SO<around*|(|n|)>|)>=<around*|\||A<rsub|s>-I|\|>+\<cal-O\><around*|(|<around*|\||A-I|\|><rsup|2>|)>.
    </equation*>
  </proposition>

  <\proof>
    \;

    <\step|We may assume <math|<around*|\||A-I|\|>\<less\>\<varepsilon\>> for
    some <math|\<varepsilon\>\<gtr\>0>, and in particular <math|det
    A\<gtr\>0>>
      Note first that by the continuity of the determinant we may always find
      <math|\<varepsilon\>\<gtr\>0> such that
      <math|<around*|\||A-I|\|>\<less\>\<varepsilon\>> implies
      <math|<around*|\||det A-det I|\|>\<less\>1>, or <math|0\<less\>det
      A\<less\>2>. To prove now the statement we will show that
      <math|<around*|\||dist <around*|(|A,SO<around*|(|n|)>|)>-<around*|\||A<rsub|s>-I|\|>|\|>\<leqslant\>C*<around*|\||A-I|\|><rsup|2>>
      for some <math|C\<gtr\>0> when <math|<around*|\||A-I|\|>\<gtr\>\<varepsilon\>\<gtr\>0>.
      The main idea is that the growth of <math|<around*|\||A<rsub|s>-I|\|>>
      is linear in <math|<around*|\||A|\|>> and it is therefore possible to
      estimate it above by a multiple of <math|<around*|\||A-I|\|><rsup|2>>.

      On the one hand, repeated application of the triangle inequality
      yields:

      <\equation*>
        <around*|\||A<rsub|s>-I|\|>\<leqslant\><tfrac|1|2>*<around*|(|<around*|\||A<rsup|\<top\>>|\|>+<around*|\||A|\|>|)>+<around*|\||I|\|>=<around*|\||A|\|>+<around*|\||I|\|>.
      </equation*>

      On the other

      <\equation*>
        <around*|\||A<rsub|s>-I|\|>\<geqslant\><tfrac|1|2>*<around*|\||A<rsup|\<top\>>+A|\|>-<around*|\||I|\|>\<geqslant\><tfrac|1|<sqrt|2>>*<around*|\||A|\|>-<around*|\||I|\|>,
      </equation*>

      where the last inequality is due to

      <\equation*>
        <tfrac|1|2>*<around*|\||A<rsup|\<top\>>+A|\|>=<tfrac|1|2>*<sqrt|2*tr
        <around*|(|A<rsup|2>|)>+2*tr <around*|(|A<rsup|\<top\>>*A|)>>\<geqslant\><tfrac|<sqrt|2>|2>*<sqrt|tr
        <around*|(|A<rsup|\<top\>>*A|)>>=<tfrac|1|<sqrt|2>>*<around*|\||A|\|>.
      </equation*>

      By Proposition <reference|distance properties> above and the definition
      of the distance we have <math|<around*|\||<around*|[|A|]>-I|\|>\<leqslant\>dist
      <around*|(|A,SO<around*|(|n|)>|)>\<leqslant\><around*|\||A-I|\|>> and

      <\eqnarray*>
        <tformat|<table|<row|<cell|<wide*|<around*|\||<around*|[|A|]>-I|\|>-<around*|(|<around*|\||A|\|>+<around*|\||I|\|>|)>|\<wide-squnderbrace\>><rsub|m<rsub|1>>>|<cell|\<leqslant\>>|<cell|dist
        <around*|(|A,SO<around*|(|n|)>|)>-<around*|\||A<rsub|s>-I|\|>>>|<row|<cell|>|<cell|\<leqslant\>>|<cell|<wide*|<around*|\||A-I|\|>-<around*|(|<tfrac|1|<sqrt|2>>*<around*|\||A|\|>-<around*|\||I|\|>|)>|\<wide-squnderbrace\>><rsub|m<rsub|2>><rsub|>.>>>>
      </eqnarray*>

      So <math|<around*|\||dist <around*|(|A,SO<around*|(|n|)>|)>-<around*|\||A<rsub|s>-I|\|>|\|>\<leqslant\>max
      <around*|{|<around*|\||m<rsub|1>|\|>,<around*|\||m<rsub|2>|\|>|}>> and
      we want to show that this is of order
      <math|\<cal-O\><around*|(|<around*|\||A-I|\|><rsup|2>|)>>. More
      applications of the triangle inequality yield

      <\equation*>
        <around*|\||m<rsub|1>|\|>\<leqslant\><around*|\||A|\|>+<around*|\||<around*|[|A|]>|\|>+2*<around*|\||I|\|><above|=|<text|(<reference|ineq-a>)>>2*<around*|(|<around*|\||A|\|>+<around*|\||I|\|>|)><above|\<leqslant\>|<text|(<reference|ineq-b>)>>C<rsub|1>*<around*|\||A-I|\|><above|\<leqslant\>|<text|(<reference|ineq-c>)>>C<rsub|2>*<around*|\||A-I|\|><rsup|2>,
      </equation*>

      where:

      <\enumerate-alpha>
        <item><label|ineq-a>We use that <math|<around*|\||A|\|>=<around*|\||<around*|[|A|]>|\|>>.

        <item><label|ineq-b>We use that <math|<around*|\||A-I|\|>\<gtr\>\<varepsilon\>\<gtr\>0>:

        <\equation*>
          <around*|\||A|\|>\<leqslant\><around*|\||A-I|\|>+<around*|\||I|\|>\<leqslant\><choice|<tformat|<cwith|1|-1|1|1|cell-halign|r>|<table|<row|<cell|2*<around*|\||A-I|\|>>|<cell|<text|
          if >>|<cell|<around*|\||A-I|\|>\<geqslant\><around*|\||I|\|>,>>|<row|<cell|2*<around*|\||I|\|>=<dfrac|2*<around*|\||I|\|>|\<varepsilon\>>*\<varepsilon\>\<leqslant\>C*<around*|\||A-I|\|>>|<cell|<text|
          if >>|<cell|<around*|\||A-I|\|>\<less\><around*|\||I|\|>.>>>>>
        </equation*>

        <item><label|ineq-c>We use again <math|<around*|\||A-I|\|>\<gtr\>\<varepsilon\>>
        and consider the two cases where <math|<around*|\||A-I|\|>> is
        <math|\<leqslant\>1> or <math|\<gtr\>1>:

        If <math|\<varepsilon\><rsup|2>\<less\><around*|\||A-I|\|><rsup|2>\<less\><around*|\||A-I|\|>\<less\>1>
        then <math|<around*|\||A-I|\|>\<less\>1\<less\><frac|1|\<varepsilon\>>*<around*|\||A-I|\|><rsup|2>=:C*<around*|\||A-I|\|><rsup|2>>.

        If <math|1\<leqslant\><around*|\||A-I|\|>>, then
        <math|<around*|\||A-I|\|>\<leqslant\>C*<around*|\||A-I|\|><rsup|2>>
        with <math|C=1>.
      </enumerate-alpha>

      And using the same method we obtain

      <\equation*>
        <around*|\||m<rsub|2>|\|>\<leqslant\>2*<around*|\||A|\|>+2*<around*|\||I|\|><above|\<leqslant\>|<text|(<reference|ineq-b>)>>C<rsub|1>*<around*|\||A-I|\|><above|\<leqslant\>|<text|(<reference|ineq-c>)>>C<rsub|2>*<around*|\||A-I|\|><rsup|2>.
      </equation*>

      So indeed

      <\equation*>
        <around*|\||dist <around*|(|A,SO<around*|(|n|)>|)>-<around*|\||A<rsub|s>-I|\|>|\|>=\<cal-O\><around*|(|<around*|\||A-I|\|><rsup|2>|)>.
      </equation*>
    </step>

    <\step|Linearisation around <math|I>>
      The linearisation at <math|0> of the scalar function
      <math|x\<mapsto\><sqrt|1+x>> is

      <\equation*>
        <sqrt|1+x>-1=<frac|1|2>*x+\<cal-O\><around*|(|<around*|\||x|\|><rsup|2>|)>.
      </equation*>

      Letting <math|A=I+G> for some \Psmall\Q <math|G> and proceeding by
      analogy with this equation we find

      <\eqnarray*>
        <tformat|<table|<row|<cell|<sqrt|A<rsup|\<top\>>*A>-I>|<cell|=>|<cell|<sqrt|<around*|(|I+G|)><rsup|\<top\>>*<around*|(|I+G|)>>-I>>|<row|<cell|>|<cell|=>|<cell|<sqrt|I+<around*|(|G<rsup|\<top\>>*G+G<rsup|\<top\>>+G|)>>-I>>|<row|<cell|>|<cell|=>|<cell|<sqrt|I+X>-I>>|<row|<cell|>|<cell|=>|<cell|<frac|1|2>*<around*|(|G<rsup|\<top\>>*G+G<rsup|\<top\>>+G|)>+\<cal-O\><around*|(|<around*|\||<around*|(|G<rsup|\<top\>>*G+G<rsup|\<top\>>+G|)>|\|><rsup|2>|)>>>|<row|<cell|>|<cell|=>|<cell|<frac|1|2>*<around*|(|G<rsup|\<top\>>+G|)>+\<cal-O\><around*|(|<around*|\||G|\|><rsup|2>|)>>>|<row|<cell|>|<cell|=>|<cell|<frac|1|2>*<around*|(|A<rsup|\<top\>>+A|)>-I+\<cal-O\><around*|(|<around*|\||A-I|\|><rsup|2>|)>.>>>>
      </eqnarray*>

      Finally, because we have assumed that <math|det A\<gtr\>0> we may apply
      Proposition <reference|distance properties> above to conclude:

      <\equation*>
        dist <around*|(|A,SO<around*|(|n|)>|)>=<around*|\||A<rsub|s>-I|\|>+\<cal-O\><around*|(|<around*|\||A-I|\|><rsup|2>|)>.
      </equation*>
    </step>

    <subsubsection|The tangent space to <math|SO<around*|(|n|)>>><label|sec:tangent-space-so(n)>

    Consider the map <math|f:\<bbb-R\><rsup|n\<times\>n>\<rightarrow\>\<bbb-R\><rsup|n\<times\>n>>
    defined as <math|f<around*|(|A|)>=A<rsup|\<top\>>*A-I>. With the trivial
    localisations <math|\<phi\>:\<bbb-R\><rsup|n\<times\>n>\<rightarrow\>\<bbb-R\><rsup|n<rsup|2>>>
    we immediately see that <math|f> is differentiable because the components
    of <math|\<phi\>\<circ\>f\<circ\>\<phi\><rsup|-1>> are simply polynomial
    functions of degree 2. Therefore the differential map at some point
    <math|A> and evaluated at <math|B> exists and coincides with the
    directional derivative at <math|A> along <math|B>:

    <\eqnarray*>
      <tformat|<table|<row|<cell|\<delta\><rsub|B>f<around*|(|A|)>>|<cell|\<assign\>>|<cell|<below|lim|\<lambda\>\<rightarrow\>0>
      <frac|f<around*|(|A+\<lambda\>B|)>-f<around*|(|A|)>|\<lambda\>>>>|<row|<cell|>|<cell|=>|<cell|<below|lim|\<lambda\>\<rightarrow\>0>
      <frac|<around*|(|A+\<lambda\>B|)><rsup|\<top\>>*<around*|(|A+\<lambda\>B|)>-A<rsup|\<top\>>*A|\<lambda\>>>>|<row|<cell|>|<cell|=>|<cell|<below|lim|\<lambda\>\<rightarrow\>0>
      <frac|A<rsup|\<top\>>*A+\<lambda\><rsup|2>*B<rsup|\<top\>>*B+\<lambda\>*B<rsup|\<top\>>*A+\<lambda\>*A<rsup|\<top\>>*B-A<rsup|\<top\>>*A|\<lambda\>>>>|<row|<cell|>|<cell|=>|<cell|B<rsup|\<top\>>*A+A<rsup|\<top\>>*B.>>>>
    </eqnarray*>

    In particular, the differential map at the identity is given by:

    <\equation*>
      \<nabla\><rsub|I> f<around*|(|A|)>=A<rsup|\<top\>>+A.
    </equation*>

    Quite obviously <math|f<rsup|-1><around*|{|0|}>=O<around*|(|n|)>>, the
    set of orthogonal matrices. Because of the implicit function theorem
    <math|O<around*|(|n|)>> is then a manifold, and it can be shown that it
    has dimension <math|n*<around*|(|n-1|)>/2>. The tangent space to
    <math|O<around*|(|n|)>> at <math|I> is consequently given by

    <\equation*>
      T<rsub|I> O<around*|(|n|)>=ker \<nabla\><rsub|I><rsub|>f=<around*|{|A\<in\>\<bbb-R\><rsup|n\<times\>n>:A<rsup|\<top\>>+A=0|}>=so<around*|(|n|)>,
    </equation*>

    the set of antisymmetric matrices. Because <math|SO<around*|(|n|)>> is a
    subgroup of <math|O<around*|(|n|)>> we have <math|T<rsub|I>
    SO<around*|(|n|)>=T<rsub|I> O<around*|(|n|)>>

    <paragraph*|<todo|To do>>At any other point
    <math|B\<in\>SO<around*|(|n|)>>, the tangent space may be obtained as

    <\equation*>
      T<rsub|B> SO<around*|(|n|)>=B\<cdot\>so<around*|(|n|)>=<around*|{|B*A:A\<in\>so<around*|(|n|)>|}>=<around*|{|A*B:A\<in\>so<around*|(|n|)>|}>=so<around*|(|n|)>\<cdot\>B.
    </equation*>

    <paragraph*|Another way>Alternatively, we may consider vectors in the
    tangent space <math|T<rsub|I> SO<around*|(|n|)>> as derivatives
    <math|M=\<gamma\><rprime|'><around*|(|0|)>> of smooth curves
    <math|\<gamma\>:<around*|(|\<um\>\<delta\>,\<delta\>|)>\<rightarrow\>SO<around*|(|n|)>>
    such that <math|\<gamma\><around*|(|0|)>=I>. Then, because
    <math|\<gamma\><around*|(|t|)>\<in\>SO<around*|(|n|)>> one has
    <math|\<gamma\><around*|(|t|)>*\<gamma\><around*|(|t|)><rsup|\<top\>>=I>
    and differentiating <math|\<gamma\><rprime|'><around*|(|t|)>*\<gamma\><around*|(|t|)><rsup|\<top\>>+\<gamma\><around*|(|t|)>*\<gamma\><rprime|'><around*|(|t|)><rsup|\<top\>>=0>.
    But then, for <math|t=0>: <math|\<gamma\><rprime|'><around*|(|0|)>+\<gamma\><rprime|'><around*|(|t|)><rsup|\<top\>>=0>,
    i.e. <math|\<gamma\><rprime|'><around*|(|0|)>\<in\>so<around*|(|n|)>>.
    This proves that <math|T<rsub|I> SO<around*|(|n|)>\<subset\>so<around*|(|n|)>>
    and because both spaces have dimension <math|n*<around*|(|n-1|)>/2> the
    inclusion is actually an equality.
  </proof>

  <section|On quadratic forms>

  A <dfn|quadratic form> is a polynomial function in several variables whose
  terms have all degree 2 (it is <dfn|homogeneous>). First we collect a few
  elementary properties of these objects, then prove three lemmas related to
  the elastic energy densities that we consider and their linearisations.

  <\proposition>
    <label|pro:elementary-quadratic-forms>Let
    <math|Q:\<bbb-R\><rsup|n>\<rightarrow\>\<bbb-R\>> be a quadratic form:

    <\enumerate>
      <item>There exists a unique symmetric matrix
      <math|\<cal-Q\>\<in\>\<bbb-R\><rsub|sym><rsup|n\<times\>n>> such that
      <math|Q<around*|(|x|)>=x<rsup|\<top\>>*\<cal-Q\>*x>.

      <item>There exists a unique symmetric bilinear form
      <math|Q:\<bbb-R\><rsup|n>\<times\>\<bbb-R\><rsup|n>\<rightarrow\>\<bbb-R\>>
      such that <math|Q<around*|(|x|)>=Q<around*|[|x,x|]>>.\ 

      <item>The following identity holds:
      <math|Q<around*|[|x,y|]>=<frac|1|2><around*|(|Q<around*|(|x+y|)>-Q<around*|(|x|)>-Q<around*|(|y|)>|)>>.

      <item><label|pro:qf-psd-iff-conv><math|Q> is positive semidefinite
      (i.e. <math|Q<around*|(|x|)>\<geqslant\>0> for all <math|x\<neq\>0>)
      iff it is convex.

      <item><label|pro:qf-psd-over-ker-orth>If <math|Q> is positive
      semidefinite and not degenerate (i.e. <math|Q\<nequiv\>0>), then it is
      positive definite over <math|ker Q<rsup|\<perp\>>>.

      <item><label|pro:qf-lower-upper-bounds>There exists a constant
      <math|M\<gtr\>0> such that <math|Q<around*|(|x|)>\<leqslant\>M*<around*|\||x|\|><rsup|2>>
      for all <math|x\<in\>\<bbb-R\><rsup|n>>. If in addition <math|Q> is
      positive definite (i.e. <math|Q<around*|(|x|)>\<gtr\>0> for all
      <math|x\<neq\>0>), then there exists a constant <math|m\<gtr\>0> such
      that <math|Q<around*|(|x|)>\<geqslant\>m*<around*|\||x|\|><rsup|2>> for
      all <math|x\<in\>\<bbb-R\><rsup|n>>.
    </enumerate>
  </proposition>

  <\proof>
    <with|font-shape|italic|1, 2, 3. >Either of the first two statements may
    be taken as a definition for quadratic form over <math|\<bbb-R\><rsup|n>>
    and the third one is just a simple computation. Notice that we use the
    number of arguments (and the sort of bracket) to distinguish between the
    quadratic form <math|Q<around*|(|\<cdot\>|)>> and the bilinear form
    <math|Q<around*|[|\<cdot\>,\<cdot\>|]>>.

    <with|font-shape|italic|<no-indent><reference|pro:qf-psd-iff-conv>.> This
    is immediate using the characterisation of convex functions with their
    Hessian: Fix any <math|x\<in\>\<bbb-R\><rsup|n>>. The first derivative is
    <math|\<nabla\>Q<around*|(|x|)><around*|[|y|]>=2*Q<around*|[|x,y|]>> and
    the second one is the constant (as a function of <math|x>) bilinear map
    <math|\<nabla\><rsup|2> Q<around*|(|x|)><around*|[|y,z|]>=Q<around*|[|y,z|]>=y<rsup|\<top\>>*\<cal-Q\>*z>,
    where <math|\<cal-Q\>> is the symmetric matrix associated to <math|Q>. If
    <math|Q> is positive semidefinite, so is <math|\<cal-Q\>> and <math|Q> is
    convex. The reciprocal is then obvious.

    <no-indent><with|font-shape|italic|<reference|pro:qf-psd-over-ker-orth>.>
    This property follows after a coordinate transformation: because
    <math|\<cal-Q\>> is symmetric, there exists an orthogonal matrix <math|P>
    such that <math|<wide|\<cal-Q\>|~>\<assign\>P*\<cal-Q\>*P<rsup|\<top\>>=diag<around*|(|\<lambda\><rsub|1>,\<ldots\>,\<lambda\><rsub|n>|)>>
    with <math|0\<leqslant\>\<lambda\><rsub|i>\<in\>\<sigma\><around*|(|\<cal-Q\>|)>>
    the spectrum of <math|\<cal-Q\>>. Define <math|<wide|Q|~>> to be the
    quadratic form associated to <math|<wide|\<cal-Q\>|~>>. Then for any
    <math|<wide|x|~>=P*x> in the new coordinates:

    <\equation*>
      <wide|\<cal-Q\>|~><around*|(|<wide|x|~>|)>=<around*|(|P*x|)><rsup|\<top\>>*<around*|(|P*\<cal-Q\>*P<rsup|\<top\>>|)>*<around*|(|P*x|)>=x<rsup|\<top\>>*\<cal-Q\>*x=Q<around*|(|x|)>.
    </equation*>

    Now notice that we can build a basis for <math|\<cal-N\>\<assign\>ker Q>
    consisting of eigenvectors of <math|\<cal-Q\>>, whose corresponding
    eigenvalues, and only those, will be zero. Without loss of generality
    assume the first <math|j> to be zero and let <math|\<lambda\><rsub|j+1>>
    be the smallest nonzero eigenvalue of <math|\<cal-Q\>>. Take any
    <math|x\<in\>\<cal-N\><rsup|\<perp\>>>. We have

    <\equation*>
      Q<around*|(|x|)>=<wide|Q|~><around*|(|<wide|x|~>|)>\<geqslant\>\<lambda\><rsub|j+1>*<around*|(|<wide|x|~><rsub|j+1><rsup|2>+\<cdots\>+<wide|x|~><rsub|n><rsup|2>|)>=\<lambda\><rsub|j+1>*<around*|\||P*x|\|><rsup|2>=\<lambda\><rsub|j+1>*<around*|\||x|\|><rsup|2>.
    </equation*>

    <no-indent><reference|pro:qf-lower-upper-bounds>. Define

    <\equation*>
      M\<assign\><below|max|<around*|\||x|\|>=1>
      Q<around*|(|x|)><space|1em><text|and><space|1em>m\<assign\><below|min|<around*|\||x|\|>=1>
      Q<around*|(|x|)>.
    </equation*>

    And notice that for any <math|x\<in\>\<bbb-R\><rsup|n>>:
    <math|Q<around*|(|x|)>=<around*|\||x|\|><rsup|2>*Q<around*|(|x/<around*|\||x|\|>|)>>.
  </proof>

  <\lemma>
    <label|lem:relaxation-Q3>For every <math|t\<in\><around*|(|<frac*|-1|2>,<frac*|1|2>|)>>
    let <math|Q<rsub|3><around*|(|t,\<cdot\>|)>> be a positive semidefinite
    quadratic form in <math|\<bbb-R\><rsup|3\<times\>3>> and define

    <\equation*>
      Q<rsub|2><around*|(|t,G|)>\<assign\><below|min|c\<in\>\<bbb-R\><rsup|3>>
      Q<rsub|3><around*|(|t,<wide|G|^>+c\<otimes\>e<rsub|3>|)>,<text| for all
      >G\<in\>\<bbb-R\><rsup|2\<times\>2>,
    </equation*>

    where <math|<wide|G|^>> is the matrix in
    <math|\<bbb-R\><rsup|3\<times\>3>> given by
    <math|<wide|G|^>\<assign\>G<rsub|\<alpha\>\<nocomma\>\<beta\>>*e<rsub|\<alpha\>>\<otimes\>e<rsub|\<beta\>>>
    for <math|\<alpha\>,\<beta\>\<in\><around*|{|1,2|}>> and
    <math|e<rsub|1>,e<rsub|2>\<in\>\<bbb-R\><rsup|3>> are the first two
    standard basis vectors. Then <math|Q<rsub|2><around*|(|t,\<cdot\>|)>> is
    a positive semidefinite quadratic form and there exists a linear map
    <math|\<cal-L\><around*|(|t,\<cdot\>|)>:\<bbb-R\><rsup|2\<times\>2>\<rightarrow\>\<bbb-R\><rsup|3>>
    such that

    <\equation*>
      Q<rsub|2><around*|(|t,G|)>=Q<rsub|3><around*|(|t,<wide|G|^>+\<cal-L\><around*|(|t,G|)>\<otimes\>e<rsub|3>|)>
    </equation*>

    for all <math|G\<in\>\<bbb-R\><rsup|2\<times\>2>>.
  </lemma>

  <\proof>
    Fix some matrix <math|G\<in\>\<bbb-R\><rsup|2\<times\>2>.> We omit the
    parameter <math|t> for brevity, but all the statements below apply
    pointwise. By convexity a critical point of <math|Q<rsub|3>> is a
    minimiser and the same is true of the restrictions to the affine
    subspaces

    <\equation*>
      <around*|{|<wide|G|^>+c\<otimes\>e<rsub|3>:c\<in\>\<bbb-R\><rsup|3>|}>=<around*|{|<with|math-display|false|<matrix|<tformat|<table|<row|<cell|G<rsub|1\<nocomma\>1>>|<cell|G<rsub|1\<nocomma\>2>>|<cell|c<rsub|1>>>|<row|<cell|G<rsub|2\<nocomma\>1>>|<cell|G<rsub|2\<nocomma\>2>>|<cell|c<rsub|2>>>|<row|<cell|0>|<cell|0>|<cell|c<rsub|3>>>>>>>:c<rsub|i>\<in\>\<bbb-R\>|}>\<simeq\>\<bbb-R\><rsup|3>.
    </equation*>

    Therefore, given any <math|G\<in\>\<bbb-R\><rsup|2\<times\>2>>, finding
    the optimal <math|c<rprime|\<star\>>=c<rsub|min><around*|(|<wide|G|^>|)>>
    in the corresponding subspace is equivalent to solving for
    <math|c<rsup|\<star\>>> in

    <\equation>
      <label|eq:der=0><frac|\<partial\> Q<rsub|3>|\<partial\>
      c><around*|(|<wide|G|^>+c<rprime|\<star\>>\<otimes\>e<rsub|3>|)>=<wide|0|\<vect\>>
    </equation>

    In fact, we prove that <math|c<rprime|\<star\>>=\<cal-L\><around*|(|G|)>>
    for some linear function <math|\<cal-L\>:\<bbb-R\><rsup|2\<times\>2>\<rightarrow\>\<bbb-R\><rsup|3>>.
    Once this is established, we can define the linear map
    <math|\<phi\><around*|(|G|)>\<assign\><wide|G|^>+\<cal-L\><around*|(|G|)>\<otimes\>e<rsub|3>>
    and <math|Q<rsub|2><around*|[|A,B|]>\<assign\>Q<rsub|3><around*|[|\<phi\><around*|(|A|)>,\<phi\><around*|(|B|)>|]>>,
    where <math|Q<rsub|3><around*|[|\<cdot\>,\<cdot\>|]>> is the unique
    symmetric bilinear form associated with <math|Q<rsub|3>>. Then
    <math|Q<rsub|2><around*|(|G|)>=Q<rsub|3><around*|(|\<phi\><around*|(|G|)>|)>=Q<rsub|3><around*|[|\<phi\><around*|(|G|)>,\<phi\><around*|(|G|)>|]>=Q<rsub|2><around*|[|G,G|]>>
    and by linearity of <math|\<phi\>>, this is a bilinear map. Consequently
    <math|Q<rsub|2><around*|(|G|)>> is a quadratic form which is additionally
    positive semidefinite by construction: <math|Q<rsub|2><around*|(|G|)>=min
    Q<rsub|3><around*|(|<wide|G|^>+c\<otimes\>e<rsub|3>|)>\<geqslant\>0>.

    We need only show that <math|\<cal-L\>> exists and is linear, but instead
    of computing the derivative in <eqref|eq:der=0>, we can use the
    directional derivatives at <math|<wide|G|^>+c\<otimes\>e<rsub|3>> in
    direction <math|h\<in\>\<bbb-R\><rsup|3>>. Because

    <\equation*>
      Q<rsub|3><around*|(|<wide|G|^>+<around*|(|c+h|)>\<otimes\>e<rsub|3>|)>=Q<rsub|3><around*|(|<wide|G|^>+c\<otimes\>e<rsub|3>|)>+<wide*|Q<rsub|3><around*|(|h\<otimes\>e<rsub|3>|)>|\<wide-squnderbrace\>><rsub|=o<around*|(|<around*|\||h|\|><rsup|2>|)>>+2*Q<rsub|3><around*|[|<wide|G|^>+c\<otimes\>e<rsub|3>,h\<otimes\>e<rsub|3>|]>,
    </equation*>

    we have:

    <\equation*>
      <frac|\<partial\> Q<rsub|3>|\<partial\>
      c><around*|(|<wide|G|^>+c\<otimes\>e<rsub|3>|)><around*|[|h|]>=2*Q<rsub|3><around*|[|<wide|G|^>+c\<otimes\>e<rsub|3>,h\<otimes\>e<rsub|3>|]><text|
      for every >h\<in\>\<bbb-R\><rsup|3>.
    </equation*>

    The condition that <math|c<rprime|\<star\>>> fulfils is therefore

    <\equation*>
      Q<rsub|3><around*|[|<wide|G|^>+c<rprime|\<star\>>\<otimes\>e<rsub|3>,h\<otimes\>e<rsub|3>|]>=0<text|
      for every >h\<in\>\<bbb-R\><rsup|3>.
    </equation*>

    Let now <math|G<rsub|1>,\<ldots\>,G<rsub|4>\<in\>\<bbb-R\><rsup|2\<times\>2>>
    be a basis. As argued above, to each one of the <math|G<rsub|i>>
    corresponds by convexity a unique <math|c<rprime|\<star\>><rsub|i>>. Let
    now be <math|h\<in\>\<bbb-R\><rsup|3>> and
    <math|G=<with|math-display|false|<big|sum><rsub|i>\<alpha\><rsub|i>>*G<rsub|i>,\<alpha\><rsub|i>\<in\>\<bbb-R\>,i\<in\><around*|{|1,\<ldots\>,4|}>>
    be arbitrary. We check that <math|\<cal-L\><around*|(|G|)>=c<rsup|\<star\>>>
    equals <math|<with|math-display|false|<big|sum><rsub|i>\<alpha\><rsub|i>>*\<cal-L\><around*|(|G<rsub|i>|)>=<with|math-display|false|<big|sum><rsub|i>\<alpha\><rsub|i>>*c<rsup|\<star\>><rsub|i>>.
    From the previous equation we have on the one hand:

    <\equation*>
      0=Q<rsub|3><around*|[|<wide|G|^><rsub|i>+c<rsub|i><rprime|\<star\>>\<otimes\>e<rsub|3>,h\<otimes\>e<rsub|3>|]>=<with|math-display|false|<big|sum><rsub|i>\<alpha\><rsub|i>>*Q<rsub|3><around*|[|<wide|G|^><rsub|i>+c<rsub|i><rprime|\<star\>>\<otimes\>e<rsub|3>,h\<otimes\>e<rsub|3>|]>.
    </equation*>

    And on the other:

    <\equation*>
      0=Q<rsub|3><around*|[|<with|math-display|false|<big|sum><rsub|i>\<alpha\><rsub|i>>*<wide|G|^><rsub|i>+c<rprime|\<star\>>\<otimes\>e<rsub|3>,h\<otimes\>e<rsub|3>|]>.
    </equation*>

    Equating both and cancelling the <math|<big|sum><rsub|i>\<alpha\><rsub|i>*<wide|G|^><rsub|i>>
    we obtain

    <\equation*>
      0=Q<rsub|3><around*|[|<with|math-display|false|<big|sum><rsub|i>\<alpha\><rsub|i>>*c<rsub|i><rsup|\<star\>>\<otimes\>e<rsub|3>-c<rprime|\<star\>>\<otimes\>e<rsub|3>,h\<otimes\>e<rsub|3>|]>.
    </equation*>

    Since <math|h> was arbitrary, this concludes the proof and we have a
    linear map <math|G\<mapsto\>c<rprime|\<star\>>=\<cal-L\><around*|(|G|)>>.
  </proof>

  <\lemma>
    <label|lem:Q3-Q2-psd-conv-anti>Fix <math|t\<in\><around*|(|<frac*|-1|2>,<frac*|1|2>|)>>.
    Let <math|Q<rsub|3><around*|(|t,F|)>\<assign\>D<rsup|2>
    W<rsub|0><around*|(|t,I|)><around*|[|F,F|]>> with <math|W<rsub|0>>
    fulfilling the Assumptions <reference|main-assumptions> and define the
    relaxation <math|Q<rsub|2><around*|(|t,\<cdot\>|)>> as in Lemma
    <reference|lem:relaxation-Q3>:

    <\equation*>
      Q<rsub|2><around*|(|t,G|)>\<assign\><below|min|c\<in\>\<bbb-R\><rsup|3>>
      Q<rsub|3><around*|(|t,<wide|G|^>+c\<otimes\>e<rsub|3>|)>,<text| for all
      >G\<in\>\<bbb-R\><rsup|2\<times\>2>,
    </equation*>

    where <math|<wide|G|^>> is the matrix in
    <math|\<bbb-R\><rsup|3\<times\>3>> given by
    <math|<wide|G|^>\<assign\>G<rsub|\<alpha\>\<nocomma\>\<beta\>>*e<rsub|\<alpha\>>\<otimes\>e<rsub|\<beta\>>>
    for <math|\<alpha\>,\<beta\>\<in\><around*|{|1,2|}>> and
    <math|e<rsub|1>,e<rsub|2>\<in\>\<bbb-R\><rsup|3>> are the standard basis
    vectors. Then it holds that both <math|Q<rsub|3><around*|(|t,\<cdot\>|)>>
    and <math|Q<rsub|2><around*|(|t,\<cdot\>|)>>

    <\enumerate>
      <item>are positive semidefinite (hence convex), and

      <item>vanish on antisymmetric matrices.
    </enumerate>
  </lemma>

  <\proof>
    \;

    <no-indent><em|1.> Positive semidefiniteness of
    <math|Q<rsub|2><around*|(|t,\<cdot\>|)>> follows directly from
    <math|Q<rsub|3><around*|(|t,\<cdot\>|)>> having this property since
    <math|Q<rsub|2><around*|(|t,G|)>=min Q<rsub|3><around*|(|t,\<ldots\>|)>\<geqslant\>0>.
    To prove that <math|Q<rsub|3><around*|(|t,\<cdot\>|)>> is positive
    semidefinite simply notice that <math|Q<rsub|3><around*|(|t,\<cdot\>|)>=D<rsup|2>W<rsub|0><around*|(|t,I|)>>,
    a positive semidefinite matrix because all rotations are minimisers of
    <math|W<rsub|0>> by Assumption <reference|main-assumptions>.<reference|property:energy-well-growth-below>.

    <no-indent><em|2.> Let <math|A=-A<rsup|\<top\>>\<in\>\<bbb-R\><rsup|n\<times\>n>,t\<in\><around*|(|<frac*|-1|2>,<frac*|1|2>|)>>
    and <math|0\<less\>\<varepsilon\>\<ll\>1>. On the one hand:

    <\eqnarray*>
      <tformat|<table|<row|<cell|W<rsub|0><rsub|><around*|(|t,I+\<varepsilon\>*A|)>>|<cell|=>|<cell|W<rsub|0><around*|(|t,I|)>+D\<nospace\>W<rsub|0><around*|(|t,I|)><around*|[|\<varepsilon\>*A|]>+<frac|1|2>*D<rsup|2>W<rsub|0><around*|(|t,I|)><around*|[|\<varepsilon\>*A,\<varepsilon\>*A|]>+o<around*|(|\<varepsilon\><rsup|2>|)>>>|<row|<cell|>|<cell|=>|<cell|<frac|\<varepsilon\><rsup|2>|2>*Q<rsub|3><around*|(|t,A|)>+o<around*|(|\<varepsilon\><rsup|2>|)>.>>>>
    </eqnarray*>

    On the other hand, letting <math|F> be the projection of
    <math|I+\<varepsilon\>*A> onto <math|SO<around*|(|n|)>> and
    <math|G=F-<around*|(|I+\<varepsilon\>*A|)>> one has, using Proposition
    <reference|distance properties> with <math|det<around*|(|I+\<varepsilon\>*A|)>\<gtr\>0>
    for <math|\<varepsilon\>\<ll\>1> and a linearisation of the square root:

    <\eqnarray*>
      <tformat|<table|<row|<cell|<around*|\||G|\|>>|<cell|=>|<cell|dist<around*|(|I+\<varepsilon\>*A,SO<around*|(|n|)>|)>>>|<row|<cell|>|<cell|=>|<cell|<around|\||<sqrt|<around*|(|I+\<varepsilon\>*A|)><rsup|\<top\>>*<around*|(|I+\<varepsilon\>*A|)>>-I|\|>>>|<row|<cell|>|<cell|=>|<cell|<around|\||<sqrt|I+\<varepsilon\><rsup|2>*A<rsup|\<top\>>*A>-I|\|>>>|<row|<cell|>|<cell|=>|<cell|<around|\||I+<frac*|1|2>*\<varepsilon\><rsup|2>*A<rsup|\<top\>>*A+o<around*|(|\<varepsilon\><rsup|2>|)>-I|\|>>>|<row|<cell|>|<cell|=>|<cell|o<around*|(|\<varepsilon\><rsup|2>|)>.>>>>
    </eqnarray*>

    <big-figure|<with|gr-mode|<tuple|group-edit|move>|gr-frame|<tuple|scale|1.00006cm|<tuple|0.345918gw|32668tmpt>>|gr-geometry|<tuple|geometry|0.665032par|0.155636par|center>|gr-grid|<tuple|empty>|gr-grid-old|<tuple|cartesian|<point|0|0>|1>|gr-edit-grid-aspect|<tuple|<tuple|axes|none>|<tuple|1|none>|<tuple|10|none>>|gr-edit-grid|<tuple|empty>|gr-edit-grid-old|<tuple|cartesian|<point|0|0>|1>|gr-arrow-begin|\<less\>|gr-arrow-end|\<gtr\>|gr-line-width|0.5ln|gr-dash-style|10|gr-transformation|<tuple|<tuple|1.0|0.0|0.0|0.0>|<tuple|0.0|0.980066577841242|0.198669330795061|0.0>|<tuple|0.0|-0.198669330795061|0.980066577841242|0.0>|<tuple|0.0|0.0|0.0|1.0>>|<graphics||<point|-0.938782315207416|0.771439759477786>|<math-at|<around*|\||G|\|>\<sim\>\<varepsilon\><rsup|2>|<point|-2.23797769561725|0.12100148084366>>|<math-at|I+\<varepsilon\>*A|<point|-0.939218367272191|1.07143944257528>>|<with|arrow-end|\<gtr\>|dash-style|10|line-width|0.5ln|arrow-begin|\<less\>|<line|<point|-0.937328808324832|-0.228559184180527>|<point|-0.938782315207416|0.771439759477786>>>|<arc|<point|-0.937328808324832|-0.228559184180527>|<point|1.06121557210921|0.774346773242954>|<point|3.06266696630842|-0.222745156650191>>|<line|<point|-1.93878125886573|0.769986252595202>|<point|4.06121240308415|0.778707293890706>>|<math-at|SO<around*|(|n|)>|<point|3.17529343425536|-0.4659754533228>>|<point|1.06121557210921|0.774346773242954>|<math-at|I+so<around*|(|n|)>|<point|3.7681876492558|0.914923764645806>>|<math-at|I|<point|1.20546721189106|0.953868896378233>>>>|The
    proof of Lemma <reference|lem:Q3-Q2-psd-conv-anti>.b.>

    Therefore:

    <\eqnarray*>
      <tformat|<table|<row|<cell|W<rsub|0><rsub|><around*|(|t,I+\<varepsilon\>*A|)>>|<cell|=>|<cell|<wide*|W<rsub|0><around*|(|t,F|)>|\<wide-squnderbrace\>><rsub|=0>+<wide*|D\<nospace\>W<rsub|0><around*|(|t,F|)>|\<wide-squnderbrace\>><rsub|=0><around*|[|G|]>+<frac|1|2>*D<rsup|2>W<rsub|0><around*|(|t,F|)><around*|[|G,G|]>+o<around*|(|<around*|\||G|\|><rsup|2>|)>>>|<row|<cell|>|<cell|=>|<cell|o<around*|(|\<varepsilon\><rsup|4>|)>,>>>>
    </eqnarray*>

    where we used the facts that <math|D<rsup|2>W<rsub|0><around*|(|t,F|)><around*|[|G,G|]>=D<rsup|2>W<rsub|0><around*|(|t,I|)><around*|[|G*F<rsup|-1>,G*F<rsup|-1>|]>=Q<rsub|3><around*|(|t,G*F<rsup|-1>|)>>
    and by Assumption \ <reference|main-assumptions>.<reference|assumption:Q3-ess-bounded>
    there exists some <math|M\<in\>\<bbb-R\><rsup|9\<times\>9>> such that for
    a.e. <math|t>:\ 

    <\eqnarray*>
      <tformat|<table|<row|<cell|<around*|\||Q<rsub|3><around*|(|t,G*F<rsup|-1>|)>|\|>>|<cell|\<leqslant\>>|<cell|<around*|\||<around*|(|G*F<rsup|-1>|)><rsup|\<top\>>*M*<around*|(|G*F<rsup|-1>|)>|\|>>>|<row|<cell|>|<cell|=>|<cell|<around*|\||F<rsup|-\<top\>>*<around*|(|G<rsup|\<top\>>*M*G|)>*F<rsup|-1>|\|>>>|<row|<cell|>|<cell|=>|<cell|<around*|\||G<rsup|\<top\>>*M*G|\|>>>|<row|<cell|>|<cell|\<sim\>>|<cell|<around*|\||G|\|><rsup|2>>>>>
    </eqnarray*>

    But then, by the previous result and dividing by
    <math|\<varepsilon\><rsup|2>>:

    <\equation*>
      o<around*|(|\<varepsilon\><rsup|4>|)>=<frac|\<varepsilon\><rsup|2>|2>*Q<rsub|3><around*|(|t,A|)>+o<around*|(|\<varepsilon\><rsup|2>|)>\<Rightarrow\>Q<rsub|3><around*|(|t,A|)>=0.
    </equation*>
  </proof>

  <\lemma>
    <label|lem:q3-q2-uniform-lower-bound>There exist constants
    <math|c<rsub|1>,c<rsub|2>\<gtr\>0> such that for all
    <math|F\<in\>\<bbb-R\><rsup|3\<times\>3><rsub|sym>,G\<in\>\<bbb-R\><rsup|2\<times\>2><rsub|sym>>
    it holds that

    <\equation*>
      Q<rsub|3><around*|(|t,F|)>\<geqslant\>c<rsub|1>*<around*|\||F|\|><rsup|2>
    </equation*>

    and

    <\equation*>
      Q<rsub|2><around*|(|t,G|)>\<geqslant\>c<rsub|2>*<around*|\||G|\|><rsup|2>
    </equation*>

    uniformly in <math|t\<in\><around*|(|<frac*|-1|2>,<frac*|1|2>|)>>.\ 
  </lemma>

  <\proof>
    Without loss of generality we can assume <math|<around*|\||F|\|>=1>. Fix
    any <math|t\<in\><around*|(|<frac*|-1|2>,<frac*|1|2>|)>> and
    <math|1\<gg\>s\<gtr\>0> and use Assumptions
    <reference|main-assumptions>.<reference|assumption:modulus> and
    <reference|main-assumptions>.<reference|property:energy-well-growth-below>
    to compute

    <\eqnarray*>
      <tformat|<table|<row|<cell|<tfrac|1|2>*Q<rsub|3><around*|(|t,s*F|)>>|<cell|\<geqslant\>>|<cell|W<rsub|0><around*|(|t,I+s*F|)>-\<omega\><around*|(|s|)>>>|<row|<cell|>|<cell|\<geqslant\>>|<cell|c<rsub|1>*dist<rsup|2><around*|(|I+s*F,SO<around*|(|3|)>|)>-\<omega\><around*|(|s|)>>>|<row|<cell|>|<cell|=>|<cell|c<rsub|1>*<around*|\||s*F|\|><rsup|2>-\<omega\><around*|(|s|)>.>>>>
    </eqnarray*>

    Dividing both sides by <math|s<rsup|2>> and letting
    <math|s\<rightarrow\>0> we obtain the first statement.

    The second one holds by virtue of <math|Q<rsub|2>> being a minimal value
    of <math|Q<rsub|3>> over a subset of <math|\<bbb-R\><rsup|3\<times\>3><rsub|sym>>.
  </proof>

  <\lemma>
    <label|lem:l-bounded>Let <math|m\<gtr\>0> and
    <math|B<around*|(|m|)>\<assign\><around*|{|A\<in\>\<bbb-R\><rsup|2\<times\>2><rsub|sym>:<around*|\||A|\|>\<leqslant\>m|}>>.
    Then

    <\equation*>
      <around*|\||\<cal-L\><around*|(|t,A|)>|\|>\<leqslant\>C<around*|(|m|)><text|
      for all >A\<in\>B<around*|(|m|)><text| uniformly in
      >t\<in\><around*|(|<frac*|-1|2>,<frac*|1|2>|)>.
    </equation*>
  </lemma>

  <\proof>
    This is an immediate consequence of the uniform bound of Lemma
    <reference|lem:q3-q2-uniform-lower-bound>: we have for all
    <math|<around*|\||A|\|>\<leqslant\>m>

    <\equation*>
      Q<rsub|3><around*|(|t,<wide|A|^>+\<cal-L\><around*|(|t,A|)>\<otimes\>e<rsub|3>|)>\<gtrsim\><around*|\||<wide|A|^>+\<cal-L\><around*|(|t,A|)>\<otimes\>e<rsub|3>|\|><rsup|2>\<gtrsim\><around*|\||<wide|A|^>|\|><rsup|2>+<around*|\||\<cal-L\><around*|(|t,A|)>\<otimes\>e<rsub|3>|\|><rsup|2>,
    </equation*>

    and the statement follows because <math|Q<rsub|3>\<in\>L<rsup|\<infty\>><around*|(|<around*|(|<frac*|-1|2>,<frac*|1|2>|)>;\<bbb-R\><rsup|9\<times\>9>|)>>.
  </proof>

  <\lemma>
    <label|lem:q2-scalar-product>Fix <math|t\<in\><around*|(|<frac*|-1|2>,<frac*|1|2>|)>>.
    Let <math|Q<rsub|3>=Q<rsub|3><around*|(|t,\<cdot\>|)>\<assign\>D<rsup|2>
    W<rsub|0><around*|(|I|)>> with <math|W<rsub|0>> fulfilling the
    Assumptions <reference|main-assumptions>. The relaxation
    <math|Q<rsub|2>=Q<rsub|2><around*|(|t,\<cdot\>|)>> from Lemma
    <reference|lem:relaxation-Q3> defines a scalar product in
    <math|L<rsup|2><around*|(|\<omega\>;\<bbb-R\><rsup|2\<times\>2><rsub|sym>|)>>:

    <\equation*>
      <around*|\<langle\>|A,B|\<rangle\>><rsub|Q<rsub|2>>\<assign\><big|int><rsub|\<omega\>>Q<rsub|2><around*|[|A,B|]>*\<mathd\>x.
    </equation*>

    Therefore for any <math|A,B\<in\>L<rsup|2><around*|(|\<omega\>;\<bbb-R\><rsup|2\<times\>2><rsub|sym>|)>>
    and <math|\<varepsilon\>\<gtr\>0> the following Cauchy inequalities hold:

    <\equation>
      <label|eq:cauchy-q2><around*|\<langle\>|A,B|\<rangle\>><rsub|Q<rsub|2>>\<leqslant\><frac|1|2>*<around*|\<langle\>|A,A|\<rangle\>><rsub|Q<rsub|2>>+<frac|1|2>*<around*|\<langle\>|B,B|\<rangle\>><rsub|Q<rsub|2>>.
    </equation>

    <\equation>
      <label|eq:eps-cauchy-q2><around*|\||<around*|\<langle\>|A,B|\<rangle\>><rsub|Q<rsub|2>>|\|>\<leqslant\>\<varepsilon\>*<around*|\<langle\>|A,A|\<rangle\>><rsub|Q<rsub|2>>+<frac|1|4*\<varepsilon\>>*<around*|\<langle\>|B,B|\<rangle\>><rsub|Q<rsub|2>>.
    </equation>
  </lemma>

  <\proof>
    <math|<around*|\<langle\>|\<cdot\>,\<cdot\>|\<rangle\>><rsub|Q<rsub|2>>>
    is by construction bilinear and symmetric and it is positive definite on
    <math|L<rsup|2><around*|(|\<omega\>;\<bbb-R\><rsup|2\<times\>2><rsub|sym>|)>>
    by Lemma <reference|lem:Q3-Q2-psd-conv-anti>. Both inequalities are
    standard: for the first one use <math|0\<leqslant\><around*|\<langle\>|A-B,A-B|\<rangle\>><rsub|Q<rsub|2>>=<around*|\<langle\>|A,A|\<rangle\>><rsub|Q<rsub|2>>+<around*|\<langle\>|B,B|\<rangle\>><rsub|Q<rsub|2>>-2*<around*|\<langle\>|A,B|\<rangle\>>>;
    for the second one write <math|<around*|\<langle\>|A,B|\<rangle\>><rsub|Q<rsub|2>>=<around*|\<langle\>|<around*|(|2*\<varepsilon\>|)><rsup|1/2>*A,<around*|(|2*\<varepsilon\>|)><rsup|-1/2>*B|\<rangle\>><rsub|Q<rsub|2>>\<leqslant\><frac|1|2>*<around*|(|2*\<varepsilon\>|)>*<around*|\<langle\>|A,A|\<rangle\>><rsub|Q<rsub|2>>+<frac|1|2>*<around*|(|2*\<varepsilon\>|)><rsup|-1>*<around*|\<langle\>|B,B|\<rangle\>><rsub|Q<rsub|2>>>.
  </proof>

  <section|On geometric rigidity and Korn's
  inequality><label|sec:geometric-rigidity-korn>

  In linear elasticity, the direct method of the calculus of variations is
  typically applied to prove existence of minimisers. The proof uses Korn's
  first inequalities to obtain bounds on infimizing sequences in order to
  extract (weakly) convergent subsequences, then some property of the space
  of admissible functions is invoked to show that the limit remains in it
  (e.g. convexity).

  Recall that the tangent space to <math|SO<around*|(|n|)>> at the identity
  is the space <math|so<around*|(|n|)>\<assign\>\<bbb-R\><rsup|n\<times\>n><rsub|skew>>
  of the skew symmetric matrices (see Section
  <reference|sec:tangent-space-so(n)>), so a way to linearise the distance to
  <math|SO<around*|(|n|)>> is to consider the distance to
  <math|so<around*|(|n|)>>. In Lemma <reference|lem:distance-to-antisymmetric>
  it is shown that:

  <\equation*>
    <around*|\<\|\|\>|dist <around*|(|\<nabla\>w,so<around*|(|n|)>|)>|\<\|\|\>><rsub|0,p>=<around*|\<\|\|\>|<grs>
    w|\<\|\|\>><rsub|0,p>,
  </equation*>

  Then:

  <\theorem>
    <dueto|Korn's second inequality><label|th:korn2>Let
    <math|\<Omega\>\<subset\>\<bbb-R\><rsup|n>> be an open bounded Lipschitz
    set, <math|n\<geqslant\>2>, and let <math|1\<less\>p\<less\>\<infty\>>.
    There exists a constant <math|C<around*|(|p,\<Omega\>|)>> with the
    following property: For each <math|w\<in\>W<rsup|1,p><around*|(|\<Omega\>;\<bbb-R\><rsup|n>|)>>
    there exists an anti-symmetric matrix
    <math|A<around*|(|w|)>\<in\>so<around*|(|n|)>> such that

    <\equation*>
      <around*|\<\|\|\>|\<nabla\>w-A<around*|(|w|)>|\<\|\|\>><rsub|0,p>\<leqslant\>C<around*|(|p,\<Omega\>|)>*<around*|\<\|\|\>|<grs>
      w|\<\|\|\>><rsub|0,p>=C<around*|(|p,\<Omega\>|)>*<around*|\<\|\|\>|dist
      <around*|(|\<nabla\>w,so<around*|(|n|)>|)>|\<\|\|\>><rsub|0,p>.
    </equation*>

    Or alternatively:

    <\equation>
      <label|eq:korn2><below|min|A\<in\>so<around*|(|n|)>>
      <around*|\<\|\|\>|\<nabla\>w-A|\<\|\|\>><rsub|0,p>\<leqslant\>C<around*|(|p,\<Omega\>|)>*<around*|\<\|\|\>|<grs>
      w|\<\|\|\>><rsub|0,p>.
    </equation>
  </theorem>

  In the context of linear elasticity the following is more commonly used:

  <\theorem>
    <dueto|Korn's first inequality><label|th:korn1>Let
    <math|\<Omega\>\<subset\>\<bbb-R\><rsup|n>> be an open bounded Lipschitz
    set, <math|n\<geqslant\>2> and let <math|1\<less\>p\<less\>\<infty\>>.
    There exists a constant <math|C<around*|(|p,\<Omega\>|)>> such that for
    all <math|w\<in\>W<rsup|1,p><around*|(|\<Omega\>;\<bbb-R\><rsup|n>|)>>

    <\equation*>
      <around*|\<\|\|\>|\<nabla\>w|\<\|\|\>><rsub|0,p>\<leqslant\>C<around*|(|p,\<Omega\>|)>*<around*|(|<around*|\<\|\|\>|<grs>
      w|\<\|\|\>><rsub|0,p>+<around*|\<\|\|\>|w|\<\|\|\>><rsub|0,p>|)>.
    </equation*>
  </theorem>

  We remark that Korn's inequalities do not hold for <math|p=1>
  <cite|ornstein_noninequality_1962>.

  The following standard Korn-Poincar� inequality is an essential ingredient
  in the proof of Theorem <reference|th:implicit-function>:

  <\corollary>
    <label|cor:korn-poincare>There is a constant
    <math|C=C<around*|(|\<omega\>|)>\<gtr\>0> such that

    <\equation*>
      <around*|\<\|\|\>|u|\<\|\|\>><rsub|0,2>\<leqslant\>C*<around*|\<\|\|\>|<grs>
      u|\<\|\|\>><rsub|0,2><text| for all >u\<in\>X<rsub|u>.
    </equation*>

    Consequently, there is another constant
    <math|C=C<around*|(|\<omega\>|)>\<gtr\>0> such that

    <\equation*>
      <around*|\<\|\|\>|u|\<\|\|\>><rsub|1,2>\<leqslant\>C*<around*|\<\|\|\>|<grs>
      u|\<\|\|\>><rsub|1,2><text| for all >u\<in\>X<rsub|u>.
    </equation*>
  </corollary>

  <\proof>
    \ Notice that the second statement follows immediately from Poincar�'s
    inequality (recall that <math|u\<in\>X<rsub|u>> means
    <math|<big|int>u=0>), Korn's first inequality (Theorem
    <reference|th:korn1>) and the first statement:

    <\equation*>
      <around*|\<\|\|\>|u|\<\|\|\>><rsup|2><rsub|1,2>\<lesssim\><around*|\<\|\|\>|\<nabla\>u|\<\|\|\>><rsub|0,2><rsup|2>\<lesssim\><around*|\<\|\|\>|<grs>
      u|\<\|\|\>><rsub|0,2><rsup|2>+<around*|\<\|\|\>|u|\<\|\|\>><rsub|0,2><rsup|2>\<lesssim\><around*|\<\|\|\>|<grs>
      u|\<\|\|\>><rsub|0,2><rsup|2>.
    </equation*>

    We now prove the first estimate. For this we may assume
    <math|<around*|\<\|\|\>|u|\<\|\|\>><rsub|0,2>=1> since for general
    <math|u> one simply applies the result to
    <math|u/<around*|\<\|\|\>|u|\<\|\|\>><rsub|0,2>>. Suppose then that the
    inequality does not hold, that is: we can find scalars
    <math|C<rsub|n>\<rightarrow\>0> and functions
    <math|u<rsub|n>\<in\>X<rsub|u>> such that
    <math|<around*|\<\|\|\>|u<rsub|n>|\<\|\|\>><rsub|0,2>=1> and
    <math|<around*|\<\|\|\>|<grs> u<rsub|n>|\<\|\|\>><rsub|0,2>\<leqslant\>C<rsub|n>>.
    By Korn's first inequality the <math|u<rsub|n>> are bounded in
    <math|W<rsup|1,2>>:

    <\equation*>
      <around*|\<\|\|\>|u<rsub|n>|\<\|\|\>><rsub|1,2>\<lesssim\><around*|\<\|\|\>|<grs>
      u<rsub|n>|\<\|\|\>><rsub|0,2>+<around*|\<\|\|\>|u<rsub|n>|\<\|\|\>><rsub|0,2>\<leqslant\>C,
    </equation*>

    hence a subsequence exists (not relabelled), which converges weakly in
    <math|W<rsup|1,2>> to some <math|u<rsub|0>>. But the constraints being
    linear the set <math|X<rsub|u>> is convex, thus
    <math|u<rsub|0>\<in\>X<rsub|u>>. Now, the map
    <math|u\<mapsto\><around*|\<\|\|\>|<grs> u|\<\|\|\>><rsub|0,2><rsup|2>>
    is w.s.l.s.c.<\footnote>
      Indeed, it is clearly convex and continuous, so its epigraph is convex
      and closed, consequently weakly closed, and this happens iff the
      function is w.s.l.s.c.
    </footnote> and we have with Korn's second inequality (Theorem
    <reference|th:korn2>) that

    <\equation*>
      C*<below|min|A\<in\>so<around*|(|2|)>>
      <around*|\<\|\|\>|\<nabla\>u<rsub|0>-A|\<\|\|\>><rsub|0,2><rsup|2>\<leqslant\><around*|\<\|\|\>|<grs>
      u<rsub|0>|\<\|\|\>><rsub|0,2><rsup|2>\<leqslant\><below|linf|n\<rightarrow\>\<infty\>>
      <around*|\<\|\|\>|<grs> u<rsub|n>|\<\|\|\>><rsub|0,2><rsup|2>=0.
    </equation*>

    Therefore <math|\<nabla\>u<rsub|0>=A\<in\>so<around*|(|2|)>> and
    <math|u<rsub|0><around*|(|x|)>=A*x+b>. But, because
    <math|u<rsub|0>\<in\>X<rsub|u>> it holds that
    <math|0=<big|int><rsub|\<omega\>><gra> u=<big|int><rsub|\<omega\>>A> so
    <math|A> must be zero, and <math|0=<big|int><rsub|\<omega\>>u> so
    <math|b> must be zero as well, i.e. <math|u<rsub|0>=0>.

    Finally, by the compact embedding <math|W<rsup|1,2><around*|(|\<omega\>|)>\<hookrightarrow\>L<rsup|2><around*|(|\<omega\>|)>>
    <cite-detail|adams_sobolev_2003|�6.3>, a subsequence of
    <math|<around*|(|u<rsub|n>|)>> converges strongly in <math|L<rsup|2>> to
    <math|u<rsub|0>>, a contradiction to the assumption
    <math|<around*|\<\|\|\>|u<rsub|n>|\<\|\|\>><rsub|0,2>=1>.
  </proof>

  In the non-linear case, in particular the derivation of lower dimensional
  theories, a nonlinear version of Korn's inequality by Friesecke, James and
  M�ller <cite|friesecke_theorem_2002> has enabled the application of
  <math|\<Gamma\>>-convergence methods relying on the very same principle. In
  an analogous role to its linear counterpart, the so-called <em|geometric
  rigidity estimate> implies the equicoerciveness of the scaled energies,
  i.e. precompactness of sequences of bounded energy.<\footnote>
    We say that a family of functionals <math|F<rsup|h>:X\<rightarrow\><wide|\<bbb-R\>|\<wide-bar\>>>
    is <strong|equicoercive> if for all <math|c\<in\>\<bbb-R\>> there exists
    a compact set <math|K<rsub|c>\<subset\>X> such that
    <math|<around*|{|F<rsup|h>\<leqslant\>c|}>\<subset\>K<rsub|c>>. Or,
    equivalently (in 1st countable topologies), if every sequence
    <math|<around*|(|x<rsup|h>|)>> with <math|F<rsup|h><around*|(|x<rsup|h>|)>\<leqslant\>c>
    has a convergent subsequence.
  </footnote> The result is as follows:

  <\theorem>
    <dueto|<cite-detail|friesecke_theorem_2002|Theorem 3.1>, Geometric
    rigidity><label|thm:geometric-rigidity>Let
    <math|\<Omega\>\<subset\>\<bbb-R\><rsup|n>> be an open bounded Lipschitz
    set, <math|n\<geqslant\>2>. There exists a constant
    <math|C<around*|(|\<Omega\>|)>> with the following property: for each
    <math|w\<in\>W<rsup|1,2><around*|(|\<Omega\>;\<bbb-R\><rsup|n>|)>> there
    is an associated rotation <math|R\<in\>SO<around*|(|n|)>> such that

    <\equation*>
      <around*|\<\|\|\>|\<nabla\>w-R|\<\|\|\>><rsub|0,2>\<leqslant\>C<around*|(|\<Omega\>|)>*<around*|\<\|\|\>|dist
      <around*|(|\<nabla\>w,SO<around*|(|n|)>|)>|\<\|\|\>><rsub|0,2>.
    </equation*>
  </theorem>

  The inequality holds also for <math|p\<in\><around*|(|1,\<infty\>|)>>
  \ <cite-detail|conti_rigidity_2006|p.854>, but as in the linear case, not
  for <math|p=1> <cite|conti_new_2005>. We can therefore write:

  <\equation*>
    <below|min|R\<in\>SO<around*|(|n|)>><around*|\<\|\|\>|\<nabla\>w-R|\<\|\|\>><rsub|0,p>\<leqslant\>C<around*|(|p,\<Omega\>|)>*<around*|\<\|\|\>|dist
    <around*|(|\<nabla\>w,SO<around*|(|n|)>|)>|\<\|\|\>><rsub|0,p>,<text|
    >1\<less\>p\<less\>\<infty\>.
  </equation*>

  Note how this is a nonlinear version of Korn's second inequality, whereas
  the following corollary plays the same role wrt. Korn's first inequality:

  <\corollary>
    <dueto|<cite-detail|jesenko_closure_2013|Theorem
    A.8>><label|cor:geometric-rigidity-2>Let
    <math|\<Omega\>\<subset\>\<bbb-R\><rsup|n>> be an open bounded Lipschitz
    set, <math|n\<geqslant\>2> and let <math|1\<less\>p\<less\>\<infty\>>.
    There exists a constant <math|C<around*|(|p,\<Omega\>|)>> such that for
    all <math|w\<in\>W<rsup|1,p><around*|(|\<Omega\>;\<bbb-R\><rsup|n>|)>>

    <\equation*>
      <around*|\<\|\|\>|\<nabla\>w|\<\|\|\>><rsub|0,p>\<leqslant\>C*<around*|(|<around*|\<\|\|\>|dist
      <around*|(|I+\<nabla\>w,SO<around*|(|n|)>|)>|\<\|\|\>><rsub|0,p>+<around*|\<\|\|\>|w|\<\|\|\>><rsub|0,p>|)>.
    </equation*>
  </corollary>

  <section|Convergence boundedly in measure><label|sec:mackey>

  <\definition>
    <label|def:mackey-convergence>Let <math|\<Omega\>> be a
    <math|\<sigma\>>-finite measure space and let
    <math|<around*|(|f<rsub|n>|)>> be a sequence in
    <math|L<rsup|\<infty\>><around*|(|\<Omega\>|)>> converging in measure to
    <math|f\<in\>L<rsup|\<infty\>><around*|(|\<Omega\>|)>>. We say that
    <math|f<rsub|n>> converges <dfn|boundedly in measure> provided that
    <math|f<rsub|n>\<rightarrow\>f> in measure and <math|sup
    <around*|\<\|\|\>|f<rsub|n>|\<\|\|\>><rsub|\<infty\>>\<less\>\<infty\>>.
  </definition>

  Here is the application which we require:

  <\lemma>
    <label|lem:using-mackey-convergence>Let
    <math|\<Omega\>\<subset\>\<bbb-R\><rsup|d>> be open and bounded,
    <math|f,f<rsub|n>\<in\>L<rsup|2><around*|(|\<Omega\>|)>> and
    <math|f<rsub|n>\<rightarrow\>f> boundedly in measure. Let
    <math|G,G<rsub|n>\<in\>L<rsup|2><around*|(|\<Omega\>|)>> too and
    <math|G<rsub|n>\<rightharpoonup\>G> weakly in
    <math|L<rsup|2><around*|(|\<Omega\>|)>>. Then
    <math|f<rsub|n>*G<rsub|n>,f*G\<in\>L<rsup|2><around*|(|\<Omega\>|)>> and

    <\equation*>
      f<rsub|n>*G<rsub|n>\<rightharpoonup\>f*G<text| in
      >L<rsup|2><around*|(|\<Omega\>|)>.
    </equation*>
  </lemma>

  <\proof>
    Let <math|M\<assign\>sup<rsub|n> <around*|\<\|\|\>|f<rsub|n>|\<\|\|\>><rsub|\<infty\>>>.
    Observe first that <math|<big|int><rsub|\<Omega\>><around*|\||f<rsub|n>*G<rsub|n>|\|><rsup|2>*\<mathd\>x\<leqslant\>M<rsup|2>*<around*|\<\|\|\>|G<rsub|n>|\<\|\|\>><rsup|2><rsub|2>\<less\>\<infty\>>
    and analogously the product <math|f*G\<in\>L<rsup|2>>. Therefore these
    are elements of the dual <math|<around*|(|L<rsup|2>|)><rprime|'>\<simeq\>L<rsup|2>>
    and we may indeed attempt to show weak convergence. To this end we take
    <math|\<psi\>\<in\>L<rsup|2><around*|(|\<Omega\>|)>> arbitrarily and
    estimate the integral

    <\equation*>
      <big|int><rsub|\<Omega\>><around*|(|G<rsub|n>*f<rsub|n>*\<psi\>-G*f*\<psi\>|)>*\<mathd\>x=<wide*|<big|int><rsub|\<Omega\>><around*|(|G<rsub|n>*f<rsub|n>*\<psi\>-G<rsub|n>*f*\<psi\>|)>*\<mathd\>x|\<wide-squnderbrace\>><rsub|=:A<rsub|n>>+<wide*|<big|int><rsub|\<Omega\>><around*|(|G<rsub|n>*f*\<psi\>-G*f*\<psi\>*|)>*\<mathd\>x|\<wide-squnderbrace\>><rsub|=:B<rsub|n>>.
    </equation*>

    On the one hand, <math|f*\<psi\>\<in\>L<rsup|2>> thanks to <math|f> being
    uniformly bounded, and the <math|L<rsup|2>> weak convergence
    <math|G<rsub|n>\<rightharpoonup\>G> then yields

    <\equation*>
      B<rsub|n>=<big|int><rsub|\<Omega\>><around*|(|G<rsub|n>-G|)>*f*\<psi\>*\<mathd\>x\<rightarrow\>0.
    </equation*>

    On the other hand, we use H�lder's inequality and the fact that weakly
    convergent sequences are bounded:

    <\equation*>
      A<rsub|n>\<leqslant\><around*|\<\|\|\>|G<rsub|n>|\<\|\|\>><rsub|2>*<around*|\<\|\|\>|f<rsub|n>*\<psi\>-f*\<psi\>|\<\|\|\>><rsub|2>\<leqslant\>C*<around*|\<\|\|\>|f<rsub|n>*\<psi\>-f*\<psi\>|\<\|\|\>><rsub|2>.
    </equation*>

    To estimate the integral <math|*<around*|\<\|\|\>|f<rsub|n>*\<psi\>-f*\<psi\>|\<\|\|\>><rsub|2>>
    we note that the sequence <math|f<rsub|n>*\<psi\>\<rightarrow\>f*\<psi\>>
    in measure because <math|\<psi\>\<in\>L<rsup|2>> and the product of
    sequences converging in measure (in a finite measure space) converges in
    measure as well. Therefore <math|<around*|(|f<rsub|n>*\<psi\>-f*\<psi\>|)><rsup|2>\<rightarrow\>0>
    in measure too and this last sequence is dominated by the function
    <math|M*<around*|\<\|\|\>|\<psi\>|\<\|\|\>><rsub|L<rsup|2>><rsup|2>>,
    which is integrable because <math|<around*|\||\<Omega\>|\|>\<less\>\<infty\>>.
    By the dominated convergence theorem:

    <\equation*>
      <big|int><rsub|\<Omega\>><around*|(|f<rsub|n>*\<psi\>-f*\<psi\>|)><rsup|2>*\<mathd\>x\<longrightarrow\>0,
    </equation*>

    and the proof is complete.
  </proof>

  <section|<math|\<Gamma\>>-convergence via
  maps><label|sec:gamma-convergence-maps>

  To handle the difficulty of multiple domains of definition of the energies
  and multiple transformations of the sequences involved we employ a simple
  technical device of defining the relevant sequences for
  <math|\<Gamma\>>-convergence via special maps. Even though this is not
  conceptually novel and does add clutter to the notation, it both highlights
  and gets rid of the issue. We state the definition and essential properties
  next. For a quick introduction to <math|\<Gamma\>>-convergence one can
  consult the notes <cite|braides_handbook_2006>.

  We say that a functional \ <math|F:X\<rightarrow\><wide|\<bbb-R\>|\<wide-bar\>>>
  is <dfn|proper> if <math|F\<nequiv\>+\<infty\>> and
  <math|F<around*|(|w|)>\<gtr\>-\<infty\>> always.

  <\definition>
    <dueto|<cite|jerrard_critical_2009>><label|def:gamma-convergence-via-maps>Let
    <math|Y,X> be Banach spaces, <math|<around*|(|F<rsup|h>:Y\<rightarrow\><wide|\<bbb-R\>|\<wide-bar\>>|)><rsub|h\<gtr\>0>>
    a family of proper functionals and \ <math|F:X\<rightarrow\><wide|\<bbb-R\>|\<wide-bar\>>>
    another proper functional. We say that
    <dfn|<math|<around*|(|F<rsup|h>|)><rsub|h\<gtr\>0>>
    <math|\<Gamma\>>-converges (via maps <math|P<rsup|h>,Q<rsup|h>>) to
    <math|F>> if for every <math|h\<gtr\>0> there exist a continuous map
    <math|P<rsup|h>:Y\<rightarrow\>X> and a map
    <math|Q<rsup|h>:X\<rightarrow\>Y> (which may be discontinuous) such that

    <\enumerate-alpha>
      <item><dfn|Lower bound:> For every <math|w\<in\>X> and every sequence
      <math|<around*|(|y<rsup|h>|)><rsub|h\<gtr\>0>\<subset\>Y> such that

      <\equation*>
        P<rsup|h><around*|(|y<rsup|h>|)>\<rightarrow\>w<text| in >X<text| as
        >h\<rightarrow\>0
      </equation*>

      it holds that

      <\equation*>
        <below|linf|h\<rightarrow\>0> F<rsup|h><around*|(|y<rsup|h>|)>\<geqslant\>F<around*|(|w|)>.
      </equation*>

      We say that the sequence <math|<around*|(|y<rsup|h>|)><rsub|h\<gtr\>0>>
      <dfn|<math|P<rsup|h>>-converges> to <math|w>.

      <item><dfn|Upper bound:> For every <math|w\<in\>X> it holds

      <\equation*>
        P<rsup|h> Q<rsup|h><around*|(|w|)>\<rightarrow\>w<text| in >X<text|
        as >h\<rightarrow\>0
      </equation*>

      and

      <\equation*>
        <below|lsup|h\<rightarrow\>0> F<rsup|h><around*|(|Q<rsup|h><around*|(|w|)>|)>\<leqslant\>F<around*|(|w|)>.
      </equation*>

      The sequence <math|<around*|(|Q<rsup|h><around*|(|w|)>|)><rsub|h\<gtr\>0>>
      is is called a <dfn|recovery sequence for <math|w>>.
    </enumerate-alpha>
  </definition>

  <\remark>
    Note that in our application of this definition, we always pick
    <strong|weak convergence> in <math|X>.
  </remark>

  <\remark>
    <label|rem:assume-bounded-energy>For the computation of the lower bound,
    we may suppose that the sequence <math|<around*|(|y<rsup|h>|)><rsub|h\<gtr\>0>>
    has finite energy, i.e. that <math|F<rsup|h><around*|(|y<rsup|h>|)>> is
    uniformly bounded. Indeed, by passing to a subsequence
    <math|<around*|(|y<rsup|h<rprime|'>>|)>\<subset\><around*|(|y<rsup|h>|)>>,
    we have

    <\equation*>
      <below|linf|h\<rightarrow\>0> F<rsup|h><around*|(|y<rsup|h>|)>=<below|lim|h<rprime|'>\<rightarrow\>0>
      F<rsup|h><around*|(|y<rsup|h<rprime|'>>|)>
    </equation*>

    and since we want to show that the right hand side is greater or equal
    than a finite value (the limit energy at <math|w>) we may assume that
    there exists some <math|C\<gtr\>0> such that
    <math|C\<gtr\>F<rsup|h<rprime|'>><around*|(|y<rsup|h<rprime|'>>|)>> or
    the estimate is trivial.
  </remark>

  <\remark>
    <label|rem:subsequences-for-lower-bounds>Again for the computation of the
    lower bound, it is enough to show that for every
    <math|P<rsup|h>>-convergent sequence, there exists a subsequence
    converging to the same limit and such that the lower bound holds. To see
    why, assume one has this but the lower bound does not hold to arrive at a
    contradiction after extracting a minimising sequence. This implies that
    it is not a problem to take subsequences as needed along the way, as we
    do in all the proofs.
  </remark>

  The following statement turns out to be very useful for all upper bounds
  <cite-detail|braides_handbook_2006|Remark 2.8>.

  <\lemma>
    <label|lem:rec-seq-dense-set>It is enough to define the recovery maps
    <math|Q<rsup|h>> on a subset <math|\<cal-A\><rsub|0>\<subset\>X<rsub|0>>
    which is dense wrt. the topology in which the limit functional is
    continuous.
  </lemma>

  <\notation*>
    In the remainder of this section we consider proper functionals

    <\equation*>
      F<rsup|h>:Y\<rightarrow\><wide|\<bbb-R\>|\<wide-bar\>><text| and
      >F:X\<rightarrow\><wide|\<bbb-R\>|\<wide-bar\>>,
    </equation*>

    such that <math|<around*|(|F<rsup|h>|)><rsub|h\<gtr\>0>>
    <math|\<Gamma\>>-converges to <math|F> via maps
    <math|P<rsup|h>,Q<rsup|h>> (see Definition
    <reference|def:gamma-convergence-via-maps>).
  </notation*>

  Recall that the three dimensional problems in <math|\<Omega\><rsub|h>> may
  have non-unique minimisers or none at all. Therefore we must consider
  sequences of <dfn|almost minimisers>, i.e. sequences
  <math|<around*|(|y<rsup|h>|)><rsub|h\<gtr\>0>\<subset\>Y> such that:

  <\equation*>
    <below|lsup|h\<rightarrow\>0> <around*|(|F<rsup|h><around*|(|y<rsup|h>|)>-inf<rsub|Y>
    F<rsup|h>|)>=0.
  </equation*>

  The standard argument, which can be found in any textbook, for convergence
  of the almost minimal energies now goes as follows:

  <\enumerate>
    <item>Boundedness: almost minimising sequences have bounded energy (Lemma
    <reference|lem:almost mimizers have finite energy>).

    <item>Compactness: sequences of bounded energy have
    <math|P<rsup|h>>-convergent subsequences (Lemma
    <reference|lem:approx-rotations>).

    <item>Convergence: <math|P<rsup|h>>-convergent, almost minimising
    (sub)sequences have energies converging to the limit energy and their
    limit is a minimiser of the limit energy (Lemma
    <reference|lem:fundamental-theorem-gamma>).
  </enumerate>

  <\lemma>
    (Boundedness) <label|lem:almost mimizers have finite energy>Any sequence
    of almost minimisers of <math|F<rsup|h>> has bounded energy.
  </lemma>

  <\proof>
    Let <math|<around*|(|y<rsup|h>|)><rsub|h\<gtr\>0>> be a sequence of
    almost minimisers:

    <\equation*>
      <below|lsup|h\<rightarrow\>0> <around*|(|F<rsup|h><around*|(|y<rsup|h>|)>-inf<rsub|X>
      F<rsup|h>|)>=0\<Leftrightarrow\>F<rsup|h><around*|(|y<rsup|h>|)>=inf<rsub|X>
      F<rsup|h>+<below|o<around*|(|1|)>|h\<rightarrow\>0>.
    </equation*>

    Because the limit energy is a proper functional (i.e.
    <math|\<nequiv\>\<infty\>>) there exists <math|w\<in\>X> with
    <math|F<around*|(|w|)>\<less\>\<infty\>>. Now let
    <math|<around*|(|w<rsup|h>|)><rsub|h\<gtr\>0>> be a recovery sequence for
    <math|w>, i.e. <math|w<rsup|h>\<assign\>Q<rsup|h><around*|(|w|)>> and
    <math|F<rsup|h><around*|(|w<rsup|h>|)>=F<around*|(|w|)>+o<around*|(|1|)>>
    as <math|h\<rightarrow\>0>, then:

    <\equation*>
      F<rsup|h><around*|(|y<rsup|h>|)>=inf<rsub|X>
      F<rsup|h>+o<around*|(|1|)>\<leqslant\>F<rsup|h><around*|(|w<rsup|h>|)>+o<around*|(|1|)>=F<around*|(|w|)>+o<around*|(|1|)>\<leqslant\>C.
    </equation*>
  </proof>

  <\lemma>
    (Fundamental theorem) <label|lem:fundamental-theorem-gamma>Let
    <math|<around*|(|y<rsup|h>|)><rsub|h\<gtr\>0>> be a sequence of almost
    minimisers such that <math|P<rsup|h><around*|(|y<rsup|h>|)>\<rightarrow\>w>
    in <math|X> as <math|h\<rightarrow\>0>. Then

    <\equation*>
      F<rsup|h><around*|(|y<rsup|h>|)>\<rightarrow\>F<around*|(|w|)><text|
      and >F<around*|(|w|)>=<below|min|X> F.
    </equation*>
  </lemma>

  <\proof>
    Let <math|<wide|w|^>\<in\>X> be arbitrary. By
    <math|\<Gamma\>>-convergence the maps <math|Q<rsup|h>:X\<rightarrow\>Y>
    provide a recovery sequence <math|<wide|y|^><rsup|h>=Q<rsup|h><around*|(|<wide|w|^>|)>>.
    Then:

    <\equation*>
      F<around*|(|<wide|w|^>|)>=<below|lim|h\<rightarrow\>0>
      F<rsup|h><around*|(|<wide|y|^><rsup|h>|)>\<geqslant\><below|lsup|h\<rightarrow\>0>
      <below|inf|X> F<rsup|h>=<below|lsup|h\<rightarrow\>0>
      F<rsup|h><around*|(|y<rsup|h>|)>\<geqslant\><below|linf|h\<rightarrow\>0>
      F<rsup|h><around*|(|y<rsup|h>|)>\<geqslant\>F<around*|(|w|)>,
    </equation*>

    which means that <math|w> minimises <math|F>. Taking now
    <math|<wide|w|^>=w> we see that we must have equality in the last two
    steps and consequently <math|<below|lim|h\<rightarrow\>0>
    F<rsup|h><around*|(|y<rsup|h>|)>=F<around*|(|w|)>>.
  </proof>

  Notice that we can apply the preceding Lemma in the situation of Chapter
  <reference|chap:hierarchy> and in particular Theorem
  <reference|thm:gamma-hierarchy>, where we use corrected deformations
  <math|<wide|y|~><rsup|h>> from Lemma <reference|lem:approx-rotations>,
  because by the invariance of the energy by rotations and translations we
  have <math|F<rsup|h><around*|(|<wide|y|~><rsup|h>|)>=F<rsup|h><around*|(|y<rsup|h>|)>>
  for all <math|h>.\ 

  <section|Compactness and identification of limiting
  strain><label|sec:compactness-hierarchy>

  We collect here some known results proving compactness of sequences of
  scaled energy and providing explicit representations for the limit strains,
  as required for the proofs of <math|\<Gamma\>>-convergence in Chapter
  <reference|chap:hierarchy>. We recall the definition of the scaled elastic
  energies <eqref|eq:scaled-elastic-energy>:

  <\equation*>
    \<cal-I\><rsub|\<alpha\>><rsup|h><around*|(|y|)>=<frac|1|h<rsup|2*\<alpha\>-2>>*<big|int><rsub|\<Omega\><rsub|1>>W<rsub|0><around*|(|x<rsub|3>,\<nabla\><rsub|h>
    y<around*|(|x|)>*<around*|(|I+h<rsup|\<alpha\>-1>*B<rsup|h><around*|(|x<rsub|3>|)>|)>|)>*\<mathd\>x.
  </equation*>

  <\lemma>
    <dueto|<cite-detail|friesecke_hierarchy_2006|Lemma
    1>><label|lem:approx-rotations>Let <math|\<alpha\>\<in\><around*|(|2,\<infty\>|)>>
    and let <math|<around*|(|y<rsup|h>|)><rsub|h\<gtr\>0>\<subset\>Y> have
    finite scaled <math|\<cal-I\><rsup|h><rsub|\<alpha\>>> energy. For every
    <math|h\<gtr\>0> there exist constants
    <math|<wide|R|\<wide-bar\>><rsup|h>\<in\>SO<around*|(|3|)>> and
    <math|c<rsup|h>\<in\>\<bbb-R\><rsup|3>> such that using the corrected
    deformations

    <\equation>
      <label|eq:corrected-deformations><wide|y|~><rsup|h>\<assign\><around*|(|<wide|R|\<wide-bar\>><rsup|h>|)><rsup|\<top\>>*y<rsup|h>-c<rsup|h>,
    </equation>

    there exist rotations <math|R<rsup|h>:\<omega\>\<rightarrow\>SO<around*|(|3|)>>
    (extended constantly along <math|x<rsub|3>> to all of
    <math|\<Omega\><rsub|1>> outside <math|<around*|{|0|}>\<times\>\<omega\>>)
    approximating <math|\<nabla\><rsub|h> <wide|y|~><rsup|h>> in
    <math|L<rsup|2><around*|(|\<Omega\><rsub|1>|)>>. Quantitatively:

    <\equation*>
      <around*|\<\|\|\>|\<nabla\><rsub|h>
      <wide|y|~><rsup|h>-R<rsup|h>|\<\|\|\>><rsub|0,2,\<Omega\><rsub|1>>\<leqslant\>C*h<rsup|\<alpha\>-1>.
    </equation*>

    By the invariance of the norm by rotations this implies

    <\equation*>
      <around*|(|R<rsup|h>|)><rsup|\<top\>>*\<nabla\><rsub|h>
      <wide|y|~><rsup|h>\<rightarrow\>I<text| in
      >L<rsup|2><around*|(|\<Omega\><rsub|1>|)><text| as >h\<rightarrow\>0.
    </equation*>

    Furthermore,

    <\equation*>
      <around*|\<\|\|\>|R<rsup|h>-I|\<\|\|\>><rsub|0,2,\<Omega\><rsub|1>>\<leqslant\>C*h<rsup|\<alpha\>-2>.
    </equation*>

    Finally there exists a subsequence (not relabelled) such that for the
    scaled and averaged in-plane and out-of-plane displacements from
    <eqref|def:scaled-in-out-of-plane-displacements> there exist
    <math|<around*|(|u,v|)>\<in\>W<rsup|1,2><around*|(|\<omega\>;\<bbb-R\><rsup|2>|)>\<times\>W<rsup|2,2><around*|(|\<omega\>|)>>
    such that, if <math|\<alpha\>\<neq\>3>:

    <\equation*>
      u<rsub|\<alpha\>><rsup|h>\<rightharpoonup\>u<text| in
      >W<rsup|1,2><around*|(|\<omega\>;\<bbb-R\><rsup|2>|)><text|<space|1em>and<space|1em>>v<rsub|\<alpha\>><rsup|h>\<rightarrow\>v<text|
      in >W<rsup|1,2><around*|(|\<omega\>|)>,
    </equation*>

    If <math|\<alpha\>=3> an analogous result holds with
    <math|u<rsub|\<theta\>><rsup|h>> and <math|v<rsub|\<theta\>><rsup|h>>.
  </lemma>

  <\proof>
    This is exactly a particular case of <cite-detail|friesecke_hierarchy_2006|Lemma
    1>, estimates (84) and (85) and estimates (86) and (87), once we prove
    that if <math|<around*|(|y<rsup|h>|)><rsub|h\<gtr\>0>> have finite scaled
    <math|\<cal-I\><rsup|h><rsub|\<alpha\>>> energy, then they have finite
    scaled energy in the sense of <cite|friesecke_hierarchy_2006>.

    We begin by bounding the energy from below with Assumption
    <reference|main-assumptions>.<reference|property:energy-well-growth-below>:

    <\eqnarray*>
      <tformat|<table|<row|<cell|C*h<rsup|2*\<alpha\>-2>>|<cell|\<geqslant\>>|<cell|<big|int><rsub|\<Omega\><rsub|1>>W<rsub|0><around*|(|x<rsub|3>,\<nabla\><rsub|h>
      y<around*|(|x|)>*<around*|(|I+h<rsup|\<alpha\>-1>*B<rsup|h><around*|(|x<rsub|3>|)>|)>|)>>>|<row|<cell|>|<cell|\<gtrsim\>>|<cell|<big|int><rsub|\<Omega\><rsub|1>>dist<rsup|2><around*|(|\<nabla\><rsub|h>
      y<around*|(|x|)>*<around*|(|I+h<rsup|\<alpha\>-1>*B<rsup|h><around*|(|x<rsub|3>|)>|)>,SO<around*|(|3|)>|)>.>>>>
    </eqnarray*>

    The goal is to show that we can bound this quantity from below by

    <\equation*>
      <big|int><rsub|\<Omega\><rsub|1>>dist<rsup|2><around*|(|\<nabla\><rsub|h>
      y,SO<around*|(|3|)>|)>-C*h<rsup|2*\<alpha\>-2>,
    </equation*>

    <todo|since then we have<text-dots>>. Write
    <math|d<around*|(|F|)>\<assign\>dist<around*|(|F,SO<around*|(|3|)>|)>>,
    then

    <\eqnarray*>
      <tformat|<table|<row|<cell|d<rsup|2><around*|(|F*<around*|(|I+h<rsup|\<alpha\>-1>*B<rsup|h>|)>|)>>|<cell|\<geqslant\>>|<cell|<around*|(|d<around*|(|F|)>-<around*|\||F*h<rsup|\<alpha\>-1>*B<rsup|h>|\|>|)><rsup|2>>>|<row|<cell|>|<cell|\<geqslant\>>|<cell|<tfrac|1|2>*d<rsup|2><around*|(|F|)>-<around*|\||F*h<rsup|\<alpha\>-1>*B<rsup|h>|\|><rsup|2>>>|<row|<cell|>|<cell|\<geqslant\>>|<cell|<tfrac|1|2>*d<rsup|2><around*|(|F|)>-C*h<rsup|2*\<alpha\>-2>*<around*|\||1+d<rsup|2><around*|(|F|)>|\|>>>|<row|<cell|>|<cell|\<geqslant\>>|<cell|<tfrac|1|4>*d<rsup|2><around*|(|F|)>-C*h<rsup|2*\<alpha\>-2>.>>>>
    </eqnarray*>

    Consequently <math|C*h<rsup|2*\<alpha\>-2>\<geqslant\><big|int><rsub|\<Omega\><rsub|1>><tfrac|1|4>*d<rsup|2><around*|(|F|)>\<geqslant\><todo|\<ldots\>>>
  </proof>

  <\lemma>
    <dueto|<cite-detail|friesecke_hierarchy_2006|Lemma
    2>><label|lem:identification-limiting-strain><\footnote>
      This is almost <with|font-series|bold|word for word>
      <cite-detail|friesecke_hierarchy_2006|Lemma 2> with the very minor
      addition of the factors <math|\<theta\>,<sqrt|\<theta\>>>. For other
      scaling choices see <cite-detail|friesecke_hierarchy_2006|p.208>. Note
      that this is inspired by <cite-detail|ciarlet_mathematical_1997|Theorem
      5.4.2> (itself based in <cite-detail|ciarlet_mathematical_1997|Theorem
      1.4.1.c>).
    </footnote>Let <math|\<alpha\>\<in\><around*|(|2,\<infty\>|)>> and let
    <math|<around*|(|y<rsup|h>|)><rsub|h\<gtr\>0>> be a sequence in <math|Y>
    which <math|P<rsup|h>>-converges to <math|<around*|(|u,v|)>\<in\>X<rsub|\<alpha\>>>
    in the sense of Theorem <reference|thm:gamma-hierarchy> and
    <math|R<rsup|h>:\<omega\>\<rightarrow\>SO<around*|(|3|)>> (extended
    constantly along <math|x<rsub|3>> to all of <math|\<Omega\><rsub|1>>
    outside <math|<around*|{|0|}>\<times\>\<omega\>>) such that

    <equation-lab|<label|eq:ident-strain-cond-Rh><around*|\<\|\|\>|\<nabla\><rsub|h>
    y<rsup|h>-R<rsup|h>|\<\|\|\>><rsub|0,2,\<Omega\><rsub|1>>\<leqslant\>C*h<rsup|\<alpha\>-1>.|<math|\<star\>>>

    Then:

    <\equation>
      <label|eq:ident-strain-conv-Ah>A<rsup|h>\<assign\><frac|1|h<rsup|\<alpha\>-2>>*<around*|(|R<rsup|h>-I|)>\<longrightarrow\><choice|<tformat|<cwith|2|2|2|2|cell-row-span|1>|<cwith|2|2|2|2|cell-col-span|2>|<table|<row|<cell|<sqrt|\<theta\>>*A>|<cell|<text|if>>|<cell|\<alpha\>=3,>>|<row|<cell|A>|<cell|<text|else>,>|<cell|>>>>><text|
      in >L<rsup|2><around*|(|\<omega\>;\<bbb-R\><rsup|3\<times\>3>|)>,
    </equation>

    where

    <\equation*>
      A=e<rsub|3>\<otimes\><wide|\<nabla\>|^>v-<wide|\<nabla\>|^>v\<otimes\>e<rsub|3>,
    </equation*>

    and

    <\equation>
      G<rsup|h>\<assign\><frac|<around*|(|R<rsup|h>|)><rsup|\<top\>>*\<nabla\><rsub|h>
      y<rsup|h>-I|h<rsup|\<alpha\>-1>>\<rightharpoonup\>G<text| in
      >L<rsup|2><around*|(|\<Omega\><rsub|1>;\<bbb-R\><rsup|3\<times\>3>|)>,
    </equation>

    where the submatrix <math|<wide|G|\<check\>>\<in\>\<bbb-R\><rsup|2\<times\>2>>
    is affine in <math|x<rsub|3>>:

    <\equation>
      <label|eq:representation for G><wide|G|\<check\>><around*|(|x<rprime|'>,x<rsub|3>|)>=G<rsub|0><around*|(|x<rprime|'>|)>+x<rsub|3>*G<rsub|1><around*|(|x<rprime|'>|)>
    </equation>

    and

    <\equation>
      <label|def:G1>G<rsub|1>=<choice|<tformat|<cwith|1|-1|1|1|cell-halign|r>|<cwith|2|2|2|2|cell-row-span|1>|<cwith|2|2|2|2|cell-col-span|2>|<table|<row|<cell|-<sqrt|\<theta\>>*\<nabla\><rsup|2>v>|<cell|<text|if>>|<cell|\<alpha\>=3,>>|<row|<cell|-\<nabla\><rsup|2>v>|<cell|<text|else,>>|<cell|>>>>>
    </equation>

    <\equation>
      <label|def:G0>sym G<rsub|0>=<choice|<tformat|<cwith|1|-1|1|1|cell-halign|r>|<table|<row|<cell|\<theta\>*<around*|(|<value|grs>u+<tfrac|1|2>*\<nabla\>v\<otimes\>\<nabla\>v|)>>|<cell|<text|if>>|<cell|\<alpha\>=3,>>|<row|<cell|<value|grs>u>|<cell|<text|if>>|<cell|\<alpha\>\<gtr\>3,>>>>>
    </equation>

    and

    <\equation*>
      <value|grs> u+<tfrac|1|2>*\<nabla\>v\<otimes\>\<nabla\>v=0<text|, if
      >\<alpha\>\<in\><around*|(|2,3|)>.
    </equation*>
  </lemma>

  <\proof>
    See <cite-detail|friesecke_hierarchy_2006|p.208 - 209>.
  </proof>

  <section|Derivatives galore><label|sec:derivatives-galore>

  Let <math|F:X\<rightarrow\>Y> be a map between Banach spaces and
  <math|U\<subset\>X> open. We say that <dfn|<math|F> is G�teaux
  differentiable at <math|w\<in\>U>> if the limit

  <\equation*>
    \<delta\>F<around*|(|w;\<eta\>|)>\<assign\><below|lim|\<varepsilon\>\<rightarrow\>0>
    <frac|F<around*|(|w+\<varepsilon\>*\<eta\>|)>-F<around*|(|w|)>|\<varepsilon\>>=<frac|\<mathd\>|\<mathd\>\<varepsilon\>><move|\|<rsub|\<varepsilon\>=0>||-1.4spc>F<around*|(|w+\<varepsilon\>*\<eta\>|)>
  </equation*>

  exists for all <math|\<eta\>\<in\>X> and the map
  <math|\<eta\>\<mapsto\>\<delta\>F<around*|(|w;\<eta\>|)>> is linear and
  bounded from <math|X> to <math|Y>. We say that <dfn|<math|F> is G�teaux
  differentiable in <math|U>> iff for every <math|w\<in\>U> the map
  <math|\<delta\>F<around*|(|w|)>\<in\>\<cal-L\><around*|(|X,Y|)>>. We say
  that <dfn|<math|F> is continuously G�teaux differentiable in <math|U>> if
  the map <math|w\<mapsto\>\<delta\>F<around*|(|w|)>> from <math|U> in
  <math|\<cal-L\><around*|(|X,Y|)>> is continuous.

  <\lemma>
    <label|lem:mean-value-g�teaux>(Mean value theorem) Let
    <math|F:X\<rightarrow\>Y> be G�teaux differentiable. Then

    <\equation*>
      <around*|\<\|\|\>|F<around*|(|w<rsub|1>|)>-F<around*|(|w<rsub|2>|)>|\<\|\|\>><rsub|Y>\<leqslant\><around*|\<\|\|\>|w<rsub|1>-w<rsub|2>|\<\|\|\>><rsub|X>*<below|sup|0\<leqslant\>t\<leqslant\>1>
      <around*|\<\|\|\>|\<delta\> F<around*|(|t*w<rsub|1>+<around*|(|1-t|)>*w<rsub|2>|)>|\<\|\|\>><rsub|\<cal-L\><around*|(|X,Y|)>>.
    </equation*>
  </lemma>

  <\proof>
    Fix <math|w<rsub|1>,w<rsub|2>\<in\>X>. By Hahn-Banach, there exists
    <math|f\<in\>Y<rprime|'>> such that <math|<around*|\<\|\|\>|f|\<\|\|\>>\<leqslant\>1>
    and <math|f<around*|(|F<around*|(|w<rsub|1>|)>-F<around*|(|w<rsub|2>|)>|)>=<around*|\<\|\|\>|F<around*|(|w<rsub|1>|)>-F<around*|(|w<rsub|2>|)>|\<\|\|\>><rsub|Y>>.
    Define <math|g<around*|(|t|)>\<assign\>f<around*|(|F<around*|(|t*w<rsub|1>+<around*|(|1-t|)>*w<rsub|2>|)>|)>>,
    a differentiable function by assumption with derivative

    <\equation*>
      g<rprime|'><around*|(|t|)>=f<around*|(|\<delta\>
      F<around*|(|t*w<rsub|2>+<around*|(|1-t|)>*w<rsub|2>|)><around*|[|w<rsub|1>-w<rsub|2>|]>|)>.
    </equation*>

    But then

    <\equation*>
      <around*|\||g<around*|(|1|)>-g<around*|(|0|)>|\|>=<around*|\||f<around*|(|F<around*|(|w<rsub|1>|)>|)>-f<around*|(|F<around*|(|w<rsub|2>|)>|)>|\|>=<around*|\<\|\|\>|F<around*|(|w<rsub|1>|)>-F<around*|(|w<rsub|2>|)>|\<\|\|\>><rsub|Y>,
    </equation*>

    and the mean value theorem applied to <math|g> yields

    <\equation*>
      <around*|\||g<around*|(|1|)>-g<around*|(|0|)>|\|>\<leqslant\>sup
      <rsub|0\<leqslant\>t\<leqslant\>1> <around*|\||g<rprime|'><around*|(|t|)>|\|>\<leqslant\><around*|\<\|\|\>|w<rsub|1>-w<rsub|2>|\<\|\|\>><rsub|X>*<around*|\<\|\|\>|\<delta\>
      F<around*|(|t*w<rsub|2>+<around*|(|1-t|)>*w<rsub|2>|)>|\<\|\|\>><rsub|\<cal-L\><around*|(|X,Y|)>>
    </equation*>

    because <math|<around*|\<\|\|\>|f|\<\|\|\>>\<leqslant\>1>.
  </proof>

  <\lemma>
    <label|lem:g�teaux-fr�chet>Let <math|F:X\<rightarrow\>Y> be
    continuously G�teaux differentiable in an open set <math|U\<subset\>X>.
    Then <math|F> is Fr�chet differentiable and its Fr�chet differential at
    any <math|w\<in\>U> is <math|D\<nospace\>F<around*|(|w|)>=\<delta\>F<around*|(|w|)>>.
  </lemma>

  <\proof>
    Fix <math|w\<in\>U> and choose <math|v\<in\>U> such that
    <math|w+t*v\<in\>U> for all <math|t\<in\><around*|[|0,1|]>>. Then, by the
    previous lemma

    <\equation*>
      <around*|\<\|\|\>|F<around*|(|w+v|)>-F<around*|(|w|)>|\<\|\|\>>\<leqslant\><below|sup|0\<leqslant\>t\<leqslant\>1>
      <around*|\<\|\|\>|\<delta\> F<around*|(|w+t*<around*|(|v-w|)>|)>|\<\|\|\>>*<around*|\<\|\|\>|v|\<\|\|\>>.
    </equation*>

    <todo|(...)>
  </proof>

  Given some fixed direction, the first G�teaux derivative or <dfn|first
  variation> is just a directional derivative, but for higher orders it is
  defined as

  <\equation*>
    \<delta\><rsup|n> F<around*|(|w;\<eta\>|)>\<assign\><frac|\<mathd\><rsup|n>|\<mathd\>\<varepsilon\><rsup|n>><move|\|<rsub|\<varepsilon\>=0>||-1.4spc>
    F<around*|(|w+\<varepsilon\>*\<eta\>|)>,
  </equation*>

  whereas the iterated directional derivative is, e.g. for order 2:

  <\eqnarray*>
    <tformat|<table|<row|<cell|d<rsup|2>\<space\>F<around*|(|w;\<eta\><rsub|1>,\<eta\><rsub|2>|)>>|<cell|=>|<cell|<frac|\<mathd\><rsup|2>|\<mathd\>\<varepsilon\><rsub|1>*\<mathd\>\<varepsilon\><rsub|2>><move|\|<rsub|\<varepsilon\><rsub|i>=0>||-1.4spc>
    F<around*|(|w+\<varepsilon\><rsub|1>*\<eta\><rsub|1>+\<varepsilon\><rsub|2>*\<eta\><rsub|2>|)>>>|<row|<cell|>|<cell|=>|<cell|\<delta\>\<space\><around*|(|\<delta\>F<around*|(|w;\<eta\><rsub|1>|)>|)><around*|(|w;\<eta\><rsub|2>|)>>>|<row|<cell|>|<cell|=>|<cell|<below|lim|\<varepsilon\>\<rightarrow\>0>
    <frac|\<delta\>F<around*|(|w+\<varepsilon\>*\<eta\><rsub|2>;\<eta\><rsub|1>|)>-\<delta\>F<around*|(|w;\<eta\><rsub|1>|)>|\<varepsilon\>>.>>>>
  </eqnarray*>

  If the limits exist, this defines for each <math|w\<in\>U> a map
  <math|d<rsup|2>\<space\>F<around*|(|w|)>:X\<times\>X\<rightarrow\>Y>, which
  obviously cannot be equal to the map <math|\<delta\><rsup|2>
  F<around*|(|w;\<eta\>|)>:X\<rightarrow\>Y>. We have however the following:

  <\lemma>
    <label|lem:g�teaux-fr�chet-second>Let <math|F:X\<rightarrow\>Y> be
    continuously G�teaux differentiable in <math|U\<subset\>X> open and
    assume that for each <math|w\<in\>U>, the map
    <math|d<rsup|2>\<nospace\>F<around*|(|w|)>> is a continuous bilinear
    form. If in addition the map <math|w\<mapsto\>d<rsup|2>\<nospace\>F<around*|(|w|)>>
    is continuous from <math|U> to <math|\<cal-L\><around*|(|X\<times\>X,Y|)>>,
    then <math|F> is twice Fr�chet differentiable and its second Fr�chet
    differential at any <math|w\<in\>U> is
    <math|D<rsup|2>\<nospace\>F<around*|(|w|)>=d<rsup|2>\<nospace\>F<around*|(|w|)>>.
  </lemma>

  <\proof>
    <todo|do this>.
  </proof>

  <subsection|A few computations>

  Without much attention to technicalities (e.g. differentiation under the
  integral sign), in this section we compute the first and second variation
  and Fr�chet derivatives of the limit functional

  <\equation*>
    I<around*|(|w|)>\<assign\><frac|\<theta\>|2>*<big|int><rsub|\<omega\>>Q<rsub|2><around|(|<wide*|<value|grs>
    u+<tfrac|1|2>*\<nabla\>v\<otimes\>\<nabla\>v|\<wide-squnderbrace\>><rsub|A>|)>+<frac|1|24>*<big|int><rsub|\<omega\>>Q<rsub|2><around|(|\<nabla\><rsup|2>
    v-I|)>,
  </equation*>

  which was derived in <eqref|eq:energy-btI> using the
  <em|<math|t>-independent> energy

  <\equation*>
    W<around*|(|t,F|)>\<assign\>W<rsub|0><around*|(|F*<around*|(|I+h<rsup|2>*<sqrt|\<theta\>>*t*I|)>|)>,
  </equation*>

  with <math|\<theta\>\<gtr\>0>. Here we have made the choice

  <\equation*>
    B<rsup|h><around*|(|t|)>=t*Id<rsub|3>.
  </equation*>

  In preparation for the computations to follow we collect the following
  results:<\footnote>
    Recall that if <math|Q<around*|[|\<cdot\>,\<cdot\>|]>> is a bilinear form
    in <math|\<bbb-R\><rsup|n\<times\>n>> and
    <math|F,G\<in\>\<bbb-R\><rsup|n\<times\>n>> are functions of
    <math|\<varepsilon\>>, then

    <\equation*>
      \<partial\><rsub|\<varepsilon\>> Q<around*|[|F,G|]>=Q<around*|[|\<partial\><rsub|\<varepsilon\>>
      F,G|]>+Q<around*|[|F,\<partial\><rsub|\<varepsilon\>> G|]>
    </equation*>

    as can be readily seen differentiating the expression in coordinates:
    <math|Q<around*|[|F,G|]>=F<rsub|i\<nocomma\>j>*Q<rsub|i\<nocomma\>j\<nocomma\>k\<nocomma\>l>*G<rsub|k\<nocomma\>l>>.
    If <math|Q<rsub|2><around*|(|\<cdot\>|)>> is now a quadratic form with
    associated symmetric bilinear form <math|Q<rsub|2><around*|[|\<cdot\>,\<cdot\>|]>>
    one has

    <\equation*>
      \<partial\><rsub|\<varepsilon\>> Q<rsub|2><around*|(|F|)>=2*Q<rsub|2><around*|[|\<partial\><rsub|\<varepsilon\>>
      F,F|]><text|<space|1em>and<space|1em>>\<partial\><rsub|\<varepsilon\>\<nocomma\>\<varepsilon\>><rsup|2>
      Q<rsub|2><around*|(|F|)>=2*Q<rsub|2><around*|[|\<partial\><rsub|\<varepsilon\>\<nocomma\>\<varepsilon\>><rsup|2>
      F,F|]>+2*Q<rsub|2><around*|(|\<partial\><rsub|\<varepsilon\>> F|)>.
    </equation*>
  </footnote>

  <\equation*>
    <frac|\<mathd\>|\<mathd\>\<varepsilon\>><move|\|<rsub|\<varepsilon\>=0>||-1.4spc>
    Q<rsub|2><around|(|A+\<varepsilon\>*B|)>=2Q<rsub|2><around*|[|A+\<varepsilon\>*B,B|]><move|\|<rsub|\<varepsilon\>=0>||-1.4spc>=2*Q<rsub|2><around*|[|A,B|]>,
  </equation*>

  <\equation*>
    <frac|\<mathd\>|\<mathd\>\<varepsilon\>><move|\|<rsub|\<varepsilon\>=0>||-1.4spc>
    Q<rsub|2><around|(|A+\<varepsilon\>*B+\<varepsilon\><rsup|2>*C|)>=2*Q<rsub|2><around*|[|A+\<varepsilon\>*B+\<varepsilon\><rsup|2>C,B+2*\<varepsilon\>*C|]><move|\|<rsub|\<varepsilon\>=0>||-1.4spc>=2*Q<rsub|2><around*|[|A,B|]>,
  </equation*>

  and

  <\equation*>
    <frac|\<mathd\><rsup|2>|\<mathd\>\<varepsilon\>><move|\|<rsub|\<varepsilon\>=0>||-1.4spc>
    Q<rsub|2><around|(|A+\<varepsilon\>*B|)>=2*Q<rsub|2><around*|(|B|)>,
  </equation*>

  <\eqnarray*>
    <tformat|<table|<row|<cell|<frac|\<mathd\><rsup|2>|\<mathd\>\<varepsilon\>><move|\|<rsub|\<varepsilon\>=0>||-1.4spc>
    Q<rsub|2><around|(|A+\<varepsilon\>*B+\<varepsilon\><rsup|2>*C|)>>|<cell|=>|<cell|2*Q<rsub|2><around*|[|2*C,A+\<varepsilon\>*B+\<varepsilon\><rsup|2>*C|]><move|\|<rsub|\<varepsilon\>=0>||-1.4spc>+2*Q<rsub|2><around*|(|B+2*\<varepsilon\>*C|)><move|\|<rsub|\<varepsilon\>=0>||-1.4spc>>>|<row|<cell|>|<cell|=>|<cell|4*Q<rsub|2><around*|[|A,C|]>+2*Q<rsub|2><around*|(|B|)>.>>>>
  </eqnarray*>

  <with-toc|hide-from-toc|<paragraph*|First variation>we begin with the first
  variation of <math|I> along <math|\<eta\>=<rigid|<around*|(|\<varphi\>,\<psi\>|)>>\<in\><rigid|C<rsup|\<infty\>><around*|(|\<omega\>;\<bbb-R\><rsup|2>|)>>\<times\><rigid|C<rsup|\<infty\>><around*|(|\<omega\>;\<bbb-R\>|)>>>:><\footnote>
    Notice that because <math|Q<rsub|2>> vanishes on antisymmetric matrices,
    we could drop the symmetrisations but we leave them because they remind
    of the fact that the bilinear form is not elliptic on the whole space.
  </footnote>

  <\equation*>
    <tabular|<tformat|<cwith|1|1|1|1|cell-row-span|1>|<cwith|1|1|1|1|cell-col-span|2>|<cwith|2|-1|1|1|cell-halign|r>|<cwith|3|3|1|1|cell-width|>|<cwith|3|3|1|1|cell-hmode|auto>|<table|<row|<cell|<frac|\<mathd\>|\<mathd\>\<varepsilon\>><move|\|<rsub|\<varepsilon\>=0>||-1.4spc>
    I<around*|(|w+\<varepsilon\>*\<eta\>|)>>|<cell|>>|<row|<cell|=>|<cell|<frac|\<mathd\>|\<mathd\>\<varepsilon\>><move|\|<rsub|\<varepsilon\>=0>||-1.4spc>
    I<around*|(|u+\<varepsilon\>*\<varphi\>,v+\<varepsilon\>*\<psi\>|)>>>|<row|<cell|<space|2em>=>|<cell|<frac|\<theta\>|2>*<frac|\<mathd\>|\<mathd\>\<varepsilon\>><move|\|<rsub|\<varepsilon\>=0>||-1.4spc>
    <big|int><rsub|\<omega\>>Q<rsub|2><around|(|<value|grs>
    u+\<varepsilon\>*<grs> \<varphi\>+<tfrac|1|2>*<around*|(|\<nabla\>v+\<varepsilon\>*\<nabla\>\<psi\>|)>\<otimes\><around*|(|\<nabla\>v+\<varepsilon\>*\<nabla\>\<psi\>|)>|)>>>|<row|<cell|>|<cell|<space|2em>+<frac|1|24>*<frac|\<mathd\>|\<mathd\>\<varepsilon\>><move|\|<rsub|\<varepsilon\>=0>||-1.4spc>
    <big|int><rsub|\<omega\>>Q<rsub|2><around*|(|\<nabla\><rsup|2>
    v-I+\<varepsilon\>*\<nabla\><rsup|2>\<psi\>|)>>>|<row|<cell|=>|<cell|<frac|\<theta\>|2>*<frac|\<mathd\>|\<mathd\>\<varepsilon\>><move|\|<rsub|\<varepsilon\>=0>||-1.4spc>
    <big|int><rsub|\<omega\>>Q<rsub|2><around|(|A+<wide*|\<varepsilon\>*<grs>
    \<varphi\>+<frac|\<varepsilon\>|2>*\<nabla\>v\<otimes\>\<nabla\>\<psi\>+<frac|\<varepsilon\>|2>*\<nabla\>\<psi\>\<otimes\>\<nabla\>v|\<wide-squnderbrace\>><rsub|\<varepsilon\>*B>+<wide*|<dfrac|\<varepsilon\><rsup|2>|2>*\<nabla\>\<psi\>\<otimes\>\<nabla\>\<psi\>|\<wide-squnderbrace\>><rsub|\<varepsilon\><rsup|2>*C>|)>>>|<row|<cell|>|<cell|<space|2em>+<frac|1|12>*<big|int><rsub|\<omega\>>Q<rsub|2><around*|[|\<nabla\><rsup|2>
    v-I,\<nabla\><rsup|2>\<psi\>|]>>>|<row|<cell|=>|<cell|\<theta\>*<big|int><rsub|\<omega\>>Q<rsub|2><around*|[|A,B|]>+<frac|1|12>*<big|int><rsub|\<omega\>>Q<rsub|2><around*|[|\<nabla\><rsup|2>
    v-I,\<nabla\><rsup|2>\<psi\>|]>>>|<row|<cell|=>|<cell|\<theta\>*<big|int><rsub|\<omega\>>Q<rsub|2><around|[|A,<grs>
    \<varphi\>+<around*|(|\<nabla\>v\<otimes\>\<nabla\>\<psi\>|)><rsub|sym>|]>+<frac|1|12>*<big|int><rsub|\<omega\>>Q<rsub|2><around*|[|\<nabla\><rsup|2>v-I,\<nabla\><rsup|2>\<psi\>|]>.>>>>>
  </equation*>

  We have then:

  <\eqnarray*>
    <tformat|<table|<row|<cell|\<delta\> I<around*|(|w;\<eta\>|)>>|<cell|=>|<cell|\<theta\>*<big|int><rsub|\<omega\>>Q<rsub|2><around*|[|<value|grs>
    u+<tfrac|1|2>*\<nabla\>v\<otimes\>\<nabla\>v,<grs>
    \<varphi\>+<around*|(|\<nabla\>v\<otimes\>\<nabla\>\<psi\>|)><rsub|sym>|]>>>|<row|<cell|>|<cell|>|<cell|<space|1em>+<frac|1|12>*<big|int><rsub|\<omega\>>Q<rsub|2><around*|[|\<nabla\><rsup|2>v-I,\<nabla\><rsup|2>\<psi\>|]>.<eq-number><label|eq:first-directional-derivative>>>>>
  </eqnarray*>

  <with-toc|hide-from-toc|<paragraph*|Second variation>With
  <math|w=<around*|(|u,v|)>,\<eta\>=<around*|(|\<varphi\>,\<psi\>|)>> and
  <math|A,B,C> as above we compute>

  <\eqnarray*>
    <tformat|<table|<row|<cell|\<delta\><rsup|2>
    I<around*|(|w;\<eta\>|)>>|<cell|=>|<cell|<frac|\<mathd\><rsup|2>|\<mathd\>\<varepsilon\><rsup|2>><move|\|<rsub|\<varepsilon\>=0>||-1.4spc>
    I<around*|(|w+\<varepsilon\>*\<eta\>|)>>>|<row|<cell|>|<cell|=>|<cell|<frac|\<theta\>|2>*<big|int><rsub|\<omega\>><frac|\<mathd\><rsup|2>|\<mathd\>\<varepsilon\><rsup|2>><move|\|<rsub|\<varepsilon\>=0>||-1.4spc>
    Q<rsub|2><around*|(|A+\<varepsilon\>*B+\<varepsilon\><rsup|2>*C|)>>>|<row|<cell|>|<cell|>|<cell|<space|1em>+<frac|1|24>*<big|int><rsub|\<omega\>><frac|\<mathd\><rsup|2>|\<mathd\>\<varepsilon\><rsup|2>><move|\|<rsub|\<varepsilon\>=0>||-1.4spc>
    Q<rsub|2><around*|(|\<nabla\><rsup|2>
    v-I+\<varepsilon\>*\<nabla\><rsup|2>\<psi\>|)>>>|<row|<cell|>|<cell|=>|<cell|\<theta\>*<big|int><rsub|\<omega\>><around*|[|2*Q<rsub|2><around*|[|A,C|]>+Q<rsub|2><around*|(|B|)>|]>+<frac|1|12>*<big|int><rsub|\<omega\>>Q<rsub|2><around*|(|\<nabla\><rsup|2>\<psi\>|)>>>|<row|<cell|>|<cell|=>|<cell|\<theta\>*<big|int><rsub|\<omega\>>Q<rsub|2><around*|[|<value|grs>
    u+<tfrac|1|2>*\<nabla\>v\<otimes\>\<nabla\>v,\<nabla\>\<psi\>\<otimes\>\<nabla\>\<psi\>|]>>>|<row|<cell|>|<cell|>|<cell|+\<theta\>*<big|int><rsub|\<omega\>>Q<rsub|2><around*|(|<grs>
    \<varphi\>+<around*|(|\<nabla\>v\<otimes\>\<nabla\>\<psi\>|)><rsub|sym>|)>+<frac|1|12>*<big|int><rsub|\<omega\>>Q<rsub|2><around*|(|\<nabla\><rsup|2>\<psi\>|)>.<eq-number><label|eq:second-variation-limit-energy>>>>>
  </eqnarray*>

  <with-toc|hide-from-toc|<paragraph*|First Fr�chet derivative>The map
  <eqref|eq:first-directional-derivative> is linear in
  <math|<around*|(|\<varphi\>,\<psi\>|)>\<in\>X> and bounded, so <math|I> is
  G�teaux differentiable with differential given by the previous equation.
  <todo|It is also continuous on <math|w=<around*|(|u,v|)>>>. Hence <math|I>
  is Fr�chet differentiable in <math|X> and by Lemma
  <reference|lem:g�teaux-fr�chet> its differential <math|D<rsub|w>
  I<around*|(|w|)>> is given by the integral in
  <eqref|eq:first-directional-derivative>.>

  <with-toc|hide-from-toc|<paragraph*|Second Fr�chet derivative>In order to
  compute <math|D<rsub|w><rsup|2> I<around*|(|w|)>> we start with the
  iterated directional derivative (but we could also compute
  <math|<frac|\<mathd\>|\<mathd\>\<varepsilon\>><move|\|<rsub|\<varepsilon\>=0>||-1.4spc>
  D\<space\>I<around*|(|u+\<varepsilon\>*\<varphi\><rsub|2>,v+\<varepsilon\>*\<psi\><rsub|2>;0|)><around*|[|\<varphi\><rsub|1>,\<psi\><rsub|1>|]>>)>

  <\equation*>
    <frac|\<mathd\><rsup|2>|\<mathd\>\<varepsilon\><rsub|1>*\<mathd\>\<varepsilon\><rsub|2>><move|\|<rsub|\<varepsilon\><rsub|i>=0>||-1.4spc>
    I<around*|(|u+\<varepsilon\><rsub|1>*\<varphi\><rsub|1>+\<varepsilon\><rsub|2>*\<varphi\><rsub|2>,v+\<varepsilon\><rsub|1>*\<psi\><rsub|1>+\<varepsilon\><rsub|2>*\<psi\><rsub|2>|)>=\<delta\>\<space\><around*|(|\<delta\>\<space\>I<around*|(|w;\<varphi\>|)>;\<psi\>|)>.
  </equation*>

  Again, the idea is that under suitable conditions the obtained map will be
  bilinear, symmetric and continuous and coincide with the second Fr�chet
  differential. Though mostly trivial, the computations are tedious so we
  split them and make use of the fact that terms which are independent of
  <math|\<varepsilon\><rsub|1>> or <math|\<varepsilon\><rsub|2>> or quadratic
  in either one vanish when we differentiate. We begin with the second
  integrand:

  <\equation*>
    <tabular|<tformat|<cwith|1|1|1|1|cell-row-span|1>|<cwith|1|1|1|1|cell-col-span|2>|<cwith|2|-1|1|1|cell-halign|r>|<table|<row|<cell|
    <frac|\<mathd\><rsup|2>|\<mathd\>\<varepsilon\><rsub|1>*\<mathd\>\<varepsilon\><rsub|2>><move|\|<rsub|\<varepsilon\><rsub|i>=0>||-1.4spc>
    Q<rsub|2><around*|(|\<nabla\><rsup|2>
    v+\<varepsilon\><rsub|1>*\<nabla\><rsup|2>
    \<psi\><rsub|1>+\<varepsilon\><rsub|2>*\<nabla\><rsup|2>
    \<psi\><rsub|2>-I|)>>|<cell|>>|<row|<cell|<space|1em>=>|<cell|<frac|\<mathd\><rsup|2>|\<mathd\>\<varepsilon\><rsub|1>*\<mathd\>\<varepsilon\><rsub|2>><move|\|<rsub|\<varepsilon\><rsub|i>=0>||-1.4spc>
    <around*|{|Q<rsub|2><around*|(|\<nabla\><rsup|2>
    v-I|)>+Q<rsub|2><around*|(|\<varepsilon\><rsub|1>*\<nabla\><rsup|2>
    \<psi\><rsub|1>|)>+Q<rsub|2><around*|(|\<varepsilon\><rsub|2>*\<nabla\><rsup|2>
    \<psi\><rsub|2>|)>+|\<nobracket\>>>>|<row|<cell|>|<cell|<space|1em>+2*Q<rsub|2><around*|[|\<nabla\><rsup|2>
    v-I,\<varepsilon\><rsub|1>*\<nabla\><rsup|2>
    \<psi\><rsub|1>|]>+2*Q<rsub|2><around*|[|\<nabla\><rsup|2>
    v-I,\<varepsilon\><rsub|2>*\<nabla\><rsup|2>
    \<psi\><rsub|2>|]>>>|<row|<cell|>|<cell|<around*|\<nobracket\>|<space|1em>+2*Q<rsub|2><around*|[|\<varepsilon\><rsub|1>*\<nabla\><rsup|2>
    \<psi\><rsub|1>,\<varepsilon\><rsub|2>*\<nabla\><rsup|2>
    \<psi\><rsub|2>|]>|}>>>|<row|<cell|=>|<cell|Q<rsub|2><around*|[|\<nabla\><rsup|2>
    \<psi\><rsub|1>,\<nabla\><rsup|2> \<psi\><rsub|2>|]>.>>>>>
  </equation*>

  For the first integrand we find (again, terms independent of, or quadratic
  in, <math|\<varepsilon\><rsub|1>> or <math|\<varepsilon\><rsub|2>> vanish):

  <\equation*>
    <tabular|<tformat|<cwith|1|1|1|1|cell-row-span|1>|<cwith|1|1|1|1|cell-col-span|2>|<cwith|2|-1|1|1|cell-halign|r>|<table|<row|<cell|
    <frac|\<mathd\><rsup|2>|\<mathd\>\<varepsilon\><rsub|1>*\<mathd\>\<varepsilon\><rsub|2>><move|\|<rsub|\<varepsilon\><rsub|i>=0>||-1.4spc>
    Q<rsub|2><around*|(|<grs> u+\<varepsilon\><rsub|1>*<grs>
    \<varphi\><rsub|1>+\<varepsilon\><rsub|2>*<grs>
    \<varphi\><rsub|2><phantom|<tfrac|1|2>>|\<nobracket\>>>|<cell|>>|<row|<cell|>|<cell|<space|2em><space|2em><around*|\<nobracket\>|+<tfrac|1|2>*\<nabla\><around*|(|v+\<varepsilon\><rsub|1>*\<psi\><rsub|1>+\<varepsilon\><rsub|2>*\<psi\><rsub|2>|)>\<otimes\>\<nabla\><around*|(|v+\<varepsilon\><rsub|1>*\<psi\><rsub|1>+\<varepsilon\><rsub|2>*\<psi\><rsub|2>|)>|)>>>|<row|<cell|<space|1em>=>|<cell|
    <frac|\<mathd\><rsup|2>|\<mathd\>\<varepsilon\><rsub|1>*\<mathd\>\<varepsilon\><rsub|2>><move|\|<rsub|\<varepsilon\><rsub|i>=0>||-1.4spc>
    Q<rsub|2><around*|(|F+\<varepsilon\><rsub|1>*A<rsub|1>+\<varepsilon\><rsub|2>*A<rsub|2>+\<varepsilon\><rsub|1><rsup|2>*<around*|(|\<ldots\>|)>+\<varepsilon\><rsub|2><rsup|2>*<around*|(|\<ldots\>|)>|\<nobracket\>>>>|<row|<cell|>|<cell|<space|4em><around*|\<nobracket\>|+\<varepsilon\><rsub|1>*\<varepsilon\><rsub|2>*2*<around*|(|\<nabla\>\<psi\><rsub|1>\<otimes\>\<nabla\>\<psi\><rsub|2>|)><rsub|sym>|)>>>|<row|<cell|=>|<cell|2*Q<rsub|2><around*|[|F,<around*|(|\<nabla\>\<psi\><rsub|1>\<otimes\>\<nabla\>\<psi\><rsub|2>|)><rsub|sym>|]>+2*Q<rsub|2><around*|[|A<rsub|1>,A<rsub|2>|]>,>>>>>
  </equation*>

  where <math|F=<grs>u+<frac*|1|2>*\<nabla\>v\<otimes\><value|grs>v>,
  <math|A<rsub|1>=<grs> \<varphi\><rsub|1>+<around*|(|\<nabla\>v\<otimes\>\<nabla\>\<psi\><rsub|1>|)><rsub|sym>>
  and <math|A<rsub|2>=<grs> \<varphi\><rsub|2>+<around*|(|\<nabla\>v\<otimes\>\<nabla\>\<psi\><rsub|2>|)><rsub|sym>>.
  We bring both computations together and obtain the map:

  <\eqnarray*>
    <tformat|<table|<row|<cell|<around*|[|<around*|(|\<varphi\><rsub|1>,\<psi\><rsub|1>|)>,<around*|(|\<varphi\><rsub|2>,\<psi\><rsub|2>|)>|]>>|<cell|\<mapsto\>>|<cell|\<theta\>*<big|int><rsub|\<omega\>>Q<rsub|2><around*|[|<value|grs>
    u+<tfrac|1|2>*\<nabla\>v\<otimes\>\<nabla\>v,<around*|(|\<nabla\>\<psi\><rsub|1>\<otimes\>\<nabla\>\<psi\><rsub|2>|)><rsub|sym>|]>>>|<row|<cell|>|<cell|>|<cell|<space|1em>+\<theta\>*<big|int><rsub|\<omega\>>Q<rsub|2><around*|[|<grs>
    \<varphi\><rsub|1>+<around*|(|\<nabla\>v\<otimes\>\<nabla\>\<psi\><rsub|1>|)><rsub|sym>,|\<nobracket\>>>>|<row|<cell|>|<cell|>|<cell|<space|5.3em><around*|\<nobracket\>|<grs>
    \<varphi\><rsub|2>+<around*|(|\<nabla\>v\<otimes\>\<nabla\>\<psi\><rsub|2>|)><rsub|sym>|]>>>|<row|<cell|>|<cell|>|<cell|<space|1em>+<frac|1|12>*<big|int><rsub|\<omega\>>Q<rsub|2><around*|[|\<nabla\><rsup|2>
    \<psi\><rsub|1>,\<nabla\><rsup|2> \<psi\><rsub|2>|]>.>>>>
  </eqnarray*>

  This is clearly linear on <math|<around*|(|\<varphi\><rsub|i>,\<psi\><rsub|i>|)>>
  and <todo|because it is also continuous> on <math|<around*|(|u,v|)>>, it is
  in fact the second Fr�chet differential of <math|I> by Lemma
  <reference|lem:g�teaux-fr�chet-second>. Finally, evaluation at any
  <math|w\<in\>X> and <math|\<theta\>=0> yields

  <\equation>
    <label|eq:D2-at-0>D<rsup|2><rsub|w> I<around*|(|w;0|)><around*|[|<around*|(|\<varphi\><rsub|1>,\<psi\><rsub|1>|)>,<around*|(|\<varphi\><rsub|2>,\<psi\><rsub|2>|)>|]>=<frac|1|12>*<big|int><rsub|\<omega\>>Q<rsub|2><around*|[|\<nabla\><rsup|2>
    \<psi\><rsub|1>,\<nabla\><rsup|2> \<psi\><rsub|2>|]>.
  </equation>

  The induced quadratic form is positive semidefinite by Poincar�'s
  inequality <eqref|eq:Poincar�-convex> and Corollary
  <reference|cor:korn-poincare>.

  <\with-toc|hide-from-toc>
    <paragraph*|Partial derivatives>Finally, at the risk of being a bit
    repetitious, we compute explicitly the partial derivatives of <math|I>,
    for their use in Theorem <reference|th:implicit-function>. The first
    variation of <math|I> along <math|<rigid|\<varphi\>>\<in\><rigid|C<rsup|\<infty\>><around*|(|\<omega\>;\<bbb-R\><rsup|2>|)>>>
    is
  </with-toc>

  <\equation*>
    <tabular|<tformat|<cwith|1|1|1|1|cell-row-span|1>|<cwith|1|1|1|1|cell-col-span|2>|<cwith|2|-1|1|1|cell-halign|r>|<cwith|2|2|1|1|cell-width|>|<cwith|2|2|1|1|cell-hmode|auto>|<table|<row|<cell|<frac|\<mathd\>|\<mathd\>\<varepsilon\>><move|\|<rsub|\<varepsilon\>=0>||-1.4spc>
    I<around*|(|u+\<varepsilon\>*\<varphi\>,v|)>>|<cell|>>|<row|<cell|<space|2em>=>|<cell|<frac|\<theta\>|2>*<frac|\<mathd\>|\<mathd\>\<varepsilon\>><move|\|<rsub|\<varepsilon\>=0>||-1.4spc>
    <around|\<langle\>|<value|grs> u+<tfrac|1|2>*\<nabla\>v\<otimes\>\<nabla\>v+\<varepsilon\>*<grs>
    \<varphi\>|\<rangle\>>+<frac|1|24>*<frac|\<mathd\>|\<mathd\>\<varepsilon\>><move|\|<rsub|\<varepsilon\>=0>||-1.4spc>
    <around*|\<langle\>|\<nabla\><rsup|2>
    v-I|\<rangle\>>>>|<row|<cell|=>|<cell|\<theta\>*<around|\<langle\>|<value|grs>
    u+<tfrac|1|2>*\<nabla\>v\<otimes\>\<nabla\>v,<grs>
    \<varphi\>|\<rangle\>>.>>>>>
  </equation*>

  This map is linear in <math|\<varphi\>> and bounded and it is also
  continuous on <math|u\<in\>X<rsub|u>>. Hence <math|I> is Fr�chet
  differentiable wrt. <math|u\<in\>X<rsub|u>> and by Lemma
  <reference|lem:g�teaux-fr�chet> its differential
  <math|\<partial\><rsub|u> I> at <math|<around*|(|u,v|)>> is given by the
  previous integral. Analogously we compute for
  <math|\<psi\>\<in\>C<rsup|\<infty\>><around*|(|\<omega\>;\<bbb-R\>|)>>:

  <\equation*>
    <tabular|<tformat|<cwith|1|1|1|1|cell-row-span|1>|<cwith|1|1|1|1|cell-col-span|2>|<cwith|2|-1|1|1|cell-halign|r>|<cwith|2|2|1|1|cell-width|>|<cwith|2|2|1|1|cell-hmode|auto>|<table|<row|<cell|<frac|\<mathd\>|\<mathd\>\<varepsilon\>><move|\|<rsub|\<varepsilon\>=0>||-1.4spc>
    I<around*|(|u,v+\<varepsilon\>*\<psi\>|)>>|<cell|>>|<row|<cell|<space|2em>=>|<cell|<frac|\<theta\>|2>*<frac|\<mathd\>|\<mathd\>\<varepsilon\>><move|\|<rsub|\<varepsilon\>=0>||-1.4spc>
    <around|\<langle\>|<value|grs> u+<tfrac|1|2>*<around*|(|\<nabla\>v+\<varepsilon\>*\<nabla\>\<psi\>|)>\<otimes\><around*|(|\<nabla\>v+\<varepsilon\>*\<nabla\>\<psi\>|)>|\<rangle\>>>>|<row|<cell|>|<cell|<space|2em>+<frac|1|24>*<frac|\<mathd\>|\<mathd\>\<varepsilon\>><move|\|<rsub|\<varepsilon\>=0>||-1.4spc>
    <around*|\<langle\>|\<nabla\><rsup|2>
    v-I+\<varepsilon\>*\<nabla\><rsup|2>\<psi\>|\<rangle\>>>>|<row|<cell|=>|<cell|<frac|\<theta\>|2>*<frac|\<mathd\>|\<mathd\>\<varepsilon\>><move|\|<rsub|\<varepsilon\>=0>||-1.4spc>
    <around|\<langle\>|<value|grs> u+<tfrac|1|2>*\<nabla\>v\<otimes\>\<nabla\>v+\<varepsilon\>*<around*|(|\<nabla\>v\<otimes\>\<nabla\>\<psi\>|)><rsub|sym>+<dfrac|\<varepsilon\><rsup|2>|2>*\<nabla\>\<psi\>\<otimes\>\<nabla\>\<psi\>|\<rangle\>>>>|<row|<cell|>|<cell|<space|2em>+<frac|1|12>*<around*|\<langle\>|\<nabla\><rsup|2>
    v-I,\<nabla\><rsup|2>\<psi\>|\<rangle\>>>>|<row|<cell|=>|<cell|\<theta\>*<around|\<langle\>|<value|grs>
    u+<tfrac|1|2>*\<nabla\>v\<otimes\>\<nabla\>v,<around*|(|\<nabla\>v\<otimes\>\<nabla\>\<psi\>|)><rsub|sym>|\<rangle\>>>>|<row|<cell|>|<cell|<space|2em>+<frac|1|12>*<around*|\<langle\>|\<nabla\><rsup|2>
    v-I,\<nabla\><rsup|2>\<psi\>|\<rangle\>>.>>>>>
  </equation*>

  And in the same manner as above we conclude that this expression yields the
  derivative <math|\<partial\><rsub|v>I<around*|(|u,v;\<theta\>|)>>.

  <appendix|Notation><label|app:notation>

  <todo|format all this>:

  <math|\<simeq\>,\<lesssim\>> denote equality, resp. inequality, up to a
  constant which doesn't depend on the quantities involved.

  <math|x=<around*|(|x<rprime|'>,x<rsub|3>|)>\<in\>\<bbb-R\><rsup|3>,x<rprime|'>\<in\>\<bbb-R\><rsup|2>>.

  <math|<around*|[|A|]>\<assign\><sqrt|A<rsup|\<top\>>*A>> for any matrix
  <math|A>.

  <math|<around*|[|N|]>\<assign\><around*|{|n\<in\>\<bbb-N\>:n\<less\>N|}>>.

  <math|A<rsub|sym>=sym A=<tfrac|1|2>*<around*|(|A+A<rsup|\<top\>>|)>>, the
  symmetric part of matrix <math|A>.

  <math|A<rsub|ant>=ant A=<tfrac|1|2>*<around*|(|A-A<rsup|\<top\>>|)>>, the
  antisymmetric part of matrix <math|A>.

  <math|O<around*|(|n|)>> Orthogonal group: Real <math|n\<times\>n> matrices
  <math|A> such that <math|A<rsup|\<top\>>*A=I>.

  <math|SO<around*|(|n|)>> Special orthogonal group. Real <math|n\<times\>n>
  matrices <math|A> such that <math|A<rsup|\<top\>>A=I> and <math|det A=1>.

  <math|so<around*|(|n|)>> The set of real <math|n\<times\>n> antisymmetric
  matrices.

  <math|\<nabla\>f=<around*|(|\<partial\><rsub|1>f,\<partial\><rsub|2>f,\<partial\><rsub|3>f|)><rsup|\<top\>>>,
  a column vector, for <math|f:\<bbb-R\><rsup|3>\<rightarrow\>\<bbb-R\>>.\ 

  <math|<around*|(|\<nabla\>y|)><rsub|i\<nocomma\>j>=y<rsub|i,j>=\<partial\><rsub|j>
  y<rsub|i>,i,j\<in\><around*|{|1,2,3|}>>, each row
  <math|\<nabla\><rsup|\<top\>>y<rsub|i>>, if
  <math|y:\<bbb-R\><rsup|3>\<rightarrow\>\<bbb-R\><rsup|3>>.

  <math|<around*|(|\<nabla\><rprime|'>y|)><rsub|\<rho\>\<nocomma\>\<tau\>>=y<rsub|\<rho\>,\<tau\>>,\<rho\>,\<tau\>\<in\><around*|{|1,2|}>>
  for any <math|y:\<bbb-R\><rsup|3>\<rightarrow\>\<bbb-R\><rsup|3>> is the
  <math|2\<times\>2> gradient or Jacobi matrix of <math|y> wrt. the first two
  variables.

  <math|<grs> u=<frac|1|2><around*|(|\<nabla\>u+\<nabla\><rsup|\<top\>>
  u|)>>, the symmetrised gradient of <math|u:\<bbb-R\><rsup|2>\<rightarrow\>\<bbb-R\><rsup|2>>.

  <math|\<nabla\><rsub|h> y=<around*|(|\<partial\><rsub|1>
  y,\<partial\><rsub|2> y,<frac*|1|h>*\<partial\><rsub|3>y|)>> with
  <math|y:\<Omega\>\<subset\>\<bbb-R\><rsup|3>\<rightarrow\>\<bbb-R\><rsup|3>>
  a deformation.

  <math|\<nabla\><rsup|2> v>, the Hessian matrix of
  <math|v:\<bbb-R\><rsup|n>\<rightarrow\>\<bbb-R\>>.

  <math|\<Delta\><rsup|2>>, the bilaplacian operator. In
  <math|\<bbb-R\><rsup|2>>: <math|\<Delta\><rsup|2>=\<partial\><rsub|1><rsup|4>+2*\<partial\><rsup|2><rsub|1>*\<partial\><rsub|2><rsup|2>+\<partial\><rsup|4><rsub|2>>.

  <math|<wide|G|^>\<assign\>G<rsub|\<alpha\>\<nocomma\>\<beta\>>*e<rsub|\<alpha\>>\<otimes\>e<rsub|\<beta\>>\<in\>\<bbb-R\><rsup|3\<times\>3>>,
  <math|G\<in\>\<bbb-R\><rsup|2\<times\>2>,\<alpha\>,\<beta\>\<in\><around*|{|1,2|}>>
  and <math|e<rsub|1>,e<rsub|2>\<in\>\<bbb-R\><rsup|3>> are the standard
  basis vectors.

  <math|<wide|\<nabla\>|^>u\<assign\><around*|(|\<nabla\><rprime|'>u|)><rsub|\<alpha\>\<nocomma\>\<beta\>>*e<rsub|\<alpha\>>\<otimes\>e<rsub|\<beta\>>\<in\>\<bbb-R\><rsup|3\<times\>3>>
  for <math|u:\<omega\>\<subset\>\<bbb-R\><rsup|2>\<rightarrow\>\<bbb-R\><rsup|2>>,
  and <math|\<alpha\>,\<beta\>\<in\><around*|{|1,2|}>,e<rsub|1>,e<rsub|2>\<in\>\<bbb-R\><rsup|3>>
  the standard basis vectors.

  <math|<wide|\<nabla\>|^>v\<assign\><around*|(|\<partial\><rsub|1>
  v,\<partial\><rsub|2> v,0|)><rsup|\<top\>>\<in\>\<bbb-R\><rsup|3>> for
  <math|v:\<omega\>\<subset\>\<bbb-R\><rsup|2>\<rightarrow\>\<bbb-R\>>.

  <math|<wide|B|\<check\>>\<in\>\<bbb-R\><rsup|2\<times\>2>> is the matrix
  resulting from the deletion of the third row and column of any
  <math|B\<in\>\<bbb-R\><rsup|3\<times\>3>>

  A quadratic form <math|Q<around*|(|\<cdot\>|)>> has the associated unique
  bilinear form <math|Q<around*|[|\<cdot\>,\<cdot\>|]>>.

  <math|<around*|\<\|\|\>|v|\<\|\|\>><rsub|k,p,\<Omega\>>=<around*|\<\|\|\>|v|\<\|\|\>><rsub|W<rsup|k,p><around*|(|\<Omega\>|)>>>.
  We will omit the domain when it is clear from the context.

  <math|\<mu\>,\<lambda\>> are the Lam� constants of an isotropic
  hyperelastic material.

  w.s.l.s.c. Weakly sequentially lower semicontinuous.

  (\<dagger\>),(\<ddagger\>),(\<star\>) Are references to equations valid
  only in the local scope (the innermost environment, section, etc. in which
  they appear).

  <\bibliography|bib|tm-alpha|thesis.bib>
    <\bib-list|67>
      <bibitem*|ABH+15><label|bib-alnaes_fenics_2015>Martin<nbsp>S.<nbsp>Alnaes,
      Jan Blechta, Johan Hake, August Johansson, Benjamin Kehlet, Anders
      Logg, Chris Richardson, Johannes Ring,
      Marie<nbsp>E.<nbsp>Rognes<localize|, and >Garth<nbsp>N.<nbsp>Wells.
      <newblock>The FEniCS Project Version 1.5.
      <newblock><with|font-shape|italic|Archive of Numerical Software>,
      3(100), 2015.<newblock>

      <bibitem*|ABP88><label|bib-acerbi_thin_1988>E.<nbsp>Acerbi,
      G.<nbsp>Buttazzo<localize|, and >D.<nbsp>Percivale. <newblock>Thin
      inclusions in linear elasticity: a variational approach.
      <newblock><with|font-shape|italic|Journal f�r die reine und angewandte
      Mathematik>, 386:99\U115, 1988.<newblock>

      <bibitem*|ABP91><label|bib-acerbi_variational_1991>Emilio Acerbi,
      Giuseppe Buttazzo<localize|, and >Danilo Percivale. <newblock>A
      variational definition of the strain energy for an elastic string.
      <newblock><with|font-shape|italic|Journal of Elasticity>,
      25(2):137\U148, mar 1991. <newblock>Citecount: 00000.<newblock>

      <bibitem*|ABP94><label|bib-anzellotti_dimension_1994>G.<nbsp>Anzellotti,
      S.<nbsp>Baldo<localize|, and >D.<nbsp>Percivale. <newblock>Dimension
      reduction in variational problems, asymptotic development in
      <math|\<Gamma\>>-Convergence and thin structures in elasticity.
      <newblock><with|font-shape|italic|Asymptotic Analysis>, 9(1):61\U100,
      jan 1994. <newblock>Citecount: 00000.<newblock>

      <bibitem*|ADD12><label|bib-agostiniani_linear_2012>Virginia
      Agostiniani, Gianni Dal Maso<localize|, and >Antonio Desimone.
      <newblock>Linear elasticity obtained from finite elasticity by
      $<math|>Gamma$-Convergence under weak coerciveness conditions.
      <newblock><with|font-shape|italic|Annales de l'Institut Henri Poincar�.
      Analyse non lin�aire>, 29:715\U735, 2012.<newblock>

      <bibitem*|AF03><label|bib-adams_sobolev_2003>Robert<nbsp>A.<nbsp>Adams<localize|
      and >John<nbsp>J.<nbsp>F.<nbsp>Fournier.
      <newblock><with|font-shape|italic|Sobolev Spaces>.
      <newblock><localize|Number> 140<localize| in >Pure and applied
      mathematics. Academic Press, Department of Mathematics, The University
      of British Columbia Vancouver, Canada, 2nd<localize| edition>,
      2003.<newblock>

      <bibitem*|AMZ02><label|bib-arnold_range_2002>Douglas<nbsp>N.<nbsp>Arnold,
      Alexandre<nbsp>L.<nbsp>Madureira<localize|, and >Sheng Zhang.
      <newblock>On the range of applicability of the
      Reissner<textendash|Mindlin> and Kirchhoff<textendash|Love> plate
      bending models. <newblock><with|font-shape|italic|Journal of elasticity
      and the physical science of solids>, 67(3):171\U185, jun 2002.
      <newblock>Citecount: 00000.<newblock>

      <bibitem*|Bar13><label|bib-bartels_approximation_2013>S.<nbsp>Bartels.
      <newblock>Approximation of Large Bending Isometries with Discrete
      Kirchhoff Triangles. <newblock><with|font-shape|italic|SIAM Journal on
      Numerical Analysis>, 51(1):516\U525, jan 2013.<newblock>

      <bibitem*|Bar15><label|bib-bartels_numerical_2015>S�ren Bartels.
      <newblock><with|font-shape|italic|Numerical Methods for Nonlinear
      Partial Differential Equations>, <localize|volume><nbsp>47<localize| of
      ><with|font-shape|italic|Springer Series in Computational Mathematics>.
      <newblock>Springer International Publishing, Cham, 2015.<newblock>

      <bibitem*|Bar16><label|bib-bartels_numerical_2016>S�ren Bartels.
      <newblock>Numerical solution of a Foppl-von Karman model.
      <newblock>2016.<newblock>

      <bibitem*|BCDM02><label|bib-belgacem_energy_2002>Hafedh<nbsp>Ben
      Belgacem, Sergio Conti, Antonio DeSimone<localize|, and >Stefan M�ller.
      <newblock>Energy scaling of compressed elastic films -
      three-dimensional elasticity and reduced theories.
      <newblock><with|font-shape|italic|Archive for Rational Mechanics and
      Analysis>, 164(1):1\U37, aug 2002. <newblock>Citecount:
      00059.<newblock>

      <bibitem*|BD98><label|bib-braides_homogenization_1998>Andrea
      Braides<localize| and >Anneliese Defranceschi.
      <newblock><with|font-shape|italic|Homogenization of Multiple
      Integrals>. <newblock>Clarendon Press, 1998.<newblock>

      <bibitem*|Bha09><label|bib-bhatia_positive_2009>Rajendra Bhatia.
      <newblock><with|font-shape|italic|Positive Definite Matrices>.
      <newblock>Princeton Series in Applied Mathematics. Princeton University
      Press, jan 2009.<newblock>

      <bibitem*|BNRS17><label|bib-brenner_interior_2017>Susanne<nbsp>C.<nbsp>Brenner,
      Michael Neilan, Armin Reiser<localize|, and >Li-Yeng Sung. <newblock>A
      $c<math|<wide|<text|0>|^>>$ interior penalty method for a von K�rm�n
      plate. <newblock><with|font-shape|italic|Numerische Mathematik>,
      135(3):803\U832, mar 2017. <newblock>Citecount: 00000.<newblock>

      <bibitem*|BP90><label|bib-babuska_plate_1990>I.<nbsp>Babu�ka<localize|
      and >J.<nbsp>Pitk�ranta. <newblock>The plate paradox for hard and soft
      simple support. <newblock><with|font-shape|italic|SIAM Journal on
      Mathematical Analysis>, 21(3):551\U576, may 1990.<newblock>

      <bibitem*|Bra06><label|bib-braides_handbook_2006>Andrea Braides.
      <newblock>A handbook of $<math|>Gamma$-Convergence.
      <newblock><localize|In >M.<nbsp>Chipot<localize| and
      >P.<nbsp>Quittner<localize|, editors>,
      <with|font-shape|italic|Stationary Partial Differential Equations>,
      <localize|volume><nbsp>3<localize| of ><with|font-shape|italic|Handbook
      of differential equations>, <localize|pages >101\U213. Elsevier,
      2006.<newblock>

      <bibitem*|BS92><label|bib-babuska_locking_1992>Ivo Babu�ka<localize|
      and >Manil Suri. <newblock>On Locking and Robustness in the Finite
      Element Method. <newblock><with|font-shape|italic|SIAM Journal on
      Numerical Analysis>, 29(5):1261\U1293, 1992. <newblock>Citecount:
      00254.<newblock>

      <bibitem*|BS05><label|bib-brenner_interior_2005>Susanne<nbsp>C.<nbsp>Brenner<localize|
      and >Li-Yeng Sung. <newblock>$c<math|<wide|<text|0>|^>>$ interior
      penalty methods for fourth order elliptic boundary value problems on
      polygonal domains. <newblock><with|font-shape|italic|Journal of
      Scientific Computing>, 22-23(1-3):83\U118, jun 2005.<newblock>

      <bibitem*|BS08><label|bib-brenner_mathematical_2008>Susanne<nbsp>C.<nbsp>Brenner<localize|
      and >L.<nbsp>Ridgway Scott. <newblock><with|font-shape|italic|The
      Mathematical Theory of Finite Element Methods>.
      <newblock><localize|Number><nbsp>15<localize| in >Texts in Applied
      Mathematics. Springer New York, New York, NY, 3<localize| edition>,
      2008.<newblock>

      <bibitem*|CFM05><label|bib-conti_new_2005>Sergio Conti, Daniel
      Faraco<localize|, and >Francesco Maggi. <newblock>A new approach to
      counterexamples to $l<math|<wide|<text|1>|^>>$ estimates:
      {<vphantom|}>K<vphantom|{>}orn's inequality, geometric rigidity, and
      regularity for gradients of separately convex functions.
      <newblock><with|font-shape|italic|Archive for Rational Mechanics and
      Analysis>, 175(2):287\U300, feb 2005.<newblock>

      <bibitem*|Cia88><label|bib-ciarlet_mathematical_1988>Philippe<nbsp>G
      Ciarlet. <newblock><with|font-shape|italic|Mathematical Elasticity:
      Three-Dimensional Elasticity>, <localize|volume><nbsp>1<localize| of
      ><with|font-shape|italic|Studies in Mathematics and Its Applications>.
      <newblock>Elsevier, 1988.<newblock>

      <bibitem*|Cia97><label|bib-ciarlet_mathematical_1997>Philippe<nbsp>G.<nbsp>Ciarlet.
      <newblock><with|font-shape|italic|Mathematical Elasticity: Theory of
      Plates>, <localize|volume><nbsp>2<localize| of
      ><with|font-shape|italic|Studies in Mathematics and its Applications>.
      <newblock>North-Holland, 1997.<newblock>

      <bibitem*|Cia05><label|bib-ciarlet_introduction_2005>Philippe<nbsp>G
      Ciarlet. <newblock><with|font-shape|italic|An Introduction to
      Differential Geometry with Applications to Elasticity>.
      <newblock>Springer, City University of Hong Kong, aug 2005.<newblock>

      <bibitem*|CM08><label|bib-conti_confining_2008>Sergio Conti<localize|
      and >Francesco Maggi. <newblock>Confining thin elastic sheets and
      folding paper. <newblock><with|font-shape|italic|Archive for Rational
      Mechanics and Analysis>, 187(1):1\U48, jan 2008.<newblock>

      <bibitem*|Con04><label|bib-conti_lowenergy_2004>Sergio Conti.
      <newblock><with|font-shape|italic|Low-Energy Deformations of Thin
      Elastic Plates: Isometric Embeddings and Branching Patterns>.
      <newblock>Habilitationsschreiben, Leipzig University, 2004.
      <newblock>Citecount: 00014.<newblock>

      <bibitem*|CR72><label|bib-ciarlet_general_1972>Philippe<nbsp>G
      Ciarlet<localize| and >P.<nbsp>A.<nbsp>Raviart. <newblock>General
      lagrange and hermite interpolation in
      $<math|>mathbb{<vphantom|}>R<vphantom|{>}<math|<wide|<text|n>|^>>$ with
      applications to finite element methods.
      <newblock><with|font-shape|italic|Archive for Rational Mechanics and
      Analysis>, 46:177\U199, jan 1972. <newblock>Citecount: 00000.<newblock>

      <bibitem*|CS06><label|bib-conti_rigidity_2006>Sergio Conti<localize|
      and >Ben Schweizer. <newblock>Rigidity and $<math|>Gamma$-Convergence
      for solid-solid phase transitions with SO(2) invariance.
      <newblock><with|font-shape|italic|Communications on Pure and Applied
      Mathematics>, 59(6):830\U868, jun 2006.<newblock>

      <bibitem*|Dac07><label|bib-dacorogna_direct_2007>Bernard Dacorogna.
      <newblock><with|font-shape|italic|Direct Methods in the Calculus of
      Variations>. <newblock><localize|Number><nbsp>78<localize| in >Applied
      Mathematical Sciences. Springer, 2<localize| edition>, jan
      2007.<newblock>

      <bibitem*|DD12><label|bib-demengel_functional_2012>Fran�oise
      Demengel<localize| and >Gilbert Demengel.
      <newblock><with|font-shape|italic|Functional Spaces for the Theory of
      Elliptic Partial Differential Equations>,
      <localize|volume><nbsp>8<localize| of
      ><with|font-shape|italic|Universitext>. <newblock>Springer,
      2012.<newblock>

      <bibitem*|DFM�17><label|bib-dacorogna_vectorvalued_2017>Bernard
      Dacorogna, Nicola Fusco, Stefan M�ller<localize|, and >Vladim�r �ver�k.
      <newblock><with|font-shape|italic|Vector-Valued Partial Differential
      Equations and Applications>. <newblock><localize|Number> 2179<localize|
      in >Lecture Notes in Mathematics. Springer, Cetraro, Italy 2013, 2017.
      <newblock>Citecount: 00000.<newblock>

      <bibitem*|DNP02><label|bib-dalmaso_linearized_2002>G.<nbsp>Dal Maso,
      M.<nbsp>Negri<localize|, and >D.<nbsp>Percivale. <newblock>Linearized
      Elasticity as <math|\<Gamma\>>-Limit of Finite Elasticity.
      <newblock><with|font-shape|italic|Set-Valued Analysis>,
      10(2-3):165\U183, 2002.<newblock>

      <bibitem*|FJM02><label|bib-friesecke_theorem_2002>Gero Friesecke,
      Richard<nbsp>D.<nbsp>James<localize|, and >Stefan M�ller. <newblock>A
      theorem on geometric rigidity and the derivation of nonlinear plate
      theory from three-dimensional elasticity.
      <newblock><with|font-shape|italic|Communications on Pure and Applied
      Mathematics>, 55(11):1461\U1506, 2002.<newblock>

      <bibitem*|FJM06><label|bib-friesecke_hierarchy_2006>Gero Friesecke,
      Richard<nbsp>D.<nbsp>James<localize|, and >Stefan M�ller. <newblock>A
      hierarchy of plate models derived from nonlinear elasticity by
      $<math|>Gamma$-Convergence. <newblock><with|font-shape|italic|Archive
      for Rational Mechanics and Analysis>, 180(2):183\U236, may
      2006.<newblock>

      <bibitem*|FL07><label|bib-fonseca_modern_2007>Irene Fonseca<localize|
      and >Giovanni Leoni. <newblock><with|font-shape|italic|Modern Methods
      in the Calculus of Variations: Lp Spaces>. <newblock>Springer
      Monographs in Mathematics. Springer, 2007. <newblock>DOI
      10.1007/978-0-387-69006-3.<newblock>

      <bibitem*|FP15><label|bib-falach_justification_2015>Lior Falach,
      Roberto Paroni<localize|, and >Paolo Podio-Guidugli. <newblock>A
      justification of the Timoshenko beam model through
      <math|\<Gamma\>>-Convergence. <newblock><with|font-shape|italic|Analysis
      and Applications>, 15(02):261\U277, aug 2015.<newblock>

      <bibitem*|GRS07><label|bib-grossmann_numerical_2007>Christian
      Grossmann, Hans-G�rg Roos<localize|, and >Martin Stynes.
      <newblock><with|font-shape|italic|Numerical Treatment of Partial
      Differential Equations>. <newblock>Universitext. Springer Berlin
      Heidelberg, Berlin, Heidelberg, 2007.<newblock>

      <bibitem*|HKO08><label|bib-howell_applied_2008>Peter Howell, Gregory
      Kozyreff<localize|, and >John Ockendon.
      <newblock><with|font-shape|italic|Applied Solid Mechanics>.
      <newblock><localize|Number><nbsp>43<localize| in >Cambridge Texts in
      Applied Mathematics. Cambridge University Press, dec 2008.
      <newblock>Citecount: 00000.<newblock>

      <bibitem*|Hor11><label|bib-hornung_approximation_2011>Peter Hornung.
      <newblock>Approximation of flat $w<math|<wide|<text|{>|^>>2,2}$
      isometric immersions by smooth ones.
      <newblock><with|font-shape|italic|Archive for Rational Mechanics and
      Analysis>, 199(3):1015\U1067, mar 2011.<newblock>

      <bibitem*|JS09><label|bib-jerrard_critical_2009>Robert
      Jerrard<localize| and >Peter Sternberg. <newblock>Critical points via
      <math|\<Gamma\>>-Convergence: general theory and applications.
      <newblock><with|font-shape|italic|Journal of the European Mathematical
      Society>, <localize|pages >705\U753, 2009.<newblock>

      <bibitem*|JS13><label|bib-jesenko_closure_2013>Martin Jesenko<localize|
      and >Bernd Schmidt. <newblock>Closure and commutability results for
      Gamma-Limits and the geometric linearization and homogenization of
      multi-well energy functionals. <newblock><with|font-shape|italic|ArXiv:1308.0963
      [cond-mat]>, aug 2013.<newblock>

      <bibitem*|LMP11><label|bib-lewicka_fopplvon_2011>Marta Lewicka,
      L.<nbsp>Mahadevan<localize|, and >Mohammad<nbsp>Reza Pakzad.
      <newblock>The F�ppl-von K�rm�n equations for plates with incompatible
      strains. <newblock><with|font-shape|italic|Proceedings of the Royal
      Society of London. Series A. Mathematical, Physical and Engineering
      Sciences>, 467(2126):402\U426, 2011.<newblock>

      <bibitem*|LMP14><label|bib-lewicka_models_2014>Marta Lewicka,
      L.<nbsp>Mahadevan<localize|, and >Mohammad<nbsp>Reza Pakzad.
      <newblock>Models for elastic shells with incompatible strains.
      <newblock><with|font-shape|italic|Proceedings of the Royal Society A:
      Mathematical, Physical and Engineering Science>, 470(2165):20130604,
      aug 2014.<newblock>

      <bibitem*|LMW12><label|bib-logg_automated_2012>Anders Logg, Kent-Andre
      Mardal<localize|, and >Garth<nbsp>N.<nbsp>Wells<localize|, editors>.
      <newblock><with|font-shape|italic|Automated Solution of Differential
      Equations by the Finite Element Method>.
      <newblock><localize|Number><nbsp>84<localize| in >Lecture notes in
      computational science and engineering. Springer, 2012.<newblock>

      <bibitem*|LP09><label|bib-lewicka_infinite_2009>Marta Lewicka<localize|
      and >Reza Pakzad. <newblock>The infinite hierarchy of elastic shell
      models: some recent results and a conjecture.
      <newblock><with|font-shape|italic|ArXiv:0907.1585 [math]>, jul
      2009.<newblock>

      <bibitem*|LR95><label|bib-ledret_nonlinear_1995>Herv� Le Dret<localize|
      and >Annie Raoult. <newblock>The nonlinear membrane model as
      variational limit of nonlinear three-dimensional elasticity.
      <newblock><with|font-shape|italic|Journal de math�matiques pures et
      appliqu�es>, 74(6):549\U578, 1995. <newblock>Citecount:
      00000.<newblock>

      <bibitem*|MDJ17><label|bib-maclaurin_autograd_2017>Douglas Maclaurin,
      David Duvenaud<localize|, and >Matt Johnson. <newblock>Autograd:
      Efficient computation of derivatives of numpy code. <newblock>dec
      2017.<newblock>

      <bibitem*|MH94><label|bib-marsden_mathematical_1994>Jerrold<nbsp>E.<nbsp>Marsden<localize|
      and >Thomas<nbsp>J.<nbsp>R.<nbsp>Hughes.
      <newblock><with|font-shape|italic|Mathematical Foundations of
      Elasticity>. <newblock>Dover civil and mechanical engineering,
      California Institute of Technology, Pasadena, Reprint of the 1983
      edition<localize| edition>, 1994.<newblock>

      <bibitem*|MN16a><label|bib-mallik_nonconforming_2016>Gouranga
      Mallik<localize| and >Neela Nataraj. <newblock>A Nonconforming Finite
      Element Approximation for the von Karman equations.
      <newblock><with|font-shape|italic|ESAIM: Mathematical Modelling and
      Numerical Analysis>, 50(2):433\U454, mar 2016. <newblock>Citecount:
      00000.<newblock>

      <bibitem*|MN16b><label|bib-mallik_conforming_2016>Gouranga
      Mallik<localize| and >Neela Nataraj. <newblock>Conforming finite
      element methods for the von K�rm�n equations.
      <newblock><with|font-shape|italic|Advances in Computational
      Mathematics>, 42(5):1031\U1054, oct 2016. <newblock>Citecount:
      00000.<newblock>

      <bibitem*|MP05><label|bib-muller_regularity_2005>Stefan
      M�ller<localize| and >Mohammad<nbsp>Reza Pakzad. <newblock>Regularity
      properties of isometric immersions.
      <newblock><with|font-shape|italic|Mathematische Zeitschrift>,
      251(2):313\U331, jul 2005. <newblock>Citecount: 00044.<newblock>

      <bibitem*|Orn62><label|bib-ornstein_noninequality_1962>Donald Ornstein.
      <newblock>A non-inequality for differential operators in the
      $l<math|<wide|<text|1>|^>>$ norm. <newblock><with|font-shape|italic|Archive
      for Rational Mechanics and Analysis>, 11(1):40\U49, jan 1962.<newblock>

      <bibitem*|Ort04><label|bib-ortner_gamma_2004>Christoph Ortner.
      <newblock>$<math|>Gamma$-Limits of Galerkin Discretizations with
      Quadrature. <newblock><localize|Technical Report> 04/26, Oxford
      University Computing Laboratory, Numerical Analysis Group, dec
      2004.<newblock>

      <bibitem*|�W10><label|bib-olgaard_optimizations_2010>Kristian<nbsp>B.<nbsp>�lgaard<localize|
      and >Garth<nbsp>N.<nbsp>Wells. <newblock>Optimizations for Quadrature
      Representations of Finite Element Tensors Through Automated Code
      Generation. <newblock><with|font-shape|italic|ACM Trans. Math. Softw.>,
      37(1):8\U1, jan 2010.<newblock>

      <bibitem*|P15><label|bib-paroni_variational_2015>Roberto
      Paroni<localize| and >Paolo Podio-Guidugli. <newblock>On variational
      dimension reduction in structure mechanics.
      <newblock><with|font-shape|italic|Journal of Elasticity>, 118(1):1\U13,
      jan 2015. <newblock>Citecount: 00005.<newblock>

      <bibitem*|Pak04><label|bib-pakzad_sobolev_2004>Mohammad<nbsp>Reza
      Pakzad. <newblock>On the Sobolev space of isometric immersions.
      <newblock><with|font-shape|italic|Journal of Differential Geometry>,
      66(1):47\U69, jan 2004.<newblock>

      <bibitem*|Pra01><label|bib-prathap_finite_2001>Gangan Prathap.
      <newblock>Finite element analysis as computation. <newblock>Citecount:
      00012, 2001.<newblock>

      <bibitem*|PT07><label|bib-paroni_justification_2007>Roberto Paroni,
      Paolo Podio-Guidugli<localize|, and >Giuseppe Tomassetti. <newblock>A
      justification of the Reissner<textendash|Mindlin> plate theory through
      variational convergence. <newblock><with|font-shape|italic|Analysis and
      Applications>, 05(02):165\U182, apr 2007.<newblock>

      <bibitem*|PT17><label|bib-paroni_linear_2017>Roberto Paroni<localize|
      and >Giuseppe Tomassetti. <newblock>Linear models for thin plates of
      polymer gels. <newblock><with|font-shape|italic|Mathematics and
      Mechanics of Solids>, mar 2017.<newblock>

      <bibitem*|PW60><label|bib-payne_optimal_1960>L.<nbsp>E.<nbsp>Payne<localize|
      and >H.<nbsp>F.<nbsp>Weinberger. <newblock>An optimal Poincar�
      inequality for convex domains. <newblock><with|font-shape|italic|Archive
      for Rational Mechanics and Analysis>, 5(1):286\U292, jan
      1960.<newblock>

      <bibitem*|Qua09><label|bib-quarteroni_numerical_2009>Alfio Quarteroni.
      <newblock><with|font-shape|italic|Numerical Models for Differential
      Problems>. <newblock><localize|Number><nbsp>8<localize| in >Modeling,
      Simulation and Applications. Springer, 1<localize| edition>,
      2009.<newblock>

      <bibitem*|Qua12><label|bib-quaglino_membrane_2012>Alessio Quaglino.
      <newblock><with|font-shape|italic|Membrane Locking in Discrete Shell
      Theories>. <newblock>Doctoral dissertation, Georg-August-Universit�t
      G�ttingen, G�ttingen, may 2012.<newblock>

      <bibitem*|Sch07a><label|bib-schmidt_minimal_2007>Bernd Schmidt.
      <newblock>Minimal energy configurations of strained multi-layers.
      <newblock><with|font-shape|italic|Calculus of Variations and Partial
      Differential Equations>, 30(4):477\U497, dec 2007.<newblock>

      <bibitem*|Sch07b><label|bib-schmidt_plate_2007>Bernd Schmidt.
      <newblock>Plate theory for stressed heterogeneous multilayers of finite
      bending energy. <newblock><with|font-shape|italic|Journal de
      Math�matiques Pures et Appliqu�es>, 88(1):107\U122, jul 2007.<newblock>

      <bibitem*|Sch09><label|bib-schmidt_derivation_2009>Bernd Schmidt.
      <newblock>On the derivation of linear elasticity from atomistic models.
      <newblock><with|font-shape|italic|Networks and heterogeneous media>,
      4(4):789\U812, dec 2009.<newblock>

      <bibitem*|Sol06><label|bib-solin_partial_2006>Pavel Solin.
      <newblock><with|font-shape|italic|Partial Differential Equations and
      the Finite Element Method>. <newblock>Pure and applied Mathematics.
      John Wiley & Sons, 2006.<newblock>

      <bibitem*|TM05><label|bib-temam_mathematical_2005>Roger Temam<localize|
      and >Alain Miranville. <newblock><with|font-shape|italic|Mathematical
      Modeling in Continuum Mechanics>. <newblock>Cambridge University Press,
      2<localize| edition>, 2005.<newblock>

      <bibitem*|Ves12><label|bib-vestner_effective_2012>Matthias Vestner.
      <newblock><with|font-shape|italic|Effective Theories for Internally
      Stressed Bodies Derived from Nonlinear Elasticity by
      $<math|>Gamma$-Convergence>. <newblock>Diplomarbeit, Technische
      Universit�t M�nchen, Munich, dec 2012.<newblock>
    </bib-list>
  </bibliography>
</body>

<\initial>
  <\collection>
    <associate|font|stix>
    <associate|font-base-size|11>
    <associate|global-author|Miguel de Benito Delgado>
    <associate|global-subject|Effective theories for multilayered plates.
    Ph.D. Thesis>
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