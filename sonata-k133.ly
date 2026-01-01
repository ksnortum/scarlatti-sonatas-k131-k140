%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.24"
\include "globals.ily"
\include "initial-clef-engraver.ily"

\header { 
  title = "Sonata in C major"
  opus = "K.133"
  source = "https://ks15.imslp.org/files/imglnks/usimg/1/17/IMSLP626915-PMLP469440-Sonata_K._133_(as_L._282).pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'((0 . 0) (0 . 0) (1 . 1.25) (1 . 2.5)) \etc
slurShapeB = \shape #'((0 . 0) (0 . 0) (1 . 0) (1 . 0)) \etc
slurShapeC = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0.25))
                        ((0 . 0) (0 . 1) (0 . 4) (0 . 5.5))
                      ) \etc
slurShapeD = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 1.5) (0 . 2))
                      ) \etc
slurShapeE = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . -0.75) (0 . -2.5))
                      ) \etc
slurShapeF = \shape #'((0.25 . 0) (0.25 . 0) (0 . 0) (0 . 0)) \etc
slurShapeG = \shape #'((0.25 . 0) (0.25 . 0) (0 . 0) (0 . 0)) \etc
slurShapeH = \shape #'(
                        ((0.25 . 0) (0.25 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeI = \shape #'(
                        ((0 . 0.25) (0 . 0) (0 . 0) (0 . 0))
                        ((-0.25 . 0.25) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeJ = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 2) (0 . 2) (0 . 2) (0 . 2))
                      ) \etc

%
% Music
%

global = {
  \time 3/8
  \key c \major
}

