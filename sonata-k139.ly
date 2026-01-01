%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.24"
\include "globals.ily"

\header { 
  title = "Sonata in C minor"
  opus = "K.139"
  source = "https://ks15.imslp.org/files/imglnks/usimg/3/37/IMSLP626921-PMLP471369-Sonata_K._139_(as_L._6).pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'((0 . 0) (0 . 0.5) (0 . 1) (0 . 1)) \etc
slurShapeB = \shape #'((-1 . 2) (0 . -1) (0 . 0) (0 . 0)) \etc
slurShapeC = \shape #'((-0.5 . 2) (0 . 2) (0 . -4) (0 . -1)) \etc
slurShapeD = \shape #'(
                        ((0 . -1) (0 . 1) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeE = \shape #'((0 . 0) (0 . 1) (0 . -1) (0 . -0.25)) \etc
slurShapeF = \shape #'((0 . 0) (0 . 2) (0 . -1) (0 . -0.5)) \etc
slurShapeG = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 2.5) (0 . 2.5) (0 . 2.5) (0 . 2.5))
                      ) \etc
slurShapeH = \shape #'(
                        ((0 . 0) (0 . -0.5) (0 . 1.5) (0 . 0))
                        ((0 . -2) (0 . -2) (0 . -2) (0 . -2))
                      ) \etc
slurShapeI = \shape #'((0 . 1.75) (0 . 1) (0 . 0) (0 . 0.15)) \etc
slurShapeJ = \shape #'((0 . 0) (0 . -0.5) (0 . -0.5) (0 . 0.5)) \etc
slurShapeK = \shape #'((0.5 . 0) (0.5 . 0) (0 . 0) (0 . 0)) \etc
slurShapeL = \shape #'(
                        ((-0.5 . -0.5) (-0.5 . -0.5) (0 . 0) (0 . 0))
                        ((0.25 . -0.25) (0 . 0) (0 . -1) (0 . -1.5))
                      ) \etc
