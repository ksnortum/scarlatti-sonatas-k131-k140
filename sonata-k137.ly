%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.24"
\include "globals.ily"

\header { 
  title = "Sonata in D major"
  opus = "K.137"
  source = "https://s9.imslp.org/files/imglnks/usimg/1/14/IMSLP626919-PMLP470283-Sonata_K._137_(as_L._315).pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.25 . 0) (0.25 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeB = \shape #'((0 . 0) (0 . 0) (0 . 1.5) (0 . -2)) \etc
slurShapeC = \shape #'((0 . 1) (0 . 1) (0 . 1) (0 . -1)) \etc
slurShapeD = \shape #'(
                        ((0 . 0) (0 . 0) (-0.25 . 0) (-0.25 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeE = \shape #'((0.25 . 0) (0.25 . 0) (0 . 0) (0 . 0)) \etc
slurShapeF = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.5 . 0) (0.5 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeG = \shape #'((0 . 0) (0 . 0) (0 . 1) (0 . -1)) \etc
slurShapeH = \shape #'((0 . 0) (0 . 0) (0 . 1.5) (0 . -1)) \etc
slurShapeI = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0.25) (0 . 0.25) (0 . 0) (0 . 0))
                      ) \etc
slurShapeJ = \shape #'((0 . -0.3) (0 . -0.35) (0 . -0.35) (0 . -0.2)) Slur
slurShapeK = \shape #'((0 . -0.2) (0 . -0.35) (0 . -0.4) (0 . -0.4)) Slur

%
% Music
%

global = {
  \time 6/8
  \key d \major
}