rightHandUpper = \relative { 
  \repeat volta 2 {
    \voiceOne c''4. |
    c4. |
    c4 f8 |
    \oneVoice e8(\prall d) c-. |
    \voiceOne c4.~ |
    c4.~ |
    \oneVoice <e, c'>8 <f d'>( <d b'>) |
    \appoggiatura { <d b'>16 } <e c'>4. |
    
    \barNumberCheck 9
    \voiceOne g'4. |
    g4. |
    g4 c8 |
    \oneVoice b8(\prall a) g-. |
    \voiceOne g4.~ |
    g4.~ |
    \oneVoice <b, g'>8 <c a'>( <a fs'>) |
    \appoggiatura { fs'16 } g4 f8-\slurShapeC (~ |
    
    \barNumberCheck 17
    f8 ef d |
    \voiceOne c8) c'( af~ |
    af8 g f |
    \oneVoice <c ef>8\prall d) \osp #'(0 . 5.5) g( |
    f8 ef d |
    \voiceOne c) c'( af~ |
    af8 g f) |
    g4. |
    
    \barNumberCheck 25
    g4.~ |
    g4.~ |
    g4. |
    \oneVoice \appoggiatura { c,16 } d4. |
    r8 <ef g>( <c a'> |
    <d bf'>8) <d f>( <e! g> |
    \voiceOne af8 d) b!( |
    \oneVoice <ef, c'>8) <ef g>( <c a'!> |
    
    \barNumberCheck 33
    <d b'>8)\noBeam \voiceOne b( c) |
    \oneVoice \appoggiatura { c16 } d4. |
    r8 \voiceOne d,( bf') |
    \oneVoice \acciaccatura { bf8 } a-\slurShapeF ( g bf) |
    \acciaccatura { bf8 } a-\slurShapeF ( g bf) |
    \acciaccatura { bf8 } a-\slurShapeF ( g bf) |
    \acciaccatura { bf8 } a-\slurShapeG ( g) d'^>~ |
    d8 \acciaccatura { bf8 } a-\slurShapeH( g |
    
    \barNumberCheck 41
    a8\prall ^\trillFlat g) fs-. |
    \appoggiatura { fs8 } g4. |
    r8 \voiceOne d'( bf') |
    \acciaccatura { bf8 } a8( g bf) |
    \acciaccatura { bf8 } a8( g bf) |
    \acciaccatura { bf8 } a8( g bf) |
    \acciaccatura { bf8 } a8( g) d'->~ |
    \oneVoice d8 \acciaccatura { d } c( g |
    
    \barNumberCheck 49
    a8-\insideSlur\prall ^\trillFlat g) fs-. |
    \appoggiatura { fs8 } g4. |
    r8 <d d'>( <c c'> |
    <b b'>8 <c c'>) <cs cs'>->(~ |
    q8 <d d'> <c c'> |
    <b b'>8 <c c'>) <cs cs'>->-\slurShapeI (~ |
    q8 <d d'> <c c'> |
    <b b'>8 <a a'>) <g g'>-. |
    
    \barNumberCheck 57
    <a a'>8-. <g g'>-. <fs fs'>-. |
    <g g'>4. |
    r8 <d' d'>-. q-. |
    q8( <b b'>) <d d'>-. |
    r8 <d d'>-. q-. |
    q8( <b b'>) <d d'>-. |
    r8 <d d'>-. q-. |
    q8( <c c'>) <b b'>-. |
    
    \barNumberCheck 65
    <a a'>8-. <g g'>-. <fs fs'>-. |
    <g g'>8( d') b-. |
    e8( d) fs,-. |
    g8( d) b-. |
    e8( d) fs,-. |
    \appoggiatura { fs8 } g4 r8 |
  }
  \repeat volta 2 {
    \voiceOne ef''4. |
    ef4. |
    
    \barNumberCheck 73
    ef4 af8 |
    \oneVoice g8(\prall ^\trillFlat f) ef-. |
    \voiceOne g4. |
    g4. |
    g4 c8-. |
    \acciaccatura { \once \slurDown c8 } bf( a) g-. |
    \oneVoice r8 \voiceOne bf8( a~ |
    a8 g f~ |
    
    \barNumberCheck 81
    \oneVoice f e! d |
    \tag layout { cs8.-\insideSlur \prallprall } \tag midi { cs\prall }
      b16 a8) |
    r8 \voiceOne a( f') |
    \acciaccatura { f8 } e( d f) |
    \acciaccatura { f8 } e( d f) |
    \acciaccatura { f8 } e( d f) |
    \acciaccatura { f8 } e( d) a'~ |
    a8 \acciaccatura { \once \slurDown f } \osp #'(0 . -1.5) e( f |
    
    \barNumberCheck 89
    \oneVoice \acciaccatura { f8 } e d) cs-. |
    \appoggiatura { cs16 } d4. |
    r8 <f a>8( <gs b!> |
    <a c!>8) <e g>( <fs a> |
    <g bf>8) <bf, d>( <cs e> |
    <d f!>8) <f, a>( <gs b!> |
    \voiceOne c!4 d8) |
    \oneVoice \appoggiatura { d16 } e4. |
    
    \barNumberCheck 97
    r8 b'( e,) |
    c16(\prall b c d e8-.) |
    r8 b'( e,) |
    c16(\prall b c d e8-.) |
    r8 a( d,) |
    b16(\prall a b c d8-.) |
    r8 a'( d,) |
    b16(\prall a b c d8-.) |
    
    \barNumberCheck 105
    r8 g( c,) |
    c(\prall b) c |
    c(\prall b) c( |
    b8) c8.(\trill b32 c |
    d8 g,) g'(~ |
    \voiceOne g8 f e |
    \oneVoice d8 g,) g'(~ |
    \voiceOne g8 f e |
    
    \barNumberCheck 113
    \oneVoice d8 g,) \osp #'(-2 . 0) g'(~ |
    \voiceOne g8 f e) |
    \oneVoice \appoggiatura { e16 } d4. |
    r8 \voiceOne g,( ef') |
    \acciaccatura { ef8 } d( c ef) |
    \acciaccatura { ef8 } d( c ef) |
    \acciaccatura { ef8 } d( c ef) |
    \acciaccatura { ef8 } d( c) g'->~ |
    
    \barNumberCheck 121
    \oneVoice g8 \acciaccatura { ef } d( c |
    \acciaccatura { ef8 } d c) b-. |
    \appoggiatura { b16 } c4. |
    r8 \voiceOne g,( ef') |
    \acciaccatura { ef8 } d c ef |
    \acciaccatura { ef8 } d c ef |
    \acciaccatura { ef8 } d c ef |
    \acciaccatura { ef8 } d c g'->~ |
    
    \barNumberCheck 129
    \oneVoice g8 \acciaccatura { ef } d( c |
    \acciaccatura { ef8 } d c) b-. |
    \appoggiatura { b16 } c4. |
    r8 <g' g'>( <f f'> |
    <e e'> <f f'>) <fs fs'>(~ |
    q8 <g g'> <f f'> |
    <e e'>8 <f f'>) <fs fs'>(~ |
    q8 <g g'> <f f'> |
    
    \barNumberCheck 137
    <e e'>8 <d d'>) <c c'>-. |
    <d d'>8-. <c c'>-. <b b'>-. |
    <c c'>4. |
    r8 <d d'>( <f f'> |
    <e e'>-.) <g g'>-. <c c'>->(~ |
    q8 <d d'>) <b b'> |
    <g g'>( <e e'>) <c' c'>(~ |
    q8 <d d'>) <b b'>-. |
    
    \barNumberCheck 145
    <g g'>8( <f f'>) <e e'>-. |
    <d d'>8-. <c c'>-. <b b'>-. |
    <c c'>4. |
    a''8( g) b,-. |
    c4. |
    a8( g) b,-. |
    <c e>8( <b d>) <c e>-. |
    <d f>8( <c e>) <b d>-. |
    
    \barNumberCheck 153
    \appoggiatura { q16 } c4 r8 |
  }
}