slurShapeM = \shape #'((0 . -0.25) (0 . 0) (0 . 0) (0 . 0)) \etc
slurShapeN = \shape #'(
                        ((-0.5 . -0.5) (-0.5 . -0.5) (0 . 0) (0 . 0))
                        ((0 . -0.25) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc

%
% Music
%

global = {
  \time 2/2
  \key c \minor
}

rightHandUpper = \relative { 
  \repeat volta 2 {
    c''8( d ef f  g c, af' c |
    b2.) af!4->( |
    g4 f ef d |
    ef8 d c b  c g af!4->)( |
    g4 f ef d |
    ef8 d c b  c g af) \voiceOne f'\noBeam-\slurShapeB (~ |
    f8 g4 c f ef8 |
    \oneVoice d8  c b a  g d' ef g,) |
    
    \barNumberCheck 9
    \voiceOne ef'8( d4 c b8 c4) |
    s2. \oneVoice f,4( |
    ef8 b c af!  g4) f'( |
    ef8 b c af  g4) f'( |
    ef8 d c b  c4) \clef bass d4( |
    bf!8 fs g ef  d4) c'(
    bf8 fs g ef  d4) c'(
    bf8 g a) \osp #'(-1 . 0) g'(  fs a d, c |
    
    \barNumberCheck 17
    bf8 g a) g'(  fs a d, c |
    bf8 g a) g'(  fs a d, c |
    bf4) g( c ef |
    d) \clef treble fs(  g8 a bf c |
    d8 c bf a  g ef' d c |
    bf8 a g fs  g) d'( ef c |
    d8 g) \appoggiatura { g16^> } fs4.\prall d8( ef c |
    d8 bf') \appoggiatura { bf16^> } a4.\prall d,8( ef c |
    
    \barNumberCheck 25
    d8 d') \appoggiatura { d16^> } c4.(\prall bf8 a g) |
    g4( fs-.)\prall r8 d,( ef c |
    d8 g) \appoggiatura { g16^> } fs4.\prall d8-\slurShapeE ( ef c |
    d8 bf') \appoggiatura { bf16^> } a4.\prall d,8-\slurShapeF ( ef c |
    d8 d') \appoggiatura { d16^> } c4.(\prall bf8 a g) |
    g4^>( fs-.)\prall g-.\prall a-.\prall |
    bf4-.\prall b-.\prall c-.\prall d-.\prall |
    ef4-.\prall e-.\prall fs-.\prall g8( a |
    
    \barNumberCheck 33
    \override Parentheses.font-size = #-2
    bf8 g a fs <g, \parenthesize g'>4-.) a-.\prall |
    bf4-.\prall b-.\prall c-.\prall d-.\prall |
    ef4-.\prall e-.\prall fs-.\prall g8( a |
    bf8 g a fs  g ef! f d |
    \voiceOne g4 r r2 |
    d4 c bf r |
    g4 r fs g |
    \oneVoice bf,8 g a fs  g4-.) r |
  }
  \repeat volta 2 {
    \barNumberCheck 41
    R1 |
    g'8( a b c  d g, d' f |
    ef2 d)\prall |
    c8-\slurShapeG ( d ef f  g c, g' bf |
    af!8 g f ef  d c bf af |
    g2.) ef'4( |
    af,4 d f af, |
    g4-.) bf2( ef4 |
    
    \barNumberCheck 49
    af,4 d f af, |
    g4-.) g( fs'-> g~ |
    g8 f! ef d  d c b c) |
    \osp #'(1 . 0) af4.(\trill g16 af f'2) |
    \osp #'(1 . 0) af,4.(\trill g16 af f'2)~ |
    \voiceOne f2. s4 |
    g2 g |
    g2 g |
    
    \barNumberCheck 57
    g2 g |
    g1~ |
    g4 gs( a as |
    b2) a |
    a2 a |
    a2 a |
    a2 \oneVoice b(~ |
    b8 a g fs  fs e ds e) |
    
    \barNumberCheck 65
    \appoggiatura { d!16 } c4-\slurShapeI \(\trill b8 c  gs'4( a)\)~ |
    a8 g!( f e  e d cs d) |
    \appoggiatura { c!16 } bf!4-\slurShapeJ \(\trill a8 bf  fs'4( g)\)~ |
    g8 f( e d  c bf a bf)-\slurShapeK ( |
    % Grace note duration is to avoid a warning from articulate.ly
    a2)\trill \grace { g16*1/2( a } f'2)~ |
    f8 ef( df c  bf af! g f |
    e2)\prall f4-.\prall g-.\prall |
    af4-.\prall a-.\prall bf-.\prall b8( c) |
    
    \barNumberCheck 73
    e,2\prall f4-.\prall g-.\prall |
    af4-.\prall a-.\prall bf-.\prall b8( c) |
    e,2\prall f4-.\prall g-.\prall |
    af4-.\prall a-.\prall bf-.\prall b-.\prall |
    c8( g e g  c,4) bf'!( |
    af8 e f df  c4) bf'( |
    af8 e f df  c4) bf'( |
    af8 g f e  f4) af( |
    
    \barNumberCheck 81
    g8 d! ef! c  bf4) af'( |
    g8 d ef b  c4) f( |
    ef8 b c af  g4) f'( |
    ef8 b c af  g4) f'( |
    ef8 c f) c'(  b d g, f |
    ef8 c f) c'(  b d g, f |
    ef8 c f) c'(  b d g, f |
    ef4) c( f af |
    
    \barNumberCheck 89
    g8 a b c  d f ef d |
    c8 af' g f  ef d c b |
    c8)\noBeam g( af f  g c) \appoggiatura { c16^> } b4\prall |
    r8 g( af f  g ef') \appoggiatura { ef16^> } d4\prall |
    r8 g,( af f  g g') \appoggiatura { g16^> } f4-\slurShapeM (~\prall |
    f8 ef d c)  c4->( b-.)\prall |
    c8-. g'( af f  g ef) \appoggiatura { ef16^> } d4\prall |
    r8 g( af f  g c,) \appoggiatura { c16^> } b4\prall |
    
    \barNumberCheck 97
    r8 g'( af f  g) af,( g f) |
    f8( ef d c  g' f ef d |
    c4-.) d-.\prall ef-.\prall e-.\prall |
    f4-.\prall g-.\prall af-.\prall a-.\prall |
    b4-.\prall c8( d  ef c d b |
    c4-.) d-.\prall ef-.\prall e-.\prall |
    f4-.\prall g-.\prall af-.\prall a-.\prall |
    b4-.\prall c8( d ef, c' d, b' |
    
    \barNumberCheck 105
    c8 af bf! g  af f g ef |
    g8 f ef d  ef c d b |
    c8 af bf! g  af f g ef |
    g8 f ef d  ef c d b |
    c1) |
  }
}

