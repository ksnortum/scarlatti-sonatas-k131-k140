%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.24"
\include "globals.ily"

\header { 
  title = "Sonata in C major"
  opus = "K.132"
  source = "https://ks15.imslp.org/files/imglnks/usimg/0/07/IMSLP626914-PMLP469073-Sonata_K._132_(as_L._457).pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'((0.25 . -0.5) (0.25 . -0.5) (0 . 0) (0 . 0)) \etc
slurShapeB = \shape #'(
                        ((0 . -2) (0 . -2) (0 . -2) (0 . -2))
                        ((0 . -2) (0 . -2) (0 . -2) (0 . -2))
                      ) \etc
slurShapeC = \shape #'(
                        ((0 . 0) (0 . 2) (0 . 3) (0 . 2))
                        ((0 . 1) (0 . 1) (0 . 0.5) (0 . 0))
                      ) \etc
slurShapeD = \shape #'((0 . 0.15) (0 . 0.15) (0 . -0.5) (0 . -1)) \etc
slurShapeE = \shape #'((0 . 0) (0 . 0.25) (0 . 0.25) (0 . 0.5)) \etc
slurShapeF = \shape #'((0 . -0.15) (0 . -0.15) (0 . 0.5) (0 . 1)) \etc
slurShapeG = \shape #'((0.25 . 0) (0.25 . 0) (0 . 0) (0 . 0)) \etc
slurShapeH = \shape #'((0 . 0.5) (0 . 0.5) (0 . 0) (0 . 0)) \etc

tieShapeA = \shape #'(
                       ((0 . 2) (0 . 2) (0 . 2) (0 . 2))
                       ((0 . 2) (0 . 2) (0 . 2) (0 . 2))
                     ) \etc

moveColumnA = \once \override Score.NoteColumn.X-offset = #0.3

beamPositionsA = \once \override Beam.positions = #'(-5.5 . -4.2)

%
% Music
%

global = {
  \time 3/4
  \key c \major
}