rightHandLower = \relative {
  \repeat volta 2 {
    \voiceFour g'8(-\insideSlur \prall f) e-. |
    g8(-\insideSlur \prall f) e-. |
    a8(-\insideSlur \prall g) f-. |
    s4. |
    g8-\slurShapeA (\insideSlur \prall f e |
    a8 g f |
    \hideNotes e8 f d |
    \grace { d16 } e4.) \unHideNotes  |
    
    \barNumberCheck 9
    d'8(-\insideSlur \prall c) b-. |
    d8(-\insideSlur \prall c) b-. |
    e8(-\insideSlur \prall d) c-. |
    s4. |
    d8-\slurShapeB (-\insideSlur \prall c b |
    e8 d c |
    \hideNotes b8 c a) \unHideNotes |
    s4. |
    
    \barNumberCheck 17
    s4. |
    c4 b8( |
    c4.)~ |
    \hideNoteHead c8 s4 |
    s4. |
    c4 b8( |
    c4.) |
    ef8-\slurShapeE (-\insideSlur \prall d c |
    
    \barNumberCheck 25
    b8 c8.-\insideSlur \trill b32 c |
    b8) \osp #'(0 . 1) c8.(-\insideSlur \trill b32 c |
    b8) \osp #'(0 . 2.5) c8.(-\insideSlur \trill b32 c) |
    s4.*3 |
    f4 d8( |
    \hideNoteHead ef8) s4 |
    
    \barNumberCheck 33
    s8 g,4 |
    s4. |
    s8 d4 |
    s4.*5 |
    
    \barNumberCheck 41
    s4.*2 |
    s8 d'4 |
    ef4. |
    d4. |
    c4. |
    d4. |
    s4. |
    
    \barNumberCheck 49
    s4.*16 |
    
    \barNumberCheck 65
    s4.*6 |
  }
  \repeat volta 2 {
    bf8(-\insideSlur \prall af) g-. |
    bf8(-\insideSlur \prall af) g-. |
    
    \barNumberCheck 73
    c8(-\insideSlur \prall bf) af-. |
    s4. |
    ef'8(-\insideSlur \prall d) c-. |
    ef8(-\insideSlur \prall d) c-. |
    ef8(-\insideSlur \prall d) c-. |
    d4. |
    s8 d4 |
    cs4 d8 |
    
    \barNumberCheck 81
    s4.*2 |
    % Second beat, source has a dotted quarter note
    s8 a4 |
    bf4. |
    a4. |
    g4. |
    a4. |
    bf4. |
    
    \barNumberCheck 89
    s4.*6 |
    a4. |
    s4. |
    
    \barNumberCheck 97
    s4.*8 |
    
    \barNumberCheck 105
    s4.*5 |
    b4 c8 |
    s4. |
    b4 c8 |
    
    \barNumberCheck 113
    s4. |
    b4 c8 |
    s4. |
    s8 g4 |
    af4. |
    g4. |
    f4. |
    g4. |
    
    \barNumberCheck 121
    s4.*3 |
    s8 g,4 |
    af4. |
    g4. |
    f4. |
    g4. |
    
    \barNumberCheck 129
    s4.*24 |
    
    \barNumberCheck 153
    s4. |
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
    s4.*3 |
    \voiceThree g'8(\prall f) e-. |
    \clef bass c4.~ |
    c4.~ |
    c4. |
    s4. |
    
    \barNumberCheck 9
    s4.*3 |
    \clef treble d'8(\prall c) b-. |
    % Stay in treble clef
    g4.~ |
    g4.~ |
    g4. |
    g,8 g'-\slurShapeD ( af |
    
    \barNumberCheck 17
    g4 f8 |
    ef4 f8 |
    ef4 d8 |
    c8) \osp #'(0 . -1.5) g'( af~ |
    af8 g f |
    ef4 f8 |
    ef4 d8 |
    c8) d( ef |
    
    \barNumberCheck 25
    d8 ef c |
    d8 ef c |
    d8 ef c) |
    s4.*5 |
    
    \barNumberCheck 33
    s4.*16 |
    
    \barNumberCheck 49
    s4. |
    d4. |
    d4.->~ |
    d4.~ |
    d4.~ |
    d4.~ |
    d4. |
    s4. |
    
    \barNumberCheck 57
    s4.*8 |
    
    \barNumberCheck 65
    s8 \voiceTwo \hideNotes d,4( |
    g8) \unHideNotes s4 |
    s4.*4 |
  }
  \repeat volta 2 {
    s4.*2 |
    
    \barNumberCheck 73
    s4.*24 |
    
    \barNumberCheck 97
    \clef bass \voiceThree r8 e'4~ |
    e4. |
    e4.~ |
    e4. |
    d4.~ |
    d4. |
    d4.~ |
    d4. |
    
    \barNumberCheck 105
    \clef treble g4.-> |
    s4.*7 |
    
    \barNumberCheck 113
    s4.*16 |
    
    \barNumberCheck 129
    s4.*3 |
    \clef bass g,4.->~ |
    g4.~ |
    g4.~ |
    g4.~ |
    g4.~ |
    
    \barNumberCheck 137
    g4. |
    s4. |
    g4.~ |
    g4.~ |
    g4.~ |
    g4.~ |
    g4.~ |
    g4. |
    
    \barNumberCheck 145
    s4.*8 |
    
    \barNumberCheck 153
    s4. |
  }
}