rightHandLower = \relative {
  \repeat volta 2 {
    s1*6 |
    s2 \voiceFour f'4 g |
    s1 |
    
    \barNumberCheck 9
    af!4( g f4. ef8 |
    \oneVoice d8 c b a  g4) s |
    s1*6 |
    
    \barNumberCheck 17
    s1*16 |
    
    \barNumberCheck 33
    s1*4 |
    \voiceFour ef''8 c d bf  d c bf a |
    bf8 g a fs  g ef f d |
    ef8 c d bf  d c bf a |
    s1 |
  }
  \repeat volta 2 {
    \barNumberCheck 41
    s1*8 |
    
    \barNumberCheck 49
    s1*5 |
    g'1*3/4 \voiceOne e'4-\slurShapeH _(_~ |
    \voiceFour e4 d cs d |
    cs2) \osp #'(0 . 1) d4(\parenthesize -\insideSlur \prall _\trillNatural
      cs8 d |
    
    \barNumberCheck 57
    cs2) d4-\slurShapeA (\parenthesize -\insideSlur \prall cs8 d |
    cs2. ds4 |
    e1~ |
    e4 ds) e(\parenthesize -\insideSlur \prall _\trillSharp ds8 e |
    ds2) \osp #'(0 . 1) e4(\parenthesize -\insideSlur \prall ds8 e |
    ds2) \osp #'(0 . 1) e4(\parenthesize -\insideSlur \prall ds8 e |
    ds2) s |
    s1 |
    
    \barNumberCheck 65
    s1*8 |
    
    \barNumberCheck 73
    s1*2 |
    c,4 s2. |
    s1*5 |
    
    \barNumberCheck 81
    s1*24 |
    
    \barNumberCheck 105
    s1*5 |
  }
}

rightHand = {
  \global
  <<
    \new Voice \rightHandUpper
    \new Voice \rightHandLower
  >>
}

leftHandUpper = \relative {
  \repeat volta 2 {
    s1*6 |
    \voiceThree b4-\slurShapeC ( c s \staffUp \hideNoteHead g) |
    s1 |
    
    \barNumberCheck 9
    s1*16 |
    
    \barNumberCheck 25
    s1*7 |
    \clef treble \staffDown g'2 s |
    
    \barNumberCheck 33
    s1*2 |
    g2 s |
    s1*5 |
  }
  \repeat volta 2 {
    \barNumberCheck 41
    s1*8 |
    
    \barNumberCheck 49
    s1*5 |
    s2 \clef bass \oneVoice \shiftOff e2(~ |
    e4 f \voiceThree g2) |
    s1 |
    
    \barNumberCheck 57
    s1*8 |
    
    \barNumberCheck 65
    s1*7 |
    c,2 r |
    
    \barNumberCheck 73
    s1*16 |
    
    \barNumberCheck 89
    s1* 2 |
    s2 d |
    c2 d |
    c2 d |
    c2 s |
    s2 d |
    c2 d |
    
    \barNumberCheck 97
    c2 d |
    s1*2 |
    s2 c |
    s1*2 |
    s2 \clef treble c' |
    s1 |
    
    \barNumberCheck 105
    s2 c |
    s1 |
    s2 \clef bass c, |
    s1*2 |
  }
}