rightHand = \relative {
  \global
  \repeat volta 2 {
    c'''8-\slurShapeD (~ c32 g e c  g4) g\prall |
    c'8-\slurShapeD (~ c32 a f c  a4) a\prall |
    c'8-\slurShapeD (~ c32 g e c  g4) g\prall |
    f'16( d b g  <d' f>8) <c e>4( <b d>8) |
    g'16( e) e( c)  c( g) g( c) \tag layout { c4\prallprall }
      \tag midi { c\prall } |
    c'8-\slurShapeD (~ c32 g e c  g4) g\prall |
    c'8-\slurShapeD (~ c32 a f c  a4) a\prall |
    c'8-\slurShapeD (~ c32 g e c  g4) g\prall |
    
    \barNumberCheck 9
    f'16( d b g  <d' f>8) <c e>4( <b d>8) |
    g'16( e) e( c)  c( g) g( c) \tag layout { c4\prallprall }
      \tag midi { c\prall } |
    c16( c' d, b'  e, c' a, fs'  b, g' c, a') |
    \appoggiatura { e16 } d8.(\prall cs16 d4) r |
    b16( b' c, a'  d, b' g, e'  a, fs' b, g') |
    % Grace note is an eight in source, but see measure 12
    \appoggiatura { d16 } c8.(\prall b16 c4) r |
    a16( a' b, g'  c, a' fs, a  g b a c) |
    c4( \stemDown b8.-\insideSlur \prall a16 b4) |
    
    \barNumberCheck 17
    <d d'>4 q q~ |
    \stemNeutral d'16 bf( a g  fs ef d c  bf a g fs) |
    <d' d'>4 q q |
    r16 <bf' d>( <a c> <g bf>  <fs a> <ef g> <d fs> <c ef>
      <bf d> <a c> <g bf> <fs a>) |
    <g g'>4 q q~ |
    g'16 ef( d c  b! af g f  ef d c b) |
    <g' g'>4 q q |
    r16 <ef' g>( <d f> <c ef>  <b d> <af c> <g b> <f af>
      <ef g> <d f> <c ef> <b d>) |
    
    \barNumberCheck 25
    r8. g''32( ef  cs8.-- g'32 d  b!8.-- g'32 c, |
    bf16 a g16. ef'32  g,8 a32 g fs g64 a \appoggiatura { bf32 }
      a4)-\insideSlur \trill |
    r8. g'32( ef  cs8.-- g'32 d  b!8.-- g'32 c, |
    bf16 a g16. ef'32  g,8 a32 g fs g64 a 
      \tag layout { \appoggiatura { bf16 } a8.-\insideSlur \prallprall }
      \tag midi { \appoggiatura { bf16 }
      a8.\prall } g16) |
    g8( b! d g b4) |
    e,16( c b a) \acciaccatura { a8 } g16-\slurShapeA ( fs g a
      \appoggiatura { b } a8.\prall g16) |
    g8( b d g d'4) |
    e,8( d32 c b a  g8 a32 g fs g64 a \appoggiatura { b16 } a8.\prall g16) |
    
    \barNumberCheck 33
    g'16( d b' g  g d b' g  g e b' g |
    g16 d b' g  g e e c  c a a fs |
    g16)( d b' g  g d b' g  g e b' g |
    g16 d b' g  g e e c  c a a fs) |
    \alternative {
      { \appoggiatura { fs4 } g r r | }
      { \appoggiatura { fs4 } g2 r4 | \section }
    }
  }
  \repeat volta 2 {
    g''4 \appoggiatura { bf32 } af4.(\startTrillSpan g16\stopTrillSpan f |
    g32 f g af g16 af32 bf) \grace { af32( } af4.)(\startTrillSpan
      g16\stopTrillSpan f |
    
    \barNumberCheck 41
    g32 f g af g16 af32 bf) \grace { af32( } af4.)(\startTrillSpan
      g16\stopTrillSpan f |
    f8.-\insideSlur \trill e32 f e4) fs8.(\trill e32 fs) |
    \grace { fs32( g } \moveColumnA g2.)~\startTrillSpan ^\trillNatural |
    g2.~ |
    g8\stopTrillSpan d'( cs bf g e) |
    f!8.-\slurShapeC (-\insideSlur \trill e32 f  g8.-\insideSlur \trill f32 g
      \accidentalOverTrill a8.-\insideSlur \trill -\noPriority ^\trillFlat
      g32 a |
    bf4~ bf16 a g f  e d cs d) |
    \appoggiatura { d16 } cs4.(\prall b!8 a4) |
    
    \barNumberCheck 49
    a'8-\slurShapeD (~ a32 e cs a  e4) e\prall |
    \osp #'(0 . 2.5) bf''8(~ bf32 g e cs  e,4) e\prall |
    a'8-\slurShapeD (~ a32 f d a  f4) f\prall |
    \osp #'(0 . 1) g'8(~ g32 e cs g  e4) e\prall |
    \appoggiatura { g32 } f4.-\slurShapeG (\trill e16 d) d4(~ |
    d32 ef fs \sdb #2 a \sdbII #3 #2 c! ef16.~ ef4~
      \stemUp ef16 d32 c bf a g fs!) |
    \stemNeutral \appoggiatura { fs8 } g4. d'8( \appoggiatura { c16 } bf8
      a16 g) |
    \sdbII #2 #3 g16.( \sdb #2 f!32 af b! c64 d f af~ af4~
      af32 g f ef d c b c |
    
    \barNumberCheck 57
    c8.-\insideSlur \trill b32 c) \appoggiatura { c8 } b4 r |
    c'8-\slurShapeD (~ c32 g ef c  g4) g\prall ^\trillFlat |
    \osp #'(0 . 2) c'8(~ c32 af f c  af4) af\prall ^\trillFlat |
    c'8-\slurShapeD (~ c32 g ef c  g4) g\prall ^\trillFlat |
    af16( g c b  ef d f ef  g f af g) |
    af,16( g c b  ef d f ef  g f af g) |
    g,16( f af g  c b ef d  f ef g f) |
    \appoggiatura { f16 } ef4.(\prall d8 c4) |
    
    \barNumberCheck 65
    r8. c'32( af  fs8. c'32 g  e!8. c'32 f, |
    ef16 d c16. af'32  c,8 d32 c b c64 d) \appoggiatura { ef32 } d4\trill |
    r8. \stemUp c32( af  fs8. c'32 g  e!8. c'32 f, |
    ef16 d c16. af'32  c,8 d32 c b c64 d \appoggiatura { ef32 } d8.\prall
      c16) |
    c8( e! g c e g |
    \stemNeutral a!16 f e d) \acciaccatura { d8 } c16( b c d)
      \grace { e32( } d4)\trill |
    c,8( e g c e g |
    a8 g32 f e d  c8) c32( b a g \appoggiatura { e'32 } d4-\insideSlur \trill |
    
    \barNumberCheck 73
    c16)_( g e' c  c g e' c  c a e' c |
    << 
      { \voiceFour c16 g e' c  f d d f  d b b d) | } 
      \new Voice { \voiceOne r8 g( a4 g) | } 
    >>
    \oneVoice c,,16-\slurShapeH _( g e' c  c g e' c  c a e' c |
    << 
      { 
        \voiceFour c16 g e' c  f d d f  d b b d) | 
        \appoggiatura { d4 } c2 
      } 
      \new Voice { 
        \voiceOne r8 g'( a4 g |
        e2)
      } 
    >>
    \oneVoice r4 |
  }
}

leftHandUpper = \relative {
  \repeat volta 2 {
    s2.*8 |
    
    \barNumberCheck 9
    s2.*3 |
    \clef treble \voiceThree a'4( g8. fs16)
      \appoggiatura { \once \slurDown fs8 } g4 |
    s2. |
    g4( fs8. e16) \appoggiatura { \once \slurDown e8 } fs4 |
    s2.*2 |
    
    \barNumberCheck 17
    s2.*16 |
    
    \barNumberCheck 33
    s2.*4 |
    \alternative {
      { s2. | }
      { \grace { s4 } s2. | }
    }
  }
  \repeat volta 2 {
    s2.*2 |
    
    \barNumberCheck 41
    s2. |
    << 
      { c'2.-\tieShapeA ~ | } 
      \new Voice { \voiceFive af4_( g2) | } 
    >>
    c8 c( bf a!) \acciaccatura { a8 } g16( fs g a |
    bf8 g) bf( g) bf( g) |
    s2.*2 |
    % Stay in treble clef
    g2.( |
    a2) b4\rest |
    
    \barNumberCheck 49
    s2.*24 |
    
    \barNumberCheck 73
    s2.*5 |
  }
}

leftHandLower = \relative {
  \repeat volta 2 {
    c8(~ c32 e g c  e4) e |
    c,8(~ c32 f a c  f4) f |
    c,8(~ c32 e g c  e4) e |
    g,,4 g g( |
    <c, c'>4) r r |
    c'8(~ c32 e g c  e4) e |
    c,8(~ c32 f a c  f4) f |
    c,8(~ c32 e g c  e4) e |
    
    \barNumberCheck 9
    g,,4 g g( |
    <c, c'>4) r r |
    \clef treble <c'' a'>-.( q-. q-.) |
    \voiceTwo b2. |
    \oneVoice <b g'>4-.( q-. q-.) |
    \voiceTwo a2. |
    \clef bass \oneVoice <a c d fs>4 <a c> <d, a' d> |
    \osp #'(0 . 2.5) g4( g,) r |
    
    \barNumberCheck 17
    g'16( bf a c  bf d c ef  d g fs g) |
    d,,4 d d |
    g'16( bf a c  bf d c ef  d g fs g) |
    d,,4 d d |
    g'16( b! a c  b d c ef  d g fs g) |
    g,,4 g g |
    g'16( b a c  b d c ef  d g fs g) |
    g,,4 g g |
    
    \barNumberCheck 25
    <c' ef g>4_( <bf d g> <a c d fs> |
    g4) <d g bf>( <d fs a>) |
    <c' ef g>4_( <bf d g> <a c d fs> |
    g4) <d g bf>( <d fs a>) |
    <g, g'>4 q q |
    <c c'>4 <d g b>( <d a'>) |
    <g, g'>4 q q |
    <c c'>4 <d g b>( <d a'>) |
    
    \barNumberCheck 33
    <g, g'>8 r \clef treble b'' r c r |
    b8 r \clef bass c, r d r |
    g,8 r b r c r |
    b8 r c, r d r |
    \alternative {
      { g,4. f'!8( e16 c' d, b') | }
      { \grace { s4 } g,2 r4 | \section }
    }
  }
  \repeat volta 2 {
    \clef treble <e'' g bf c>4 <f bf df> q |
    <e g bf c>4 <f bf df> q |
    
    \barNumberCheck 41
    \osp #'(0 . -2) <e g bf c>4_( <f af c> <df f bf> |
    \voiceTwo c2) d4-\slurShapeB ( |
    ef2.) |
    d4 d d |
    \oneVoice <cs e g a>4 q q |
    <d f! a>4( <e g a cs> <f a d>) |
    % Stay in treble clef
    \voiceTwo \osp #'(1 . 1) g4( g, bf |
    a2.) |
    
    \barNumberCheck 49
    \clef bass \oneVoice \beamPositionsA a,8-\slurShapeE (~ a32 cs e a
      cs4) cs |
    g,8-\slurShapeF _(~ g32 cs e g  cs4) cs |
    \osp #'(0 . -2.5) f,,8_(~ f32 a d f  d'4) d |
    e,,8-\slurShapeF _(~ e32 g cs e  <a cs>4) q |
    <d, d'>4 <d a'> q |
    <d g a c!>4\arpeggio q\arpeggio q\arpeggio |
    <bf' d>4 q q( |
    <af c>4) q q |
    
    \barNumberCheck 57
    \osp #'(0 . 2.5) g4( g,) r |
    c8(~ c32 ef g c  ef4) ef |
    c,8(~ c32 f af c  f4) f |
    c,8(~ c32 ef g c  ef4) ef |
    <f, af c>4 q q |
    <ef g c>4 q q |
    <d f af c>4 q <g b d> |
    \osp #'(0 . 2.5) c4( c,) r |
    
    \barNumberCheck 65
    \clef treble <f' af c>( <ef g c> <d f g b> |
    c4) \clef bass <g c ef>( <g d'>) |
    <f af c>4( <ef g c> <d f g b> |
    <c g' c>4) <g c ef>( <g d' g>) |
    <c, c'>4 q q |
    <f f'>4 <g c e!>( <g d' g>) |
    <c, c'>4 q q |
    <f f'>4 <g c e>( <g d' g>) |
    
    \barNumberCheck 73
    <c, c'>8 r e'' r f r |
    e8 r f r g r |
    c,,8 r e r f r |
    e8 r f r g r |
    <c,, c'>4 r r \clef treble |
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
    s2.\mf |
    s2.*4 |
    s2.\p |
    s2.*2 |
    
    \barNumberCheck 9
    s2.*2 |
    s2.\mf |
    s2.*5 |
    
    \barNumberCheck 17
    s16\p s4..\cresc s4-\tweak Y-offset #1 \f |
    s16 s4..\> s8. s16\! |
    s16\p s4..\cresc s4-\tweak Y-offset #1 \f |
    s16 s4..\> s8. s16\! |
    s2\p\< s4\mf |
    s16 s4..\> s8. s16\! |
    s2\p\< s4\mf |
    s16 s4..\> s8. s16\! |
    
    \barNumberCheck 25
    s2\p\< s8.. s32\! |
    s4\mf s\< \tag layout { s\! } \tag midi { s\f } |
    s2-\tweak Y-offset #1 \p-\tweak Y-offset #1 \< s8.. s32\! |
    s4\mf s\< \grace { s16\> } s8. s16\! |
    s4.\p\< s\! |
    s4\p s\< \grace { s16\> } s8. s16\! |
    s4.\< s\! |
    s2.\mf |
    
    \barNumberCheck 33
    s2.\p |
    s2.\cresc |
    s2.-\tweak Y-offset #0.5 \mf |
    s2. |
    \alternative {
      { \grace { s4\> } s2.\! | }
      { \grace { s4\> } s2.\! | }
    }
  }
  \repeat volta 2 {
    s8\p s\cresc s2 |
    s2. |
    
    \barNumberCheck 41
    s2. |
    s2.\f |
    \tag layout { s2. } \tag midi { s\mf } |
    s2. |
    s8 s\> s4. s8\! |
    s2\< s8.. s32\! |
    s2.\f |
    s2\> s4\! |
    
    \barNumberCheck 49
    s2.\mf |
    s2.\f |
    s2.\mf |
    s2.\p |
    s2\< s4\> |
    s32\! s8..\< s4\mf\> s8. s16\! |
    s4. s-\tweak Y-offset #1 \p |
    s16 s8.\< s4\f\> s8.. s32\! |
    
    \barNumberCheck 57
    s2.\mf |
    s2.\f |
    s2.*2 |
    s16-\tweak Y-offset #0.5 \p s8.-\tweak Y-offset #1 \cresc s2 |
    s2.*2 |
    s2\f\> s4\! |
    
    \barNumberCheck 65
    s2\p\< s8.. s32\! |
    s4\mf s8...\< \tag layout { s64\! } \tag midi { s\f } s4 |
    s2\p\< s8.. s32\! |
    s4\mf s8...\< \tag layout { s64\! } \tag midi { s\f } s8.\> s16\! |
    s2.\< |
    s2.\! |
    s2.-\tweak Y-offset #0.5 \p |
    s2. |
    
    \barNumberCheck 73
    s4\p s16 s8.\cresc s4 |
    s8 s\mf s2 |
    s4\p s2-\tweak Y-offset #-1 \cresc |
    s2. |
    s2.\mf |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Cantabile" 4 = 96
    s2.*32 |
    
    \barNumberCheck 33
    s2.*4 |
    \alternative {
      { s2. | }
      { \grace { s4 } s2. | }
    }
  }
  \repeat volta 2 {
    \set Score.tempoHideNote = ##t
    \tempo 4 = 96
    s2.*2 |
    
    \barNumberCheck 41
    s2.*32 |
    
    \barNumberCheck 73
    s2.*3 |
    \tag layout { s2.*2 | }
    \tag midi {
      \alternative {
        {
          s4 \tempo 4 = 88 s \tempo 4 = 80 s |
          \tempo 4 = 72 s2. |
        }
        {
          \tempo 4 = 88 s4 \tempo 4 = 80 s \tempo 4 = 72 s |
          \tempo 4 = 60 s2. |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s2.*4 \break
  s2.*5 \break
  s2.*4 \break
  \grace { s16 } s2.*4 \break
  s2.*3 \pageBreak
  
  % page 2
  s2.*3 \break
  s2.*3 \break
  s2.*4 \break
  s2.*4 \break
  s2.*4 \pageBreak
  
  % page 3
  s2.*4 \break
  \grace { s16 } s2.*4 \break
  s2.*4 \break
  s2.*4 \break
  \grace { s8 } s2.*3 \pageBreak
  
  % page 4
  s2.*4 \break
  s2.*4 \break
  s2.*4 \break
  s2.*4 \break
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