leftHandLower = \relative {
  \repeat volta 2 {
    \clef treble % Treble clef after bass clef, see initial-clef-engraver.ily
    e'8(\prall d) c-. |
    e8(\prall d) c-. |
    f8(\prall e) d-. |
    \voiceTwo c4. |
    \clef bass e,8( d c |
    f8 g a |
    g8 f g |
    \oneVoice c,4.) |
    
    \barNumberCheck 9
    \clef treble b''8(\prall a) g-. |
    b8(\prall a) g-. |
    \stemUp c8(\prall b) a-. |
    \voiceTwo g4. |
    % Stay in treble clef
    b,8( a g |
    c8 d e |
    d8 c d |
    g,4.)~ |
    
    \barNumberCheck 17
    g4.~ |
    g4.~ |
    g4.~ |
    g4.~ |
    g4.~ |
    g4.~ |
    g4.~ |
    g4.~ |
    
    \barNumberCheck 25
    g4.~ |
    g4.~ |
    g4. |
    \clef bass \oneVoice \osp #'(0 . 2.5) g8( g,4) |
    ef''4( c8 |
    bf4 g8 |
    f4 g8 |
    c,8) c'( a! |
    
    \barNumberCheck 33
    g4 ef8) |
    d,8( d' c |
    bf4.) |
    <c, c'>4. |
    <d d'>4. |
    <ef ef'>4. |
    <bf bf'>4. |
    <c c'>4 ef'8( |
    
    \barNumberCheck 41
    d,4 d'8) |
    r8 <g, g'>( <a a'> |
    <bf bf'>8 <a a'> <g g'>) |
    <c c'>4. |
    <d d'>4. |
    <ef ef'>4. |
    <bf bf'>4. |
    <c c'>4 ef'8( |
    
    \barNumberCheck 49
    d,4) \clef treble d''8-. |
    \clef bass \voiceTwo g,,( b! g |
    d8 fs d |
    g8 b g |
    d8 fs d |
    g8 b g |
    d8 fs d |
    \oneVoice g8 a) b-. |
    
    \barNumberCheck 57
    c8-. d-. d,-. |
    <g, g'>8( <b b'>) <g g'>-. |
    <d d'>8-. <fs fs'>-. <d d'>-. |
    <g g'>8( <b b'>) <g g'>-. |
    <d d'>8-. <fs fs'>-. <d d'>-. |
    <g g'>8( <b b'>) <g g'>-. |
    <d d'>8-. <fs fs'>-. <d d'>-. |
    <g g'>8( <a a'>) <b b'>-. |
    
    \barNumberCheck 65
    <c c'>8-. \voiceTwo <d d'>4^(^~ |
    <g d'>8 \oneVoice b8) g-. |
    <c, c'>4 <d d'>8-. |
    g,8( b) g-. |
    <c, c'>4 <d d'>8-. |
    g4 r8 \clef treble |
  }
  \repeat volta 2 {
    g''8(\prall ^\trillFlat f) ef-. |
    g8(\prall ^\trillFlat f) ef-. |
    
    \barNumberCheck 73
    af8(\prall ^\trillFlat g) f-. |
    <ef bf'>4. |
    c'8(-\insideSlur \prall bf) a-. |
    c8(-\insideSlur \prall bf) a-. |
    c8(-\insideSlur \prall bf) a-. |
    g4( g,8) |
    <g' bf>4 r8 |
    <e! g>4( <d a'>8 |
    
    \barNumberCheck 81
    <g, g'>4 bf8 |
    <a e'>4.)
    \clef bass <f, f'>4. |
    <g g'>4. |
    <a a'>4. |
    <bf bf'>4. |
    <f f'>4. |
    <g g'>4( <bf bf'>8) |
    
    \barNumberCheck 89
    a4 a'8-. |
    d,8-\slurShapeJ ( d' e |
    f8 e d |
    \clef treble <c! c'!>8) <bf bf'>( <a a'> |
    \clef bass <g g'>8 <f! f'!> <e e'> |
    <d d'>8) <c! c'!>( <b! b'!> |
    <a a'>8 <g g'> <f f'> |
    <e e'>4.) |
    
    \barNumberCheck 97
    \voiceTwo e'8( gs e |
    a8 c a |
    e8 gs e |
    a8 c a) |
    d,8( fs d |
    g8 b g |
    d8 fs d |
    g8 b g) |
    
    \barNumberCheck 105
    \clef treble \voiceTwo g'8( f! e |
    \oneVoice <d f>4 <e g>8 |
    <d f>4 <e g>8 |
    <d f>8) <c e>4 |
    <g g'>8( f' e |
    <d f>4 <c e>8) |
    \clef bass <g, g'>( <f f'> <e e'> |
    <d d'>4 <c c'>8) |
    
    \barNumberCheck 113
    <g' g'>( <f f'> <e e'> |
    <d d'>4 <c c'>8) |
    <g' g'>4. |
    <ef ef'>4. |
    <f f'>4. |
    <g g'>4. |
    <af af'>4. |
    <ef ef'>4. |
    
    \barNumberCheck 121
    <f f'>4( <af af'>8) |
    g4 g'8-. |
    r8 c,_( d |
    ef8 d c |
    f,4. |
    g4. |
    af4. |
    ef4.) |
    
    \barNumberCheck 129
    <f f'>4( <af af'>8) |
    g4 g'8-. |
    \voiceTwo c,8( e! c |
    g8 b g |
    c8 e c |
    g8 b g |
    c8 e c |
    g8 b g |
    
    \barNumberCheck 137
    c8 d) e-. |
    \oneVoice \stemDown f8-. g-. g,-. |
    \voiceTwo c8( e c |
    g8 b g |
    c8 e c |
    g8 b g |
    c8 e c |
    g8 b g |
    
    \barNumberCheck 145
    \oneVoice \stemDown c8 d) e-. |
    f8-. g-. g,-. |
    \stemNeutral c8( e c |
    <f, f'>4) <g g'>8-. |
    c8( e c |
    <f, f'>4) <g g'>8-. |
    a'4 e8-. |
    f4 g8-. |
    
    \barNumberCheck 153
    c,4 r8 |
  }
}