leftHandLower = \relative {
  \repeat volta 2 {
    R1 |
    \clef treble \osp #'(0 . 0.5) g'8_( a b c  d g, d' f |
    ef8 c d b  c f, g g, |
    c2.) f8_( d |
    ef d c b \clef bass c f, g g, |
    c,2.) \voiceTwo \osp #'(-2.5 . 0) f'4^>(~ |
    f4 ef d c |
    \oneVoice g2.) c'4( |
    
    \barNumberCheck 9
    f4 ef d c) |
    g,2-> \clef treble r8 f'''( d b |
    c2) r8 f( d b |
    c2) r8 f( d b |
    c2) r8 c( a fs |
    g2) r8 c( a fs |
    g2) r8 c( a fs |
    g4-.) ef'( d fs |
    
    \barNumberCheck 17
    g4 ef d fs |
    g4 ef d fs |
    g8 f! ef d  c bf a g |
    fs8 ef' d c  bf) r r4 |
    r4 \clef bass <bf, d>( ef c |
    d4 d, g) g'( |
    <fs a>4-.) d( <ef g> c |
    <fs a>4-.) d( <ef g> c |
    
    \barNumberCheck 25
    <fs a>4-.) d-\slurShapeD ( <ef g> c |
    d4-.) d,( g,-.) g'( |
    <fs a>4-.) d( <ef g> c |
    <fs a>4-.) d( <ef g> c |
    <fs a>4-.) d( <ef g> c) |
    <d g bf>4( <d a' c>-.) g4-. \clef treble fs'-. |
    g4-. f!-. <ef g>-. <d f>-. |
    \voiceTwo c4( <bf! d> \oneVoice <a c> <g d'>) |
    
    \barNumberCheck 33
    \clef bass d'4( d, g-.) \clef treble fs'-. |
    g4-. f!-. <ef g>-. <d f>-. |
    \voiceTwo c4( <bf! d> \oneVoice <a c> <g d'>) |
    \clef bass d'4( d, g) g( |
    <c ef> <bf d> <a c> g |
    d'4) d,( g,) g'( |
    c,4 bf a g |
    d'4) d,( g-.) r |
  }
  \repeat volta 2 {
    \barNumberCheck 41
    g'8( a b c  d g, d' f |
    ef2 d)\prall |
    c8( d ef f  g c, g' bf |
    af!2 g |
    f2 bf,) |
    ef,8( f g af  bf c d ef |
    f8 ef d c  bf af g f |
    ef8 f g af  bf c d ef |
    
    \barNumberCheck 49
    f8 ef d c  bf af g f |
    ef2) r |
    \addStaccato {
      <ef' g>4( q q q) |
      <d f>( q q q)
    }
    <c f>4-.( q-. q-.) q_( |
    <b f'>4) q-. bf2_~ |
    bf4 bf \voiceTwo bf bf( |
    \addStaccato {
      \oneVoice <a e' g>4)( q) <bf e g>( q) |
      
      \barNumberCheck 57
      <a e' g>4( q) <bf e g>( q) |
    }
    <a e' g>4-.( q-. q-.) \clef treble b4( |
    <c! e>1) |
    \addStaccato {
      <b fs' b>4( q) <c e fs a>( q) |
      <b e fs b>4( q) <c e fs a>( q) |
      <b e fs b>4( q) <c e fs a>( q) |
    }
    <b fs'>4-. b'2( a4 |
    <g b>4) q-.( q-. q-.) |
    
    \barNumberCheck 65
    \addStaccato {
      <g a>4( q q q) |
      <f a>4( q q q) |
      <f g>4( q q q) |
      <e g>4( q q q) |
      <ef! f>4( q q q) |
    }
    <df f>4-.( q-. q-.) \clef bass df( |
    c4 bf <af! c>-.) <g bf>-. |
    \voiceTwo f4( ef! df2) |
    
    \barNumberCheck 73
    \oneVoice <c c'>4( <bf! bf'!> <af af'>-.) <g g'>-. |
    <f f'>4-. <ef! ef'!>-. <df df'>2( |
    <c c'>4) <bf'! bf'!>( <af af'>-.) <g g'>-. |
    <f f'>4-. <ef! ef'!>-. <df df'>2( |
    <c c'>2) \clef treble r8 bf''''( g e |
    f2) r8 bf( g e |
    f2) r8 bf( g e |
    f2) r8 af( f d! |
    
    \barNumberCheck 81
    ef!2) r8 af( f d |
    ef2) r8 f( d b |
    c2) r8 f( d b |
    c2) r8 f( d b |
    c4) af'( g b |
    c af g b |
    c af g b |
    c8 bf! af g  f ef d c |
    
    \barNumberCheck 89
    b8) r r4 r2 |
    \clef bass af4( f g g, |
    c,4) \voiceTwo c'-\slurShapeL ( b g |
    af4 f b g |
    af4 f b g |
    af4 f) \oneVoice <g c ef>( <g d' f>-.) |
    c,4-. \voiceTwo c'-\slurShapeN ( b g |
    af4 f b g |
    
    \barNumberCheck 97
    af4 f b g |
    \oneVoice c4-.) \osp #'(0 . 2.5) f,( g g, |
    c4-.) b'-. c-. bf-. |
    <af c>4-. <g bf>-. \voiceTwo f( ef! |
    \oneVoice <d b'>4 <c c'>) <g' \parenthesize c ef>-. <g d' f>( |
    c4-.) \clef treble b'-. c-. bf-. |
    <af c>4-. <g bf>-. \voiceTwo f( ef! |
    \oneVoice <d b'>4 <c c'>) g'( g, |
    
    \barNumberCheck 105
    c4-.) c_( \voiceTwo f ef |
    \oneVoice <d b'>4 <c c'>) g'( g,) |
    \clef bass \osp #'(0 . -2.5) c,4_( c') \voiceTwo f,( ef |
    \oneVoice <d b'>4 <c c'>) \osp #'(-2.5 . 0) g'_( g,) |
    <c, c'>1 |
  }
}