rightHandUpper = \relative { 
  \repeat volta 2 {
    r8 a''( fs  d a fs |
    d8) r r  r4 r8 |
    r8 d''( cs)~ \voiceOne cs cs( b)~ |
    b8 b( a) \oneVoice g(\prall fs e |
    \voiceOne fs8) b( a)~  a a( g)~ |
    g8 g( fs) \oneVoice e(\prall d cs |
    d8) d'( cs)~ \voiceOne cs cs( b)~ |
    b8 b( a) \oneVoice g(\prall fs e |
    
    \barNumberCheck 9
    \voiceOne fs8) b( a)~  a a( g)~ |
    g8 g( fs) \oneVoice e-\slurShapeA (\prall d cs |
    d4.) \voiceOne e( |
    d4.) e( |
    d4.) e( |
    \oneVoice <fs, d'>4.) b'8( a <cs, e>) |
    \appoggiatura { q8 } <d fs>4. b'8( a <cs, e>) |
    \appoggiatura { q8 } <d fs>4. b'8( a <cs, e>) |
    
    \barNumberCheck 17
    \appoggiatura { q8 } <d fs>4. \voiceOne d'4. |
    cs4. b |
    a4. fs-\slurShapeC ( |
    e4. d4.*2/3 \hideNoteHead b8) |
    cs8( fs e~  e b' a) |
    \oneVoice a,8( gs a  b cs d |
    \voiceOne cs8 fs e~  e b' a) |
    \oneVoice a,8( gs a  b c d) |
    
    \barNumberCheck 25
    \voiceOne c8( c' b)~  b b( a)~ |
    \oneVoice <a, a'>8 gs'( a  b c d) |
    \voiceOne c,8( c' b)~  b b( a)~ |
    \oneVoice <a, a'>8 gs'( a  b c d |
    \tag layout { c4.)~\prallprall } \tag midi { c)~\prall } c4 b16( a |
    \tag layout { b4.)~\prallprall ^\trillNatural } \tag midi { b)~\prall }
      b4 a16( gs |
    \tag layout { a4.)~\prallprall } \tag midi { a)~\prall } a4 gs16( fs |
    gs8 e) e-.  e( a e) |
    
    \barNumberCheck 33
    e8( b' e,)  e( cs' e,) |
    e8( d' e,)  e( cs' e,) |
    e8( b' e,)  e( cs' a |
    fs8 d' cs)  b(\prall a gs |
    a8 e) e-.  e( b' e,) |
    e8( cs' e,)  e( d' e,) |
    e8( cs' e,)  e( b' e,) |
    e8( cs' e,)  e( d' e,) |
    
    \barNumberCheck 41
    e8( cs' e,)  e( b' e,) |
    e8( cs' b)  \osp #'(0 . 2.5) b(\prall a gs |
    fs8 e d  cs d b |
    a4.) fs'8( e <gs, b>) |
    \appoggiatura { q8 } <a cs>4.  fs'8( e <gs, b>) |
    \appoggiatura { q8 } <a cs>4.  fs'8( e <gs, b> |
    <a cs>8 e' d)  d(\prall cs) <b gs'>( |
    \voiceOne a'4.)~ a4 gs8-. |
    
    \barNumberCheck 49
    \oneVoice <cs, a'>8( <b gs'> <cs a'>  <d b'> <cs a'> <b gs'> |
    <cs a'>8 <b gs'> <cs a'>  <d b'> <cs a'> <b gs'> |
    \override Parentheses.font-size = #-2
    <\parenthesize cs a'>8)-\slurShapeE ( e cs  a e cs |
    a4.) r4 r8 |
  }
  \repeat volta 2 {
    r8 b''( a \voiceOne cs, b' a)~ |
    a8 a( g!)~  g g( fs~ |
    fs8 g fs)~  fs fs-\slurShapeF ( e |
    d8 g fs~  \oneVoice fs g fs~ |
    
    \barNumberCheck 57
    fs8 g fs~  fs g fs |
    b,8 cs d  e16 d cs8-.) b-. |
    cs4. \voiceOne r8 fs4~ |
    fs4. r8 fs4~ |
    fs4. \oneVoice r8 g( fs |
    \override Score.GraceSpacing.spacing-increment = 0
    \grace { e8 } ds4 e8)  r8 g( fs |
    \grace { e8 } ds4 e8)  r8 g-\slurShapeG ( fs |
    \grace { e8 } ds4 e8  fs g a |
    
    \barNumberCheck 65
    \tag layout { g4.-\insideSlur \prallprall } \tag midi { g\prall } e) |
    \tag layout { c'4.\prallprall a\prallprall }
      \tag midi { c\prall a\prall } |
    \tag layout { fs4.\prallprall } \tag midi { fs\prall } d\( |
    \revert Score.GraceSpacing.spacing-increment
    b'4. \grace { e,16( } \afterGrace 15/16 e4.)\trill { d16 e } |
    fs4.\) b-\slurShapeH \( |
    \grace { e,16( } \afterGrace 15/16 e4.)\trill { d16 e } fs4.\) |
    b4.\( \grace { e,16( } \afterGrace 15/16 e4.)\trill { d16 e } |
    fs8 g a  b\) \osp #'(0 . 1) e,(\prall d |
    
    \barNumberCheck 73
    cs8 a' e  cs a e |
    cs8 a' e  cs a a |
    \tag layout { a4.)\prallprall } \tag midi { a)\prall } r4 r8\fermata |
    r8 a''( g)~  g g( f~ |
    f8 e d) \acciaccatura { e } d( cs d |
    e8) a( g)~  g g( f~ |
    f8 e d) \acciaccatura { e } d( cs d |
    e8 a g) \acciaccatura { a } g( f e) |
    
    \barNumberCheck 81
    \voiceOne f8( d' c)~  \oneVoice c c( bf)~ |
    bf bf( a) \acciaccatura { a } g( f e) |
    \voiceOne f8( d' c)~  \oneVoice c c( bf)~ |
    bf bf( a) \acciaccatura { a } g( f e |
    f4.) \tag layout { bf(\prallprall ^\trillNatural }
      \tag midi { bf(\prall } |
    e,4.) \tag layout { a(\prallprall ^\trillFlat } \tag midi { a(\prall } |
    d,4.) \tag layout { g(\prallprall } \tag midi { g(\prall } |
    \stemDown cs,!8 a-.) a-.  a( d a) |
    
    \barNumberCheck 89
    a8( e' a,)  a( fs' a,) |
    a8( g' a,)  a( fs' a,) |
    a8( e' a,)  \osp #'(-1.5 . 0) a( fs' d |
    b8 g' fs)  \tag layout { e(\prallprall } \tag midi { e8\prall } d) cs-. |
    d8( a) a-.  a( e' a,) |
    a8( fs' a,)  a( g' a,) |
    a8( fs' a,)  a( e' a,) |
    a8( fs' a,)  a( g' a,) |
    
    \barNumberCheck 97
    a8-. \osp #'(-0.5 . 0) fs'( g  a d, cs |
    b8 g' fs  e d cs |
    d4.) b'8( a <cs, e>) |
    \appoggiatura { q8 } <d fs>4.  b'8( a <cs, e>) |
    \appoggiatura { q8 } <d fs>4.  b'8( a <cs, e> |
    <d fs>8 a' g) s4 \voiceOne cs8-. |
    d4.~ d4 cs8-. |
    d8-. s4 s cs,8-. |
    
    \barNumberCheck 105
    d4.~ d4 cs8-. |
    \oneVoice <fs, d'>( <e cs'> <fs d'>  <g e'> <fs d'> <e cs'> |
    <fs d'> <e cs'> <fs d'>  <g e'> <fs d'> <e cs'> |
    \osp #'(0 . -2) <\parenthesize fs d'>8)( a fs \clef bass d a fs |
    \tag layout { d4.->)\prallprall } \tag midi { d->)\prall } r4 r8 |
  }
}

rightHandLower = \relative {
  \repeat volta 2 {
    s2.*2 |
    s4. \voiceFour d'' |
    b4. s |
    a4. a |
    b4. s |
    s4. d |
    b4. s |
    
    \barNumberCheck 9
    a4. a |
    b4. s |
    s4. g8( a e |
    fs8) r r  g8( a e |
    fs8) r r  g8( a e |
    \oneVoice \hideNoteHead fs4.) s |
    s2.*2 |
    
    \barNumberCheck 17
    s4. \voiceFour fs'8( e fs |
    e8 d e)  d( cs d |
    cs8 b cs)  d( cs d |
    cs8 b cs  b a b) |
    cs4.( b) |
    s2. |
    cs4.( b) |
    s2. |
    
    \barNumberCheck 25
    c4.( b |
    \hideNoteHead a8) s4 s4. |
    c4.( b |
    \hideNoteHead a8) s4 s4. |
    s2.*4 |
    
    \barNumberCheck 33
    s2.*8 |
    
    \barNumberCheck 41
    s2.*6 |
    s4. s4 \hideNoteHead b8( |
    cs8 e d)  d(\prall cs) b-. |
    
    \barNumberCheck 49
    s2.*4 |
  }
  \repeat volta 2 {
    s4. cs |
    d4. g, |
    fs4. as |
    b4. s4. |
    
    \barNumberCheck 57
    s2.*2 |
    s4. r8 d8( b |
    \tag layout { cs4.)\prallprall } \tag midi { cs)\prall } r8 d( b |
    \tag layout { cs4.)\prallprall } \tag midi { cs)\prall } s4. |
    s2.*3 |
    
    \barNumberCheck 65
    s2.*16 |
    
    \barNumberCheck 81
    f4. s |
    s2. |
    f4. s |
    s2.*5 |
    
    \barNumberCheck 89
    s2.*8 |
    
    \barNumberCheck 97
    s2.*5 |
    s4. \oneVoice \acciaccatura { a8 } g( fs) \voiceFour e-. |
    fs8( a g) \acciaccatura { \once \slurUp \slurShapeJ a } g( fs) e-. |
    fs8 \oneVoice \stemDown a,( g) \acciaccatura { a } \voiceFour g( fs) e-. |
    
    \barNumberCheck 105
    fs8( a g) \acciaccatura { \once \slurUp \slurShapeK a } g( fs) e-. |
    s2.*4 |
  }
}

rightHand = {
  \global
  \mergeDifferentlyDottedOn
  <<
    \new Voice \rightHandUpper
    \new Voice \rightHandLower
  >>
}

leftHand = \relative {
  \global
  \clef bass
  \override Parentheses.font-size = #0
  \repeat volta 2 {
    \parenthesize d8 r r  r4 r8 |
    r8 a'( fs  d a fs |
    d4.) <fs' a>( |
    <g b>4. <a cs> |
    d4.) <fs, d'>( |
    <g d'>4. a |
    <d, d'>4.) <fs a>( |
    <g b>4. <a cs> |
    
    \barNumberCheck 9
    d4.) <fs, d'>( |
    <g d'>4. <a cs>) |
    d8( fs d) <a cs>4.( |
    d8 fs d) <a cs>4.( |
    d8 fs d) a4. |
    d,8( d' fs) a,,4. |
    d8( d' fs) a,,4. |
    d8( d' fs) \osp #'(2.5 . 0) a,,4.( |
    
    \barNumberCheck 17
    d4.) d'-\slurShapeB ( |
    a4. e |
    a4. d |
    e4. e,) |
    <a cs>4._( <gs b> |
    <fs a>4. e) |
    <a cs>4._( <gs b> |
    <fs a>4. e) |
    
    \barNumberCheck 25
    <a c>4._( <g! b> |
    <f a>4. <d a' b>) |
    <a' c>4._( <g! b> |
    <f a>4. <d a' b>) |
    \clef treble a''8-\slurShapeD ( c a  d, f d |
    g8 b g  c, e c |
    fs8 a fs  b, d b |
    e8 gs e  a cs,! a |
    
    \barNumberCheck 33
    \clef bass e' gs, e  a cs, a |
    e'8 gs e  a cs a |
    \clef treble e'8 gs e a4.) |
    <d, a'>4.( <e a b>) |
    a,8( cs a  e' gs e |
    a8 cs, a \clef bass e' gs, e |
    a8 cs, a  e' gs e |
    a8 cs a \clef treble e' gs e |
    
    \barNumberCheck 41
    a8 cs, a  e'\clef bass gs, e |
    a4.) <cs, a'>( |
    <d a' b>4. <e a b>) |
    a,8( a' cs)  d,,4( e8) |
    a8( a' cs)  d,,4( e8) |
    a8( a' cs)  d,,4_( e8 |
    a4 d8 e4 e,8) |
    a'4( d,8 e4) e,8 |
    
    \barNumberCheck 49
    a'4( fs8 d4 e8 |
    a4 fs8 d4 e8 |
    a,4.) r4 r8 |
    a,4.-> r4 r8 |
  }
  \repeat volta 2 {
    <a'' d e>4. <g! d' e> |
    <fs a d>4. <e g a cs> |
    <d a' d>4. <cs' e fs>( |
    <b d fs>4.) \clef treble <a'! cs>( |
    
    \barNumberCheck 57
    <g b>4. <fs as> |
    g4 fs8 e4.) |
    fs8_( as fs  b d, b |
    fs'8 as fs  b d, b |
    fs'8 as fs  b, fs' b |
    c,8 e a  b, e b' |
    c,8 e a  b, e b' |
    c,8 e a  b, e b' |
    
    \barNumberCheck 65
    e,8 g e  c e c |
    \clef bass a8 c a  fs a fs |
    d8 fs d  b d b |
    g8)( g' b)  a,( a' cs!) |
    d,8( d' fs)  g,,( g' b) |
    a,8( a' cs)  d,( d' fs) |
    g,,( g' b)  a,( a' cs |
    d4. g, |
    
    \barNumberCheck 73
    a2.) |
    a,2.( |
    a,4.) r4 r8\fermata |
    <a'' d e>4. <a d e g> |
    <bf d e f>4. <bf d e> |
    <a d e>4. <a d e g> |
    <bf d e f>4. <bf d e> |
    <a d e>4. <cs g' a> |
    
    \barNumberCheck 81
    <d, d'>4. \clef treble <f' a c> |
    <d g bf>4. <a cs! d e g> |
    \clef bass <d, d'>4. \clef treble <f' a c> |
    <d g bf>4. <a cs! d e g> |
    d8( f d  g \clef bass bf, g |
    c8 e c  f a, f |
    bf8 d bf  e g, e |
    a8 cs! a  d fs,! d |
    
    \barNumberCheck 89
    a'8 cs, a  d fs d |
    a'8 cs a  d fs, d |
    a'8 cs, a d4.) |
    <g d' e>4. <a d e> |
    d8-\slurShapeI ( fs d  a cs a |
    d8 fs, d  a' cs, a |
    d8 fs d  a' cs a |
    d8 fs, d  a' cs, a |
    
    \barNumberCheck 97
    d4.) <fs d'> |
    <g d' e>4. <a d e> |
    d,8( d' fs)  g,,4( a8) |
    d8( d' fs)  g,,4( a8) |
    d8( d' fs)  g,,4( a8 |
    d4 g8 a4) a,8-. |
    d4( g8 a4) a,8-. |
    d4( g8 a4) a,8-. |
    
    \barNumberCheck 105
    d4( g8 a4) a,8-. |
    \osp #'(-2 . 0) d4_( b8 g4 a8 |
    d4 b8 g4 a8 |
    d,4.) r4 r8 |
    d4.-> r4 r8 |
  }
}

dynamics = {
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s2.\f |
    s2.*3 |
    s8 s4\p s4. |
    s2. |
    s8\f s4 s4. |
    s2. |
    
    \barNumberCheck 9
    s8\p s4 s4. |
    s2. |
    s2.\cresc |
    s2.*2 |
    s2.-\tweak Y-offset #-1 -\tweak extra-offset #'(0 . -1) \f |
    s2.*2 |
    
    \barNumberCheck 17
    s4. s-\tweak Y-offset #-5 \p |
    s2.*3 |
    s4.\< s4\f\> s8\! |
    s2.\p |
    s4.\< s4\f\> s8\! |
    s2.\p |
    
    \barNumberCheck 25
    s4.\< s4 s8\! |
    s2.\f |
    s2.\p |
    s2. |
    s2.\p |
    s2.*2 |
    s4. s\cresc |
    
    \barNumberCheck 33
    s2.*2 |
    s4. s\f |
    s2. |
    s4.\> s\p |
    s2. |
    s4. s-\tweak Y-offset #1 \cresc |
    s2. |
    
    \barNumberCheck 41
    s2. |
    s4. s\f |
    s2. |
    s4. s\p |
    s2.\cresc 
    s2. |
    s4. s4 s8\f |
    s2. |
    
    \barNumberCheck 49
    s8\p s4\cresc s4. |
    s2. |
    s2.\f |
    s2. |
  }
  \repeat volta 2 {
    s2.\p |
    s2.*2 |
    s4. s8 s4\< |
    
    \barNumberCheck 57
    s4.\! s4\> s8\! |
    s2. |
    s4. s\cresc |
    s2.*5 |
    
    \barNumberCheck 65
    s2.\mf |
    s2.\f |
    s2.*6 |
    
    \barNumberCheck 73
    s2.*3 |
    s2.\p |
    s2.*3 |
    s4. s4\< s8\! |
    
    \barNumberCheck 81
    s2.\mf |
    s2.*3 |
    s4. s\f |
    s2.*2 |
    s4.\> s\p |
    
    \barNumberCheck 89
    s2.-\tweak Y-offset #-1 \cresc |
    s2. |
    s4. s-\tweak Y-offset #-2 \f |
    s2. |
    s4.\> s\p |
    s2.-\tweak Y-offset #-0.5 \cresc |
    s2.*2 |
    
    \barNumberCheck 97
    s4. s\f |
    s2. |
    s4.\> s\p |
    s2.-\tweak Y-offset #2 \cresc |
    s2. |
    s4. s4 s8-\tweak Y-offset #0.5 \f |
    s2. |
    s8 s\p s\cresc s4. |
    
    \barNumberCheck 105
    s2.*3 |
    s2.\f |
    s2. |
  }
}

pedal = {
  \repeat volta 2 {
    s2.\sd |
    s2. |
    s2.\su |
    s2.*5 |
    
    \barNumberCheck 9
    s2.*5 |
    s4.\sd s\su |
    s4.\sd s\su |
    s4.\sd s\su |
    
    \barNumberCheck 17
    s2.*8 |
    
    \barNumberCheck 25
    s2.*7 |
    s4. s\sd |
    
    \barNumberCheck 33
    \tag layout { s4.\sd s\sd } \tag midi { s\sud s\sud } |
    \tag layout { s4.\sd s\sd } \tag midi { s\sud s\sud } |
    \tag layout { s4.\sd s\sd } \tag midi { s\sud s\sud } |
    s2.\su |
    s4. s\sd |
    \tag layout { s4.\sd s\sd } \tag midi { s\sud s\sud } |
    \tag layout { s4.\sd s\sd } \tag midi { s\sud s\sud } |
    \tag layout { s4.\sd s\sd } \tag midi { s\sud s\sud } |
    
    \barNumberCheck 41
    \tag layout { s4.\sd s\sd } \tag midi { s\sud s\sud } |
    s2.\su |
    s2. |
    s4.\sd s\su |
    s4.\sd s\su |
    s4.\sd s\su |
    s2.*2 |
    
    \barNumberCheck 49
    s2.*4 |
  }
  \repeat volta 2 {
    s2.*4 |
    
    \barNumberCheck 57
    s2.*8 |
    
    \barNumberCheck 65
    s4.\sd \tag layout { s\sd } \tag midi { s\sud } |
    \tag layout { s4.\sd s\sd } \tag midi { s\sud s\sud } |
    \tag layout { s4.\sd s\sd } \tag midi { s\sud s\sud } |
    \tag layout { s4.\sd s\sd } \tag midi { s\sud s\sud } |
    \tag layout { s4.\sd s\sd } \tag midi { s\sud s\sud } |
    \tag layout { s4.\sd s\sd } \tag midi { s\sud s\sud } |
    \tag layout { s4.\sd s\sd } \tag midi { s\sud s\sud } |
    s2.-\tweak Y-offset #2 \su |
    
    \barNumberCheck 73
    s2.-\tweak Y-offset #2 \sd |
    s2. |
    s2.-\tweak Y-offset #-1 \su |
    s2.*5 |
    
    \barNumberCheck 81
    s2.*4 |
    s4.\sd \tag layout { s\sd } \tag midi { s\sud } |
    \tag layout { s4.\sd s\sd } \tag midi { s\sud s\sud } |
    \tag layout { s4.\sd s\sd } \tag midi { s\sud s\sud } |
    \tag layout { s4.\sd s\sd } \tag midi { s\sud s\sud } |
    
    \barNumberCheck 89
    \tag layout { s4.\sd s\sd } \tag midi { s\sud s\sud } |
    \tag layout { s4.\sd s\sd } \tag midi { s\sud s\sud } |
    \tag layout { s4.\sd s\sd } \tag midi { s\sud s\sud } |
    s2.\su |
    s4.\sd \tag layout { s\sd } \tag midi { s\sud } |
    \tag layout { s4.\sd s\sd } \tag midi { s\sud s\sud } |
    \tag layout { s4.\sd s\sd } \tag midi { s\sud s\sud } |
    \tag layout { s4.\sd s\sd } \tag midi { s\sud s\sud } |
    
    \barNumberCheck 97
    s2.\su |
    s2. |
    s4.\sd s\su |
    s4.\sd s\su |
    s4.\sd s\su |
    s2.*3 |
    
    \barNumberCheck 105
    s2.*5 |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegro" 4. = 126
    s2.*48 |
    
    \barNumberCheck 49
    s2.*2 |
    \set Score.tempoHideNote = ##t
    \tempo 4. = 116 s4. \tempo 4. = 108 s |
    \tempo 4. = 100 s2. |
  }
  \repeat volta 2 {
    \tempo 4. = 126
    s2.*4 |
    
    \barNumberCheck 57
    s2.*16 |
    
    \barNumberCheck 73
    s2.*2 |
    s4. \tempo 4. = 60 s |
    \tempo 4. = 126 s2.*5 |
    
    \barNumberCheck 81
    s2.*24 |
    
    \barNumberCheck 105
    s2.*2 |
    \tag layout { s2.*3 | }
    \tag midi {
      \alternative {
        {
          s2. |
          \tempo 4. = 116 s4. \tempo 4. = 108 s |
          \tempo 4. = 100 s2. |
        }
        {
          s4. \tempo 4. = 112 s |
          \tempo 4. = 100 s4. \tempo 4. = 88 s |
          \tempo 4. = 72 s2. |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s2.*5 \break
  s2.*5 \break
  s2.*5 \break
  \grace { s8 } s2.*5 \break
  s2.*4 \break
  s2.*4 \pageBreak
  
  % page 2
  s2.*4 \break
  s2.*4 \break
  s2.*4 \break
  s2.*4 \break
  \grace { s8 } s2.*4 \break
  s2.*4 \pageBreak
  
  % page 3
  s2.*5 \break
  s2.*5 \break
  \grace { s8 } s2.*4 \break
  s2.*4 \break
  s2.*5 \break
  s2.*5 \pageBreak
  
  % page 4
  s2.*4 \break
  s2.*5 \break
  s2.*5 \break
  s2.*5 \break
  \grace { s8 } s2.*5 \break
}

\score {
  \keepWithTag layout  
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = 
      #'((basic-distance . 9)
         (padding . 1))
  } <<
    \new Staff = "upper" \rightHand
    \new Dynamics \dynamics
    \new Staff = "lower" \leftHand
    \new Dynamics \pedal
    \new Dynamics \tempi
    \new Devnull \forceBreaks
  >>
  \layout {}
}

\include "articulate.ly"

\score {
  \keepWithTag midi
  \articulate <<
    \new Staff = "upper" << \rightHand \dynamics \pedal \tempi >>
    \new Staff = "lower" << \leftHand \dynamics \pedal \tempi >>
  >>
  \midi {}
}
