%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.24"
\include "globals.ily"
\include "initial-clef-engraver.ily"

\header { 
  title = "Sonata in D major"
  opus = "K.140"
  source = "https://s9.imslp.org/files/imglnks/usimg/7/71/IMSLP626922-PMLP297353-Sonata_K._140_(as_L._107).pdf"
}

\paper {
  min-systems-per-page = #5
}

%
% Positions and shapes
%

slurShapeA  = \shape #'(
                         ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                         ((0.25 . 0) (0.25 . 0) (0 . 0) (0 . 0))
                       ) \etc
slurShapeB  = \shape #'(
                         ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                         ((0.25 . 0.15) (0.25 . 0.15) (0 . 0) (0 . 0))
                       ) \etc
slurShapeC = \shape #'((0 . -1) (0 . 0.5) (0 . 0.5) (0 . -1)) \etc
slurShapeD = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 2.75) (0 . 2.75) (0 . 2.75) (0 . 2.75))
                      ) \etc
slurShapeE = \shape #'((0.5 . 0) (0.5 . 0) (0 . 0) (0 . 0)) \etc
slurShapeF = \shape #'(
                        ((0 . 0) (0 . 0) (2.5 . 0) (2.5 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeG = \shape #'(
                       ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                       ((0 . 0) (0 . 0) (-0.25 . 0) (-0.25 . 0))
                     ) \etc
slurShapeH = \shape #'(
                        ((0 . 0) (5 . -1) (0 . 1) (0 . 3))
                        ((0 . 3) (0 . 3) (-0.4 . 3) (-0.4 . 3))
                      ) \etc
slurShapeI = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 2) (0 . 2) (0 . 2) (0 . 2))
                      ) \etc

%
% Music
%

global = {
  \time 4/4
  \key d \major
}