leftHand = {
  \global
  \clef bass
  <<
    \new Voice \leftHandUpper
    \new Voice \leftHandLower
  >>
}

dynamics = {
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s2..\p\< s8\! |
    s2.\f s4\> |
    s1-\tweak X-offset #1 \p |
    s2. \tag layout { s8-\tweak X-offset #-2 \sf\> } \tag midi { s\mf\> } s\! |
    s1\p |
    s2. s4-\tweak Y-offset #-1.5 \f |
    s1*2 |
    
    \barNumberCheck 9
    s1 |
    s2 s8 s4.\f |
    s2 s8 s4.\p |
    s1*4 |
    s1\cresc |
    
    \barNumberCheck 17
    s1*2 |
    s1\f |
    s1*2 |
    s2 s8 s4.\p |
    s8 s2..\cresc |
    s1 |
    
    \barNumberCheck 25
    s4 s2.\f |
    s4-\tweak Y-offset #1 \> s\! s8 s4.\p |
    s1\cresc |
    s1 |
    s4 s2.\f |
    s4\> s\! s8 s4.\p |
    s1\cresc |
    s1 |
    
    \barNumberCheck 33
    s2.-\tweak Y-offset #1 \f s4\p |
    s1\cresc |
    s1 |
    s1\f |
    s1*4 |
  }
  \repeat volta 2 {
    \barNumberCheck 41
    s1\f |
    s1*4 |
    s2\> s\p\< |
    s4\! s2\> s8 s\! |
    s2..\< s8\! |
    
    \barNumberCheck 49
    s2..\> s8\! |
    s1 |
    s1\p |
    s1 |
    s2\< \tag layout { s\sf } \tag midi { s\f } |
    s2. s4\> |
    s4 s\! s2 |
    s1 |
    
    \barNumberCheck 57
    s1-\tweak Y-offset #1.5 \cresc |
    s2.-\tweak X-offset #-1.5 -\tweak Y-offset #1 \mf \tag layout { s4\sf }
      \tag midi { s\ff } |
    s4 s2.\p\< |
    s2\> s\p |
    s1\cresc |
    s1 |
    s2\f s\> |
    s1\p |
    
    \barNumberCheck 65
    s4 s\< s\> s\! |
    s1 |
    s4 s\< s\> s\! |
    s1 |
    s2\< s\! |
    s2..\> s8\! |
    s2-\tweak Y-offset #1 \p s\cresc |
    s2. \tag layout { s4\sf } \tag midi { s\ff } |
    
    \barNumberCheck 73
    s2\f\> s\p\cresc |
    s2. \tag layout { s4\sf } \tag midi { s\ff } |
    s1-\tweak X-offset #1 -\tweak Y-offset #-1  \f |
    s1 |
    s1\f |
    s1 |
    s2 s8 s4.\p |
    s2 s8 s4.\f |
    
    \barNumberCheck 81
    s1 |
    s2 s8 s4.\p |
    s1*2 |
    s1\cresc |
    s1*2 |
    s1-\tweak Y-offset #0.5 \f |
    
    \barNumberCheck 89
    s1*2 |
    s8 s2..\p\cresc |
    s1 |
    s2. s4\f |
    s2 s4-\tweak Y-offset #1 \> s\! |
    s1\p\cresc |
    s1 |
    
    \barNumberCheck 97
    s1-\tweak X-offset #-0.5 -\tweak Y-offset #0.25  \f |
    s1 |
    s4 s2.\p\cresc |
    s1 |
    s1\mf |
    s4 s2.\p\cresc |
    s1*2 |
    
    \barNumberCheck 105
    s1\f |
    s1*4 |
  }
}