leftHand = {
  \global
  \clef bass
  \mergeDifferentlyDottedOn
  <<
    \new Voice \leftHandUpper
    \new Voice \leftHandLower
  >>
}

dynamics = {
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s4.-\tweak Y-offset #-0.5 \f |
    s4.*2 |
    s4-\tweak extra-offset #'(0 . 1.5) \> s8\! |
    s4.-\tweak X-offset #-1 -\tweak Y-offset #0 \p |
    s4.*3 |
    
    \barNumberCheck 9
    s4.\f |
    s4.*2 |
    s4-\tweak Y-offset #1.5 \> s8\! |
    s4.\p |
    s4.*2 |
    s8 s4\mf |
    
    \barNumberCheck 17
    s4.*3 |
    s4 s8-\tweak Y-offset #1 \p |
    s4.*4 |
    
    \barNumberCheck 25
    s4.-\tweak Y-offset #-3 \cresc |
    s4.*2 |
    s4.-\tweak Y-offset #-1 \f |
    s4.\p |
    s8 s4\cresc |
    s4. |
    s4.-\tweak Y-offset #-1 \mf |
    
    \barNumberCheck 33
    s4. |
    s4\> s8\! |
    s4.\p |
    s4.\cresc |
    s4.*2 |
    s4.\f |
    s4. |
    
    \barNumberCheck 41
    s4.*8 |
    
    \barNumberCheck 49
    s4.*2 |
    s8 s4\p |
    s4. |
    s4.\cresc |
    s4.*3 |
    
    \barNumberCheck 57
    s4.\f |
    s4.*7 |
    
    \barNumberCheck 65
    s4.*6 |
  }
  \repeat volta 2 {
    s4.-\tweak X-offset #-2 \mf |
    s4. |
    
    \barNumberCheck 73
    s4. |
    s4\> s8\! |
    s4.\mf |
    s4.*2 |
    s4\> s8\! |
    s4.\p |
    s4.\cresc |
    
    \barNumberCheck 81
    s4. |
    s4.\mf |
    s4.\p |
    s4.\cresc |
    s4.*2 |
    s4.-\tweak Y-offset #-2 \f |
    s4. |
    
    \barNumberCheck 89
    s4. |
    s8 s4\p |
    s4.\cresc |
    s4. |
    s4.\mf |
    s4.*3 |
    
    \barNumberCheck 97
    s4.-\tweak Y-offset #-1 \f |
    s4. |
    s4.\p |
    s4. |
    s4.\f |
    s4. |
    s4.\p |
    s4. |
    
    \barNumberCheck 105
    s4.-\tweak Y-offset #-1 \p |
    s4.-\tweak Y-offset #-1 \cresc |
    s4.*4 |
    s4.\f |
    s4. |
    
    \barNumberCheck 113
    s4.*3 |
    s8 s4-\tweak Y-offset #-1 \p |
    s4.\cresc |
    s4.*2 |
    s4.-\tweak X-offset #-2 -\tweak Y-offset #-1  \f |
    
    \barNumberCheck 121
    s4.*2 |
    s8 s4\p\< |
    s4.\! |
    s4.\cresc |
    s4.*2 |
    s4.\f |
    
    \barNumberCheck 129
    s4.*3 |
    s8 s4\p |
    s4. |
    s4.\cresc |
    s4.*2 |
    
    \barNumberCheck 137
    s4. |
    s4.\f |
    s4.*6 |
    
    \barNumberCheck 145
    s4.*8 |
    
    \barNumberCheck 153
    s4. |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegro" 4. = 88
    s4.*64 |
    
    \barNumberCheck 65
    s4.*4 |
    \set Score.tempoHideNote = ##t
    \tempo 4. = 80 s8 \tempo 4. = 72 s \tempo 4. = 66 s |
    \tempo 4. = 60 s8 \tempo 4. = 50 s4 |
  }
  \repeat volta 2 {
    \tempo 4. = 88
    s4.*2 |
    
    \barNumberCheck 73
    s4.*72 |
    
    \barNumberCheck 145
    s4.*7 |
    \tag layout { 
      s4. | 
      
      \barNumberCheck 153
      s4.|
    }
    \tag midi {
      \alternative {
        {
          \tempo 4. = 80 s8 \tempo 4. = 72 s \tempo 4. = 66 s |
          
          \barNumberCheck 153
          \tempo 4. = 60 s8 \tempo 4. = 50 s4 |
        }
        {
          \tempo 4. = 76 s8 \tempo 4. = 66 s \tempo 4. = 58 s |
          \tempo 4. = 52 s8 \tempo 4. = 20 s4 |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s4.*8 \break
  s4.*8 \break
  s4.*8 \break
  s4.*8 \break
  s4.*8 \pageBreak
  
  % page 2
  s4.*7 \break
  s4.*7 \break
  s4.*8 \break
  s4.*8 \break
  s4.*7 \pageBreak
  
  % page 3
  \grace { s8 } s4.*7 \break
  \grace { s8 } s4.*7 \break
  s4.*8 \break
  s4.*8 \break
  s4.*8 \pageBreak
  
  % page 4
  s4.*8 \break
  s4.*7 \break
  \grace { s16 } s4.*7 \break
  s4.*8 \break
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
    \new Staff = "lower" \with { \clef bass } \leftHand
    \new Dynamics \tempi
    \new Devnull \forceBreaks
  >>
  \layout {
    \context {
      \Score
      \override GraceSpacing.spacing-increment = #0
    }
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
    \new Staff = "upper" << \rightHand \dynamics \tempi >>
    \new Staff = "lower" << \leftHand \dynamics \tempi >>
  >>
  \midi {}
}