rightHandUpper = \relative { 
  \repeat volta 2 {
    r4 a''(~  a8 g16 fs)  fs( e d cs) |
    \appoggiatura { cs16 } d8. <a a'>16(  <b g'> <a fs'> <b g'> <cs e>
      <d fs>8.) <a a'>16(  <b g'> <a fs'> <b g'> <cs e> |
    <d fs>8.) <a a'>16(  <b g'> <a fs'> <b g'> <cs e>
      <d fs>) <e g>( <fs a> <d fs>  <g b> <fs a> <e g> <d fs> |
    <cs e>16 <b d> <a cs> <g b>)  <g b>( <fs a> <e g> <d fs>
      <a e'>8) q16( <d fs>  <a e'> <fs d'> <a e'> <d fs> |
    <a e'>8) q16( <d fs>  <a e'> <fs d'> <a e'> <d fs>
      <a e'> <fs d'> <a e'> <d fs>  <a e'> <fs d'> <a e'> <d fs> |
    \tag layout { <a e'>4)\prallprall } \tag midi { q)\prall } r r2 |
    e''8-. e16( f  e8) d(\prall  c) c16( e  d f g f |
    e8) e16( f  e8) d(\prall  c) c16( d  e f g f |
    
    \barNumberCheck 9
    e16 d e f  g) g( f e  d8)\prall d16-. d-.  d-\slurShapeB ( e d c |
    d8)\prall d16-. d-.  d( e d c  d e d c  d e d c |
    \tag layout { d4)\prallprall } \tag midi { d)\prall } r\fermata
      d32-\slurShapeC ( e f8.~  f16 d c b) |
    d32-\slurShapeC ( e f8.~  f16 d c b)  r16 <e c'>( <d b'> <e c'>
      <f d'> <d b'> <c a'> <b gs'>) |
    d32-\slurShapeC ( e f8.~  f16 d c b)   d32-\slurShapeC ( e f8.~
      f16 d c b) |
    r16 <e c'>( <d b'> <e c'>  <f d'> <d b'> <c a'> <b gs'>
      <c a'>) <d b'>( <e c'> <f d'>  <e c'> <d b'> <c a'> <b gs'> |
    <c a'>16) \osp #'(-0.5 . 0) <d b'>( <e c'> <f d'>
      <e c'> <d b'> <c a'> <b gs'>  <c a'>) <d f>( <c e> <b d>
      <c e> <b d> <a c> <gs b> |
    \hideNoteHead a16) s \voiceOne a'8^\ms s a
      s a \osp #'(0 . -1) c,16( b a gs |
    
    \barNumberCheck 17
    \oneVoice a8) a'-. s a  s d c16( b a gs |
    a8)[ \grace { b,16( c } d8])(  c16 b a gs
      a8)[ \grace { b,16( c } d8])-\slurShapeE (  c16 b a gs) |
    \time 2/4
    \appoggiatura { gs16 } a4 r |
  }
  \repeat volta 2 {
    \time 4/4
    s1*2 |
    s2 \voiceOne g''8 a( g)[ a] |
    s1 |
    a8 b( a)[ b] s2 |
    
    \barNumberCheck 25
    s1*3 |
    \oneVoice a8-. a16( bf  a8) g(\prall  f8) f16( g  a bf c bf |
    a8) a16( bf  a8) g(\prall  f8) f16( g  a bf c bf |
    a16 g a bf  c) c( bf a  g8)\prall g16-. g-.  g( a g f |
    g16 a g f  g a g f)  g,8\prall g16-. g-.  g( a g f) |
    g,8_\prall g16-. g-.  g( a g f  g a g f  g a g f |
    
    \barNumberCheck 33
    \tag layout { g4)_\prallprall } \tag midi { g)\prall } r r2\fermata |
    g''32( a bf8.~  bf16 g f e)  g32\( a bf8.~  bf16 g f e |
    \grace { f32( } f8.) e32 f  g16\) cs,8( d16)  g32( a bf8.~  bf16 g f! e) |
    g32( a bf8.~  bf16 g f! e  gs a g f)  f( e d cs) |
    <f d'>16( <e c'> <d bf'> <c a'>) \voiceOne a'16( g f e)
      \oneVoice <f d'>16( <e c'> <d bf'> <c a'>) \voiceOne a'16( g f e |
    \oneVoice <f, d'>16) <g e'>( <a f'> <bf g'>  <a f'> <g e'> <f d'> <e cs'>
      <f d'>16) <g e'>( <a f'> <bf g'>  <a f'> <g e'> <f d'> <e cs'> |
    <f d'>16) <g e'>( <a f'> <bf g'>  <a f'> <g e'> <f d'> <e cs'>)
      s8 \voiceOne d''^\ms s d |
    s8 d s4  d,8-.( d'-.) s d |
    
    \barNumberCheck 41
    s2 \oneVoice r8 \grace { e,16( f } g8)-\slurShapeI (  f16 e d cs |
    \override Parentheses.font-size = #-3
    \stemUp d8)[ \grace { e,16( f } g8])(  f16 e d cs) \clef bass \voiceOne
      \osp #'(0 . -3) d8.( e16~  \startParenthesis \parenthesize e16 d8
      \endParenthesis \parenthesize cs16 |
    \time 2/4
    \oneVoice <\parenthesize d, d'>4) r |
  }
}

rightHandLower = \relative {
  \repeat volta 2 {
    s1*8 |
    
    \barNumberCheck 9
    s1*7 |
    \voiceFour a'16( e c' e,  a f c' f,  a f d' f, e4) |
    
    \barNumberCheck 17
    s1*2 |
    \time 2/4
    \grace { s16 } s2 |
  }
  \repeat volta 2 {
    \time 4/4
    \oneVoice r4 e'(~  e16 g e cs!  g e cs a |
    d16 fs! a d) \osp #'(0 . 2) a'4(~  a16 g e cs  g e cs a |
    d16 fs a d c4 \voiceFour b8) c16(-\insideSlur \prall b32 c
      b8) c16(-\insideSlur \prall b32 c |
    \oneVoice b16) b'( fs g  ds e as, b  d'! b gs e d4 |
    \voiceFour cs8) d16(\prall cs32 d  cs8) d16(\prall cs32 d
      \oneVoice <cs e>8-.) q16-\slurShapeF ( <d fs>
      <e g> <fs a> <e g> <d fs> |
    
    \barNumberCheck 25
    <cs e>16 <d fs> <e g> <fs a>  <g b> <fs a> <e g> <d fs>
      <a e'>8) q16-. q-.  q( <d fs> <a e'> <fs d'> |
    <a e'>8) q16-. q-.  q( <d fs> <a e'> <fs d'>  <a e'> <d fs> <a e'> <fs d'>
      <a e'> <d fs> <a e'> <fs d'> |
    \tag layout { <a e'>4)\prallprall } \tag midi { q\prall } r r2 |
    s1*5 |
    
    \barNumberCheck 33
    s1*4 |
    s4 \voiceFour bf8( a16 g) s4 bf8-\slurShapeG ( a16 g |
    \hideNoteHead f16) s2... |
    s2 d'16( a f' a,  d bf! f' bf, |
    % second beat, third 16th note, f natural according to an urtext
    d16 bf g' bf, \oneVoice <a f'> <g e'> <f d'> <e cs'>)
      \voiceFour d(_\ms f a f  bf, d g d |
    
    \barNumberCheck 41
    g,16 bf d g  f^\md e d cs) s2 |
    s2 \clef bass \osp #'(0 . -1) d16( bf a g  f d' e, cs' |
    \time 2/4
    \hideNoteHead d,4) s |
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

leftHandUpper = \relative {
  \repeat volta 2 {
    s1*16 |
    
    \barNumberCheck 17
    \voiceThree a16( c e c  f, a d a  d, f a d  <a c>8 b) |
    \oneVoice \osp #'(-1 . 0) f16( a d, d' \voiceThree c8 b) s2 |
    \time 2/4
    \grace { s16 } s2 |
  }
  \repeat volta 2 {
    \time 4/4
    s1*5 |
    
    \barNumberCheck 25
    s1*8 |
    
    \barNumberCheck 33
    s1*2 |
    s8 \clef treble a'( g4) s2 |
    s1*2 |
    s2 \clef bass a,8( g a4) |
    \osp #'(0 . 1) a8( g a)[ \osp #'(2 . 2.5) a]( d,) s4. |
    s1 |
    
    \barNumberCheck 41
    s2 d16 d'-\slurShapeH ( g, e' \oneVoice a,8 a, |
    \hideNoteHead bf16) s2... |
    \time 2/4 |
    s2 |
  }
}

