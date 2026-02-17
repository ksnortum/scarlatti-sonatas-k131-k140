%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.24"
\include "globals.ily"

\header { 
  title = "Sonata in B♭ minor"
  opus = "K.131"
  source = "https://ks15.imslp.org/files/imglnks/usimg/5/5b/IMSLP626913-PMLP468681-Sonata_K._131_(as_L._300).pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'((0 . 0) (0 . 0) (0 . 1) (0 . -1)) \etc
slurShapeB = \shape #'((0 . 0) (0 . 0.5) (0 . 1) (0 . -1)) \etc
slurShapeC = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.5 . 0) (0.5 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeD = \shape #'((0.25 . 0) (0.25 . 0) (0 . 0) (0 . 0)) \etc
slurShapeE = \shape #'((0.25 . 0) (0.25 . 0) (0 . 0) (0 . 0)) \etc
slurShapeF = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 1) (0 . 1.5))
                      ) \etc

%
% Music
%

global = {
  \time 3/8
  \key bf \minor
}

rightHandUpper = \relative { 
  \repeat volta 2 {
    bf''16-\slurShapeA ( gf f ef df c |
    bf16 gf f ef df c |
    bf4 c8 |
    df8.-\insideSlur \trill c32 df bf8-.)\noBeam |
    f'8-.\noBeam <bf' df>( <a c>) |
    ef,8-.\noBeam <gf' a>( <f bf>) |
    \appoggiatura { af!16 } gf8( f16 ef df c |
    \tag layout { df8.-\insideSlur \prallprall } \tag midi { df\prall } 
      c16 bf8) |
    
    \barNumberCheck 9
    \voiceOne df4( ef8 |
    bf8 a bf) |
    \oneVoice gf'16-\slurShapeB ( f ef df c bf |
    a16 bf bf8.-\insideSlur \trill a32 bf) |
    \appoggiatura { bf16 } c4. |
    <a' c>8-.\noBeam a,,( bf) |
    <gf'' a>8-.\noBeam c,,( df |
    ef16 gf f ef df c |
    
    \barNumberCheck 17
    \tag layout { df8.\prallprall } \tag midi { df\prall } c16 bf8) |
    \voiceOne \osp #'(2.5 . 3) df'4( c8~ |
    c8 bf4~ |
    \oneVoice <g bf>8) \acciaccatura { bf } <f af!>( <e g> |
    \tag layout { f8\prallprall ^\trillNatural } \tag midi { f\prall } e f) |
    df'16( bf) bf( g) g( e' |
    f16 c) c( af) af( c |
    df16 bf) bf( g) g( e' |
    
    \barNumberCheck 25
    f16 c) c( af) \osp #'(-2 . 0) af( c |
    df16 bf) bf( g) g( e) |
    c'16( bf) bf( af) af( g) |
    g16( af bf af g f) |
    f16(\prall ^\trillNatural e) bf'( af g f) |
    f16(\prall ^\trillNatural e) bf'( af g f |
    e16 f \accidentalOverTrill f8.\trill ^\trillNatural e32 f |
    e16 f \accidentalOverTrill f8.\trill ^\trillNatural e32 f) |
    
    \barNumberCheck 33
    \appoggiatura { f16 } g4 r8 |
    c'8-.\noBeam e,,( f)\prall ^\trillNatural |
    c''8-.\noBeam f,,( g)\prall |
    r8 e( f)\prall ^\trillNatural |
    r8 f( g)\prall |
    r8 g-\slurShapeC ( af |
    \tuplet 3/2 { bf16 af g } af8-.)[ g-.] |
    f8-. e-. \grace { f32( } \accidentalOverTrill f16.)-\slurShapeD (\trill
      ^\trillNatural e64 f) |
    
    \barNumberCheck 41
    c''8-.\noBeam e,,( f)\prall ^\trillNatural |
    c''8-.\noBeam f,,( g)\prall |
    r8 e( f)\prall ^\trillNatural |
    r8 f( g)\prall |
    r8 g( af |
    \tupletOff \tuplet 3/2 { bf16 af g } <f af>8-.)[ <e g>-.] |
    r8 \voiceOne \grace { f'16[_( g] } af8-.) g-. |
    f8( e) f-. |
    
    \barNumberCheck 49
    \oneVoice r8 <bf df>-. <g bf>-. |
    \tuplet 3/2 { af16( g f } <f af>8-.)[ <e g>-.] |
    r8 \voiceOne \grace { f16[_( g] } af8-.) g-. |
    f8( e) f-. |
    \oneVoice r8 <bf df>-. <g bf>-. |
    \tuplet 3/2 { af16( g f } <f af>8-.)[ <e g>-.] |
    \voiceOne f4 e8 |
    f4. |
    
    \barNumberCheck 57
    f4. |
    \oneVoice \appoggiatura { bf,16 } af8-\slurShapeE ( g16 f g e |
    f16 af g f g e |
    f16 af g f g e) |
    \voiceOne f4-> e8 |
    \oneVoice \appoggiatura { <g, e'>8 } <f f'>4-\tweak Y-offset -7 -> r8 |
  }
  \repeat volta 2 {
    <a'' c>8-.\noBeam a,,( bf)\prall |
    <a'' c>8-.\noBeam c,,( df)\prall |
    
    \barNumberCheck 65
    ef16( gf! f ef df c |
    \tag layout { df8.\prallprall } \tag midi { df\prall } c16 bf8) |
    bf''8-.\noBeam d,,( ef)\prall |
    bf''8-.\noBeam f,( gf)\prall |
    af16( cf bf af gf f |
    \tag layout { gf8.\prallprall } \tag midi { gf\prall } f16 ef8) |
    \voiceOne ef'4. |
    ef4. |
    
    \barNumberCheck 73
    ef8( df c |
    \tag layout { bf8\prallprall } \tag midi { bf\prall } a) bf-. |
    \oneVoice gf'16( ef) ef( c) c( ef |
    f16 df) df( bf) bf( f) |
    gf'16( ef) ef( c) c( ef |
    f16 df) df( bf) bf( f) |
    df'16( bf) bf( g) g( e) |
    c'16( a) a( f) f( ef! |
    
    \barNumberCheck 81
    df16 f ef df c bf |
    a16 f') \slashedGrace { f8 } ef16( df c bf |
    a16 f') \slashedGrace { f8 } ef16( df c bf |
    a16 bf bf8.\trill a32 bf |
    a16 bf bf8.\trill a32 bf) |
    \appoggiatura { bf16 } c4 r8 |
    f'8-.\noBeam a,,( bf)\prall |
    f''8-.\noBeam bf,,( c)\prall |
    
    \barNumberCheck 89
    r8 a( bf)\prall |
    r8 bf( c)\prall |
    r8 c( df |
    \tuplet 3/2 { ef16 df c } <bf df>8-.)[ <a c>-.] |
    bf8-. a-. \grace { bf32( } bf16.)(\trill a64 bf) |
    f''8-. a,( bf)\prall |
    f'8-. bf,( c)\prall |
    r8 a( bf)\prall |
    
    \barNumberCheck 97
    r8 bf( c)\prall |
    r8 c( df |
    \tuplet 3/2 { ef16 df c } <bf df>8-.)[ <a c>-.] |
    r8 \grace { bf'16[( c] } df8-.) <gf, c>-.-> |
    \voiceOne bf( a) bf-. |
    \oneVoice r8 <ef, gf>-. <c ef>-. |
    \tuplet 3/2 { \osp #'(-0.5 . 0) df16( c bf } <bf df>8-.)[ <a c>-.] |
    r8 \grace { bf'16[( c] } df8-.) <gf, c>-.-> |
    
    \barNumberCheck 105
    \voiceOne bf( a) bf-. |
    \oneVoice r8 <ef, gf>-. <c ef>-. |
    \tuplet 3/2 { \osp #'(-0.5 . 0) df16( c bf } <bf df>8-.)[ <a c>-.] |
    bf16( ef df c bf a |
    bf16 ef df c bf a |
    bf4) c8-. |
    df4 ef8-. |
    f16( df c bf c a |
    
    \barNumberCheck 113
    bf16 df c bf c a |
    bf16 gf f ef df c |
    \appoggiatura { ef16 } df8 c16 bf c a) |
    \appoggiatura { a8 } bf4 r8 |
  }
}

rightHandLower = \relative {
  \repeat volta 2 {
    s4.*8 |
    
    \barNumberCheck 9
    \voiceFour bf'8( f4) |
    f4. |
    s4.*6 |
    
    \barNumberCheck 17
    s4. |
    bf8( f e |
    f4) g8~ |
    \hideNoteHead g8 s4 |
    s4.*4 |
    
    \barNumberCheck 25
    s4.*16 |
    
    \barNumberCheck 41
    s4.*6 |
    s4 df'8~-> |
    df4 c8 |
    
    \barNumberCheck 49
    s4.*2 |
    s4 df8~-> |
    df4 c8 |
    s4.*2 |
    \osp #'(0 . 0.5) f16( df c bf af g |
    af4) bf8 |
    
    \barNumberCheck 57
    c8( f,) g-. |
    s4.*3 |
    f16( df c bf af g) |
    s4. |
  }
  \repeat volta 2 {
    s4.*2 |
    
    \barNumberCheck 65
    s4.*6 |
    gf'8( bf a) |
    r8 bf( c!) |
    
    \barNumberCheck 73
    f,4. |
    f4. |
    s4.*6 |
    
    \barNumberCheck 81
    s4.*16 |
    
    \barNumberCheck 97
    s4.*3 |
    s4 \hideNoteHead gf'8~ |
    gf4 f8-. |
    s4.*2 |
    s4 \hideNoteHead gf8~ |
    
    \barNumberCheck 105
    gf4 f8-. |
    s4.*7 |
    
    \barNumberCheck 113
    s4.*4 |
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
    s4.*16 |
    
    \barNumberCheck 17
    s4.*4 |
    \voiceThree c'4. |
    s4.*3 |
    
    \barNumberCheck 25
    s4.*2 |
    c4. |
    s4.*5 |
    
    \barNumberCheck 33
    s4.*8 |
    
    \barNumberCheck 41
    s4.*7 |
    <c f>8( e) f-. |
    
    \barNumberCheck 49
    f4. |
    s4.*2 |
    <c f>8( e) f-. |
    f4. |
    s4.*3 |
    
    \barNumberCheck 57
    s4.*6 |
  }
  \repeat volta 2 {
    s4.*2 |
    
    \barNumberCheck 65
    s4.*8 |
    
    \barNumberCheck 73
    s4.*7 |
    c4. |
    
    \barNumberCheck 81
    s4.*16 |
    
    \barNumberCheck 97
    s4.*3 |
    \clef treble bf'8 s4 |
    s4.*3 |
    \clef treble bf8 s4 |
    
    \barNumberCheck 105
    s4.*8 |
    
    \barNumberCheck 113
    s4.*4 |
  }
}

leftHandLower = \relative {
  \repeat volta 2 {
    R4.*2 |
    r16 gf(f ef df c |
    bf4) r8 |
    <bf f'>4 <c ef>8-. |
    q4 <df bf'>8-. |
    ef8( f) f,-. |
    bf'8( bf,) r |
    
    \barNumberCheck 9
    \clef treble df'''8-.\noBeam \clef bass bf,,,8( c) |
    \clef treble bf'''8-.\noBeam \clef bass c,,,8( df |
    ef8 f gf |
    f8 gf) gf,-. |
    f'8( f,) r |
    r8 f'( gf) |
    r8 a( bf |
    c8 a f |
    
    \barNumberCheck 17
    bf8 bf,) r |
    \clef treble bf'''8-.\noBeam \clef bass bf,,,( c) |
    \clef treble bf'''8-.\noBeam \clef bass df,,,( e) |
    \clef treble c'''8-.\noBeam \clef bass f,,,_( g |
    \voiceTwo af8 g f) |
    \oneVoice <bf c e>8 q q |
    <af c>8 q q |
    <bf c e>8 q q |
    
    \barNumberCheck 25
    <af c>8 q q |
    <bf c e>8 q q |
    \voiceTwo af8( g f |
    \oneVoice bf8 c-.) df-. |
    c,,8-.\noBeam df''( bf) |
    c,,8-.\noBeam df''( bf) |
    c,,8-.\noBeam df''( bf) |
    c,,8-.\noBeam df''( bf) |
    
    \barNumberCheck 33
    c,,4 r8 |
    r8 c''( d) |
    r8 d( e) |
    \clef treble c''8-.\noBeam \clef bass c,,( d) |
    \clef treble c''8-.\noBeam \clef bass d,,( e) |
    \clef treble c''8-.\noBeam \clef bass e,,( f |
    bf,16 df! c8-.) c,-. |
    f,8-.\noBeam df''( bf) |
    
    \barNumberCheck 41
    r8 c( d) |
    r8 d( e) |
    \clef treble c''8-.\noBeam \clef bass c,,( d) |
    \clef treble c''8-.\noBeam \clef bass d,,( e) |
    \clef treble c''8-.\noBeam \clef bass e,,( f |
    bf,16 df! c8-.) c,-. |
    <f af c f>4.-> |
    \voiceTwo <g bf>4-> <af c>8-. |
    
    \barNumberCheck 49
    bf8( c) df-. |
    \oneVoice c4 c,8-. |
    <f af c f>4.-> |
    \voiceTwo <g bf>4-> <af c>8-. |
    bf8( c) df-. |
    \oneVoice c4 c,8-. |
    f8( bf, c) |
    r16 df'-\slurShapeF ( c bf af g |
    
    \barNumberCheck 57
    f16 df c bf af g |
    f8-.) bf( c |
    df8 bf c |
    df8 bf c |
    bf8 c) c,-. |
    f4-> r8 |
  }
  \repeat volta 2 {
    r8 f'( gf!) |
    r8 a( bf) |
    
    \barNumberCheck 65
    c8( a f |
    bf8 bf,) r |
    r8 bf'( c) |
    r8 d( ef) |
    f8( d bf |
    ef8 ef,) r |
    \clef treble bf'''8-.\noBeam \clef bass ef,,,( f) |
    \clef treble bf''8-.\noBeam \clef bass gf,,( a) |
    
    \barNumberCheck 73
    \clef treble bf''8-.\noBeam \clef bass bf,,( c |
    df8 c) bf-. |
    \clef treble <ef f a>8 q q |
    <df f>8 q q |
    <ef f a>8 q q |
    <df f>8 q q |
    \clef bass <bf c>8 q q |
    \voiceTwo a( f a |
    
    \barNumberCheck 81
    \oneVoice bf gf!-.) ef-. |
    f,8-.\noBeam gf'( ef) |
    f,8-.\noBeam gf'( ef) |
    f,8-.\noBeam gf'( ef) |
    f,8-.\noBeam gf'_( ef |
    f8 f,) r |
    r8 f'( g) |
    r8 g( a) |
    
    \barNumberCheck 89
    \clef treble f''8-.\noBeam \clef bass f,,( g) |
    \clef treble f''8-.\noBeam \clef bass g,,( a) |
    \clef treble f''8-.\noBeam \clef bass a,,( bf |
    \stemDown ef,16 gf! f8-.) f,-. |
    bf8-. gf'( ef) |
    \clef treble \stemNeutral r8 f'( g) |
    r8 g( a) |
    f'8-. f,( g) |
    
    \barNumberCheck 97
    f'8-. g,( a) |
    f'8-. a,( bf |
    ef,16 gf! f8-.) f,-. |
    \voiceTwo <bf df f>4. |
    \oneVoice <c ef f>4-> <df f>8-. |
    ef8( f-.) gf-. |
    f4 f,8-. |
    \voiceTwo <bf df f>4. |
    
    \barNumberCheck 105
    \oneVoice <c ef f>4-> <df f>8-. |
    ef8( f-.) gf-. |
    f4 \clef bass f,8-. |
    gf'8( ef f |
    gf8 ef f |
    gf16 ef df c bf a |
    bf16 gf f ef df c |
    bf8-.) ef( f |
    
    \barNumberCheck 113
    gf8 ef f |
    gf8-.) ef-. a-. |
    bf8( ef,-.) f-. |
    bf,4-> r8 |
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
    s4.\f |
    s4.*7 |
    
    \barNumberCheck 9
    s4.-\tweak Y-offset #1 \mf |
    s4.*4 |
    s8\sf s4\p |
    s8\sf s4\p\< |
    s4.\! |
    
    \barNumberCheck 17
    s4\> s8\! |
    s4.\mf |
    s4.*2 |
    s4\> s8\! |
    s4\p s16\< s\! |
    s8\> s\! s\< |
    s16\! s8\> s16\! s8-\tweak shorten-pair #'(1 . 0) \< |
    
    \barNumberCheck 25
    s16\! s8\> s16\! s8\< |
    s16\! s\> s8 s\! |
    s4.-\tweak X-offset #-1 -\tweak Y-offset #1 \p |
    s4. |
    s4.\cresc |
    s4. |
    s4.\f |
    s4. |
    
    \barNumberCheck 33
    s4. |
    s4.-\tweak Y-offset #-1.5 \f |
    s4. |
    s4.\p |
    s4. |
    s8 s4\f |
    s4.*2 |
    
    \barNumberCheck 41
    s4.-\tweak Y-offset #-2 \f |
    s4. |
    s4.\p |
    s4. |
    s8 s4\f |
    s4. |
    s4.\f |
    s4. |
    
    \barNumberCheck 49
    s4.*8 | 
    
    \barNumberCheck 57
    s4. |
    s4\> s16 s\! |
    s16\p s\cresc s4 |
    s4.*2 |
    s4.-\tweak Y-offset #-2.5 \f |
  }
  \repeat volta 2 {
    s8-\tweak Y-offset #-1 \sf s4-\tweak Y-offset #-1 \p |
    s8\sf s\p\< s\! |
    
    \barNumberCheck 65
    s4.\mf |
    s8. s8-\tweak Y-offset #-1 \> s16\! |
    s8\sf s4\p |
    s8\sf s-\tweak Y-offset #1 \p-\tweak Y-offset #1.5 \< s\! |
    s4.-\tweak Y-offset #1 \mf |
    s4-\tweak Y-offset #1 \> s8\! |
    s4.\mf |
    s4. |
    
    \barNumberCheck 73
    s4.*2 |
    s4\p s8\< |
    s4\> s8\! |
    s4 s8\< |
    s4\> s8\! |
    s4\> s16 s\! |
    s4 s8\mf |
    
    \barNumberCheck 81
    s4. |
    s4.\cresc |
    s4. |
    s4.\f |
    s4. |
    \grace { s16\> } s4 s8\! |
    s4.\f |
    s4. |
    
    \barNumberCheck 89
    s4.-\tweak Y-offset #0.5 \p |
    s4. |
    s8 s4\f |
    s4.*2 |
    s4.\f |
    s4. |
    s4.\p |
    
    \barNumberCheck 97
    s4.*3 |
    s4.\f |
    s4.*4 |
    
    \barNumberCheck 105
    s4.*3 |
    s8\p s4\cresc |
    s4.*3 |
    s4.\f |
    
    \barNumberCheck 113
    s4.*4 |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegro" 4. = 76
    s4.*56 |
    
    \barNumberCheck 57
    s4.*4 |
    \set Score.tempoHideNote = ##t
    s8 \tempo 4. = 69 s \tempo 4. = 63 s |
    \tempo 4. = 58 s4. |
  }
  \repeat volta 2 {
    \tempo 4. = 76
    s4.*2 |
    
    \barNumberCheck 65
    s4.*48 |
    
    \barNumberCheck 113
    s4.*2 |
    \tag layout { s4.*2 | }
    \tag midi {
      \alternative {
        {
          s8 \tempo 4. = 69 s \tempo 4. = 63 s |
          \tempo 4. = 58 s4. |
        }
        {
          \tempo 4. = 66 s8 \tempo 4. = 58 s \tempo 4. = 52 s |
          \tempo 4. = 46 s8 \tempo 4. = 20 s4 |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s4.*7 \break
  s4.*7 \break
  s4.*6 \break
  s4.*6 \break
  s4.*6 \break
  \grace { s16 } s4.*6 \pageBreak
  
  % page 2
  s4.*6 \break
  s4.*6 \break
  s4.*6 \break
  s4.*6 \break
  s4.*7 \break
  s4.*6 \pageBreak
  
  % page 3
  s4.*6 \break
  s4.*7 \break
  s4.*6 \break
  s4.*8 \break
  s4.*7 \break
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
    \new Dynamics \tempi
    \new Devnull \forceBreaks
  >>
  \layout {}
}

\include "articulate.ly"

\score {
  \keepWithTag midi
  \articulate <<
    \new Staff = "upper" << \rightHand \dynamics \tempi >>
    \new Staff = "lower" << \leftHand \dynamics \tempi >>
  >>
  \midi {}
}