pedal = {
  \repeat volta 2 { 
    s1*40 |
  }
  \repeat volta 2 {
    \barNumberCheck 41
    s1*8 |
    
    \barNumberCheck 49
    s1*7 |
    s2\sd \tag layout { s\sd } \tag midi { s\sud } |
    
    \barNumberCheck 57
    \tag layout { s2\sd s\sd } \tag midi { s\sud s\sud } |
    \tag layout { s2\sd } \tag midi { s\sud } s\su |
    s1 |
    s2-\tweak Y-offset #-2 \sd \tag layout { s-\tweak Y-offset #-2 \sd }
      \tag midi { s\sud } |
    \tag layout { s2\sd s\sd } \tag midi { s\sud s\sud } |
    \tag layout { s2\sd s\sd } \tag midi { s\sud s\sud } |
    s1\su |
    s1 |
    
    \barNumberCheck 65
    s1*40 |
    
    \barNumberCheck 105
    s1*5 |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Presto" 2 = 112
    s1*32 |
    
    \barNumberCheck 33
    s1*6 |
    \set Score.tempoHideNote = ##t
    s2. \tempo 2 = 104 s4 |
    \tempo 2 = 96 s4 \tempo 2 = 88 s \tempo 2 = 80 s2 |
  }
  \repeat volta 2 {
    \tempo 2 = 112
    \barNumberCheck 41
    s1*64 |
    
    \barNumberCheck 105
    s1*3 |
    \tag layout { s1*2 | }
    \tag midi {
      \alternative {
        {
          s4 \tempo 2 = 104 s \tempo 2 = 96 s \tempo 2 = 88 s |
          s1 |
        }
        {
          \tempo 2 = 100 s4 \tempo 2 = 88 s \tempo 2 = 76 s \tempo 2 = 66 s |
          s1 |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s1*4 \break
  s1*5 \break
  s1*4 \break
  s1*4 \break
  s1*4 \break
  s1*4 \pageBreak
  
  % page 2
  s1*5 \break
  s1*5 \break
  s1*5 \break
  s1*5 \break
  s1*5 \break
  s1*5 \pageBreak
  
  % page 3
  s1*5 \break
  s1*5 \break
  s1*4 \break
  s1*5 \break
  s1*5 \break
  s1*4 \pageBreak
  
  % page 4
  s1*4 \break
  s1*4 \break
  s1*4 \break
  s1*4 \break
  s1*5 \break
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