leftHandLower = \relative {
  \repeat volta 2 {
    \clef treble % Initial bass clef, see initial-clef-engraver.ily
    d'16( fs a d)  d( a fs d  a4) g'( |
    fs16 a fs d a4) \clef bass \osp #'(0 . 2.5) d16( a fs d a4) |
    d16( a fs d a4  d) g( |
    a8-.) cs-. d-.[ g-.]  a,4 a, |
    a4 a a8 a a a |
    a4 r r2 |
    \clef treble c'''8-. c c[ g]-\slurShapeA (  e8. g16  c d e d |
    c8) c c[ \osp #'(0 . -0.5) g](  e8. g16  c d e d |
    
    \barNumberCheck 9
    c16 b c d  e) \osp #'(0 . 3) e( d c  g8) g16-. g-.  g( c g e |
    g8) g16-. g-.  g( c g e  g c g e  g c g e |
    g4) r\fermata \clef bass r8 <a, d f>8( <gs d' e>) q-. |
    r8 <a d f>8( <gs d' e>) q-.  a( a, e'[ e,]) |
    r8 <a' d f>8( <gs d' e>) q-.  r <a d f>8( <gs d' e>) q-. |
    a8( a, e'[ e,])  f'( d e[ e,]) |
    f'8( d e[ e,])  f'-\slurShapeD ( d e[ e,] |
    a8) s f s  d s e4 |
    
    \barNumberCheck 17
    s4 \voiceTwo f8_\md s  d s e'4 |
    s4 e  \oneVoice f16( a d,8 e[ e,]) |
    \time 2/4
    \grace { s16 } a,4 r |
  }
  \repeat volta 2 {
    \time 4/4
    a''16( cs! e a)  a( e cs a g2 |
    fs!4) fs16( a d fs)  e,4( a, |
    d,4) \clef treble r8 <d'' fs a>(  <d g>) <d fs a>(  <d g>)[ <d fs a>]( |
    <g, g'>4) r r r8 <e' gs b>( |
    <e a>) <e gs b>(  <a e>)[ <e gs b>](  <a, a'>4) r |
    
    \barNumberCheck 25
    \clef bass <a, a'>4_( <g g'> <a a'>) r |
    <a a'>4 r  q8 a a a |
    <a, a'>4 r r2 |
    \clef treble f''''8-. f f[ c](  a8. c16  f g a g |
    f8) f f[ c](  a8. c16  f g a g |
    f16 e f g  a) a( g f  c8) c16-. c-. \osp #'(-1 . -1.5) c( f c a |
    c16 f c a  c f c a)  c,8-. c16-. c-.  c( f c a) |
    \clef bass c,8-. c16-. c-.  c( f c a  c f c a  c f c a |
    
    \barNumberCheck 33
    c,4) r r2\fermata |
    \clef treble r8 <d'' g bf>( <cs! g' a>) q-.  r <d g bf>( <cs g' a>) q-. |
    r8 \voiceTwo d( bf g) \oneVoice r <d' g bf>( <cs g' a>) q-. |
    r <d g bf>( <cs g' a>) q-.  <d a'>( <bf g'>) <g g'>([ <a a'>)] |
    \clef bass d,8-. d'4( cs!8)  d,8-. d'4( cs8 |
    d8) g,_( a a, \voiceTwo bf4 a) |
    bf4( a) s \oneVoice bf!8 s |
    g8-. s a-.( a,-.)  s4 bf'8_\md s |
    
    \barNumberCheck 41
    g8 s a-.(-\tweak X-offset -1.5 _\ms a,-.) \voiceTwo d r s4 |
    \oneVoice bf'16 d_( g, g'  a,8 a'  bf,) g( a[ a,] |
    \time 2/4
    d4) r |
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
    s1\f |
    s1*2 |
    s2 s8 s\p s4\cresc |
    s1 |
    s1-\tweak Y-offset #-2 \f |
    s1\p |
    s2 s8 s4.\cresc |
    
    \barNumberCheck 9
    s2 s\f |
    s4 s2.\dim |
    s2\p s16\p\< s8.\! s8.-\tweak Y-offset #1 \> s16\! |
    s16\< s8.\! s8.\> s16\! s2\f |
    s16\p\< s8.\! s8.\> s16\!  s16\< s8.\! s8.\> s16\! |
    s2\p s\cresc |
    s1\f |
    s1 |
    
    \barNumberCheck 17
    s1\p |
    s1\cresc |
    \time 2/4
    \grace { s16 } s2-\tweak Y-offset #-2.5 \f |
  }
  \repeat volta 2 {
    \time 4/4
    s1\f |
    s1 |
    s4 s\> s4.\p s16.-\tweak Y-offset #-1 \< s32\! |
    s2..\f s8\> |
    s4.\p s8\< \tag layout { s2\fp } \tag midi { s8\f s4.\p } | 
    
    \barNumberCheck 25
    s2\cresc s\f |
    s1*2 |
    s1-\tweak Y-offset 0.51 \p |
    s2 s8 s4.-\tweak extra-offset #'(0 . 0.5) \cresc |
    s2 s4\mf s\cresc |
    s2 s\f |
    s1 |
    
    \barNumberCheck 33
    s1 |
    s16\p\< s8.\! s\> s16\!  s16\< s8.\! s\> s16\! |
    s8..\< s32\! s4  s16\< s8.\! s\> s16\! |
    s16\< s8.\! s\> s16\! s2\cresc |
    s2-\tweak Y-offset #0.5 -\tweak extra-offset #'(0 . -1) \f s\p |
    s1\cresc |
    s1-\tweak X-offset #-1 \f |
    s2 s-\tweak Y-offset #-6 \p |
    
    \barNumberCheck 41
    s2 s\cresc
    s2 \makeSpanner \markup \large rall. s4..\startTextSpan s16\stopTextSpan |
    \time 2/4
    s2\f |
  }
}

pedal = {
  \repeat volta 2 {
    s2-\tweak Y-offset #1 \sd s\su |
    s4\sd 
      \tag layout { s\sd s-\tweak Y-offset #2 \sd s-\tweak Y-offset #2 \sd }
      \tag midi { s\sud s\sud s\sud } |
    \tag layout { s4-\tweak Y-offset #3 \sd s\sd } \tag midi { s\sud s\sud }
      s2\su |
    s2 s4-\tweak Y-offset #3 \sd \tag layout { s-\tweak Y-offset #0.5 \sd }
      \tag midi { s\sud } |
    \tag layout { s4\sd s\sd s\sd s\sd }
      \tag midi { s\sud s\sud s\sud s\sud } |
    \tag layout { s4\sd } \tag midi { s\sud } s-\tweak Y-offset #3 \su s2 |
    s1*2 |
    
    \barNumberCheck 9
    s2 s\sd |
    \tag layout { s4\sd } \tag midi { s\sud } s\su s2 |
    s4\sd s2.\su |
    s2 s4\sd \tag layout { s\sd } \tag midi { s\sud } |
    s1\su |
    s4\sd \tag layout { s\sd s\sd s\sd } \tag midi { s\sud s\sud s\sud } |
    \tag layout { s4\sd s\sd } \tag midi { s\sud s\sud } s2\su |
    s4\sd \tag layout { s\sd s\sd } \tag midi { s\sud s\sud } s\su |
    
    \barNumberCheck 17
    s4\sd \tag layout { s-\tweak Y-offset #-3 \sd s-\tweak Y-offset #-2 \sd }
      \tag midi { s\sud s\sud } s\su |
    s1 |
    \time 2/4
    \grace { s16 } s2 |
  }
  \repeat volta 2 {
    \time 4/4
    s1\sd |
    \tag layout { s2\sd s\sd } \tag midi { s\sud s\sud } |
    \tag layout { s2\sd } \tag midi { s\sud } s\su |
    s1*2 |
    
    \barNumberCheck 25
    s2 s-\tweak Y-offset #1 \sd |
    \tag layout { s1-\tweak Y-offset #1 \sd } \tag midi { s\sud } |
    \tag layout { s4\sd } \tag midi { s\sud } s2.-\tweak Y-offset #3 \su |
    s1*2 |
    s2 s\sd |
    s2 \tag layout { s\sd } \tag midi { s\sud } |
    \tag layout { s4\sd } \tag midi { s\sud } s2.\su |
    
    \barNumberCheck 33
    s4-\tweak Y-offset #-3 \sd s2.\su |
    s1*3 |
    s4\sd s\su s\sd s\su |
    s2 s4-\tweak Y-offset #-1.5 \sd
      \tag layout { s-\tweak Y-offset #-0.5 \sd } \tag midi { s\sud } |
    \tag layout 
      { 
        s4\sd s\sd s-\tweak Y-offset #2 \sd s-\tweak Y-offset #2 \sd 
      } 
      \tag midi { s\sud s\sud s\sud s\sud } |
    \tag layout { s4\sd s\sd s\sd s\sd }
      \tag midi { s\sud s\sud s\sud s\sud } |
    
    \barNumberCheck 41
    \tag layout { s4\sd s-\tweak Y-offset #-2 \sd } \tag midi { s\sud s\sud }
      s2-\tweak Y-offset #-2 \su |
    s1 |
    \time 2/4
    s2 |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegro" 4 = 100
    s1*8 |
    
    \barNumberCheck 9
    s1*2 |
    \set Score.tempoHideNote = ##t
    s4 \tempo 4 = 40 s \tempo 4 = 100 s2 |
    s1*5 |
    
    \barNumberCheck 17
    s1 |
    s2 \tempo 4 = 92 s4 \tempo 4 = 84 s |
    \time 2/4
    \tempo 4 = 76
    \grace { s16 } s2 |
  }
  \repeat volta 2 {
    \time 4/4
    \tempo 4 = 100
    s1*5 |
    
    \barNumberCheck 25
    s1*8 |
    
    \barNumberCheck 33
    s2 \tempo 4 = 80 s |
    \tempo 4 = 100
    s1*7 |
    
    \barNumberCheck 41
    s1 |
    \tag layout {
      s1 |
      \time 2/4
      s2 |
    }
    \tag midi {
      \alternative {
        {
          s2 \tempo 4 = 92 s4 \tempo 4 = 84 s |
          \time 2/4
          \tempo 4 = 76
          s2 |
        }
        {
          s4 \tempo 4 = 88 s \tempo 4 = 76 s \tempo 4 = 66 s |
          \time 2/4
          \tempo 4 = 40
          s2 |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s1*2 \break
  s1*2 \break
  s1*3 \break
  s1*2 \break
  s1*2 \pageBreak
  
  % page 2
  s1*2 \break
  s1*2 \break
  s1*2 \break
  s1 s2 s1 \break
  s1*2 \pageBreak
  
  % page 3
  s1*2 \break
  s1*3 \break
  s1*2 \break
  s1*2 \break
  s1*2 \pageBreak
  
  % page 4
  s1*2 \break
  s1*2 \break
  s1*2 \break
  s1*2 \break
}

\score {
  \keepWithTag layout  
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = 
      #'((basic-distance . 10)
         (padding . 1))
  } <<
    \new Staff = "upper" \rightHand
    \new Dynamics \dynamics
    \new Staff = "lower" \with { \clef bass } \leftHand
    \new Dynamics \pedal
    \new Dynamics \tempi
    \new Devnull \forceBreaks
  >>
  \layout {
    \context {
      \Staff
      \consists #initial-clef-change-engraver
    }
  }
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
