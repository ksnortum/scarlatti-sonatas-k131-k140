%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.24"
\include "globals.ily"
\include "initial-clef-engraver.ily"

\header { 
  title = "Sonata in E major"
  opus = "K.136"
  source = "https://ks15.imslp.org/files/imglnks/usimg/4/4e/IMSLP626918-PMLP470138-Sonata_K._136_(as_L._377).pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'(
                        ((0 . 0) (0 . 1) (0 . -2) (0 . 3))
                        ((0 . -4) (0 . -5.5) (0 . -5.5) (0 . -4))
                      ) \etc
slurShapeB = \shape #'((0 . 0) (0 . 0) (0 . 2) (0 . -1.5)) \etc
slurShapeC = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.5 . 4) (0.5 . 4) (0 . 4) (0 . 4))
                      ) \etc
slurShapeD = \shape #'(
                        ((0 . 2) (0 . 2) (0 . 2) (0 . 2))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeE = \shape #'(
                        ((0 . 2) (0 . 2) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeF = \shape #'(
                        ((-1 . -0.5) (0 . 0) (0 . 0) (0 . 0))
                        ((0.25 . 0.3) (0.25 . 0.4) (0 . 0.4) (0 . 0.3))
                      ) \etc
slurShapeG = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.25 . 0.25) (0.25 . 0.25) (0 . 0) (0 . 0))
                      ) \etc
slurShapeH = \shape #'((0.25 . 0) (0.25 . 0) (0 . 0) (0 . 0)) \etc
slurShapeI = \shape #'(
                        ((0 . -1) (0 . 1) (0 . 0.5) (0 . 0))
                        ((0 . 0) (0 . 1) (0 . 3.5) (0 . 4))
                      ) \etc

tieShapeA = 
  \shape #'((0.4 . -0.1) (0.4 . 0.1) (-0.25 . 0.1) (-0.25 . -0.1)) \etc
tieShapeB = 
  \shape #'((0.4 . -0.1) (0.4 . 0.1) (-0.25 . 0.1) (-0.25 . -0.1)) \etc

rotateHairpinA = \once \override Hairpin.rotation = #'(10 -1 0)

%
% Music
%

global = {
  \time 3/8
  \key e \major
}

rightHandUpper = \relative { 
  \repeat volta 2 {
    \addStaccato {
      <gs'' b>8-> \staffDown <gs, b> <fs a> |
      \staffUp <e' gs>-> \staffDown <e, gs> <ds fs> |
      \staffUp <cs' e>-> \staffDown <cs, e> <b ds> |
    }
    \staffUp r16 \osp #'(0 . -1) cs'( b e a, fs' |
    gs16 e b gs e8-.)\noBeam
    \addStaccato {
      <gs' b>8-> \staffDown <gs, b> <fs a> |
      \staffUp <e' gs>-> \staffDown <e, gs> <ds fs> |
      \staffUp <cs' e>-> \staffDown <cs, e> <b ds> |
    }
    
    \barNumberCheck 9
    \staffUp r16 cs'( b e a, fs' |
    gs16 e b gs e[ b]) |
    r16 b( e gs b e) |
    e8( ds fs) |
    r16 e,( gs b e gs) |
    gs8( fs cs') |
    \grace { ds,32( } \afterGrace 15/16 ds8)([\trill { cs32 ds } e8)
      \tuplet 3/2 { gs16( a b)] } |
    \appoggiatura { b32 } a4(\trill gs8-.) |
    
    \barNumberCheck 17
    \grace { ds32( } \afterGrace 15/16 ds8)([\trill { cs32 ds } e8)
      \tuplet 3/2 { gs16( a b)] } |
    \appoggiatura { b32 } a4(\trill gs8-.) |
    \appoggiatura { gs16 } fs4 g16( e) |
    \grace { e16( } <fs, fs')>4.~ |
    q4 <b b'>8( |
    <cs cs'>8-.) <fs, fs'>4~ |
    q4 <b b'>8( |
    <cs cs'>8) <d d'>( <cs cs'> |
    
    \barNumberCheck 25
    <b b'>8 <a a'> <g g'> |
    <fs fs'>8) <fs' d'>( <e cs'> |
    <d b'>8 <cs a'> <b g'> |
    <as fs'>8) <fs' d'>( <e cs'> |
    <d b'>8 <cs a'> <b g'> |
    <as fs'>4) r8 |
    fs'16( e) e( ds!) ds( cs) |
    cs4\prall r8 |
    
    \barNumberCheck 33
    fs16( e) e( ds) ds( cs) |
    cs4\prall r8 |
    fs16( e) e( ds) ds( cs) |
    gs'16( fs) fs( e) e( ds) |
    as'16( gs) gs( fs) fs( e) |
    b'16( as) as( gs) gs( fs) |
    fs16( e) e( ds) ds( cs) |
    cs16( ds) ds( e) e( fs) |
    
    \barNumberCheck 41
    fs16( gs fs e ds cs) |
    \appoggiatura { <as as'>16 } <b b'>4.(~ |
    q4 <cs cs'>8 |
    <d d'>8) \appoggiatura { <as as'>16 } <b b'>4(~ |
    q4 <cs cs'>8 |
    <d d'>8) \appoggiatura { <as as'>16 } <b b'>4(~ |
    q4 <cs cs'>8) |
    d'16( as b fs g d |
    
    \barNumberCheck 49
    e16 b cs as b g) |
    cs'16( e, fs b, cs as |
    g16 e' fs, d' e, cs') |
    d'16( as b fs g d |
    e16 b cs as b g) |
    cs'16( e, fs b, cs as |
    g16 e' fs, d' e, cs') |
    d'16( b cs as b fs |
    
    \barNumberCheck 57
    g16 d e cs d b) |
    \appoggiatura { b16 } \osp #'(2.5 . 0) as4(\prall b8 |
    cs16-.) d32( e  d16[ cs b as]) |
    \osp #'(0 . 1.5) b'16( fs ds! b  fs[ ds] |
    b16.) fs'32( \afterGrace 15/16 fs4\trill { es32 fs) } |
    \osp #'(0 . 5) b'16( fs ds b fs ds |
    b16.) cs'32_( \afterGrace 15/16 cs4\trill { b32 cs) } |
    b'16-\slurShapeC ( fs ds b fs ds |
    
    \barNumberCheck 65
    b16.) fs'32( \afterGrace 15/16 fs4\trill { es32 fs) } |
    \osp #'(0 . 5) b'16( fs ds b fs ds |
    b16.) \osp #'(0 . -1) cs'32( \afterGrace 15/16 cs4-\insideSlur \trill
      { b32 cs } |
    b16 b' fs ds b fs |
    ds16) r r8 r |
    R4. |
  }
  \repeat volta 2 {
    \addStaccato {
      <fs' a>8-> \staffDown <a, cs> <gs b> |
      \staffUp <fs' a>8-> \staffDown <fs, a> <e gs> |
      
      \barNumberCheck 73
      \staffUp <fs' a>8-> \staffDown <ds, fs> <cs e> |
    }
    \staffUp a''16( fs ds b fs a) |
    \voiceOne <fs' a>8( <e gs> <fs a> |
    \addStaccato {
      \oneVoice <gs b>8) \staffDown <b, d>\p <a cs> |
      \staffUp <gs' b>-> \staffDown <gs, b> <fs a> |
      \staffUp <gs' b>-> \staffDown <e, gs> <d fs> |
    }
    \staffUp b''16 ( gs es d b gs) |
    <gs' b>8( <fs a> <es gs> |
    
    \barNumberCheck 81
    fs16 a) \voiceOne \appoggiatura { gs16 } fs4(~ |
    fs4.~ |
    fs16 a) \appoggiatura { gs16 } fs4-\slurShapeD (~ |
    fs4.~ |
    fs16 a) \appoggiatura { gs16 } fs4(~ |
    fs4 gs8 |
    a16 cs) \appoggiatura { b16 } a4(~ |
    a4.~ |
    
    \barNumberCheck 89
    a16 cs) \appoggiatura { b16 } a4-\slurShapeE (~ |
    a4.~ |
    \oneVoice <e a>16 cs') cs( b) b( a) |
    a16( as) as( b) b( a) |
    a16( gs) gs( a) a( b) |
    b16( a) \acciaccatura { b8 } a16( gs fs e |
    ds16 as') as( b) as( b) |
    b16( a!) \acciaccatura { b8 } a16-\slurShapeG ( gs fs e |
    
    \barNumberCheck 97
    ds16 as') as( b) as( b) |
    b16( a!) \acciaccatura { b8 } a16( gs fs e) |
    b'16( fs g ds e b |
    c16 g a fs g e) |
    b''16( fs g ds e b |
    c16 g a fs g e) |
    \appoggiatura { e16 } ds4.\prall |
    b'16( a) a( gs!) gs( fs) |
    
    \barNumberCheck 105
    fs4\prall r8 |
    b16( a) a( gs) gs( fs) |
    fs4\prall r8 |
    b16( a) a( gs) gs( fs) |
    cs'16( b) b( a) a( gs) |
    ds'16( cs) cs(b) b( a) |
    e'16( ds) ds( cs) cs( b) |
    fs'16( e) e( ds) ds( cs) |
    
    \barNumberCheck 113
    gs'16( a) a( as) as( b) |
    b16( cs) cs( b) \acciaccatura { b8 } a!16( gs) |
    gs16( fs e ds e gs |
    fs16 a gs fs e ds |
    \grace { e32)( } e4.)~\startTrillSpan |
    e4 \tuplet 3/2 { fs16(\stopTrillSpan g a) } |
    \tupletOff \tuplet 3/2 { \acciaccatura { a8 } g16( fs e) }
      \grace { e32( } e4)~\startTrillSpan |
    e4 \tupletOn \tuplet 3/2 { fs16(\stopTrillSpan g a) } |
    
    \barNumberCheck 121
    \tupletOff \tuplet 3/2 { \acciaccatura { a8 } g16( fs e) }
      \grace { e32( } e4)~\startTrillSpan |
    e4 \tupletOn \tuplet 3/2 { fs16(\stopTrillSpan g a } |
    b16 fs g ds e b |
    c16 g a fs g e) |
    b''16( e, fs b, c a |
    b16 <fs' a> b, <e g> b <ds fs>) |
    b'16( fs g ds e b |
    c16 g a fs g e) |
    
    \barNumberCheck 129
    b''16( e, fs b, c a |
    b16 <fs' a> b, <e g> b <ds fs>) |
    b'16( fs g ds e b |
    c16 g a fs g e) |
    \appoggiatura { e16 } ds4-\slurShapeH (\prall e8 |
    fs16) g32( a  g16[ fs e ds]) |
    \osp #'(0 . 4) b''16( gs! e  b gs e |
    fs16.) b32_( \afterGrace 15/16 b4\trill { as32 b) } |
    
    \barNumberCheck 137
    b'16( gs e  b gs e |
    fs16.) fs'32-\slurShapeI ( \afterGrace 15/16 fs4-\insideSlur \trill
      { e32 fs } |
    b16 gs e  b gs e |
    fs16.) b32_( \afterGrace 15/16 b4\trill { as32 b) } |
    b'16( gs e  b gs e |
    fs16.) fs'32( fs8.[-\insideSlur \trill e32 fs] |
    e16 b'gs e b gs |
    e16 b gs) r r8 |
    
    \barNumberCheck 145
    R4. |
  }
}

rightHandLower = \relative {
  \repeat volta 2 {
    s4.*64 |
    
    \barNumberCheck 65
    s4.*6 |
  }
  \repeat volta 2 {
    s4.*2 |
    
    \barNumberCheck 73
    s4.*2 |
    \voiceFour b'4. |
    s4.*5 |
    
    \barNumberCheck 81
    s8 r \osp #'(-3 . -2.5) cs( |
    b8 cs d |
    cs8) r cs( |
    b8 cs d |
    cs8) r \osp #'(-3 . -2.5) cs( |
    b cs d |
    cs8) r \osp #'(-3 . -2.5) cs( |
    d8 e fs |
    
    \barNumberCheck 89
    e8) r cs-\slurShapeF ( |
    d8 e fs |
    \hideNoteHead e16) s s4 |
    s4.*5 |
    
    \barNumberCheck 97
    s4.*48
    
    \barNumberCheck 145
    s4.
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
    s4.*8 |
    
    \barNumberCheck 9
    s4.*6 |
    \clef treble \voiceThree b'4. |
    b4. |
    
    \barNumberCheck 17
    b4. |
    b4. |
    s4. |
    \clef bass s8 \tag layout { d,8(\prallprall } \tag midi { d(\prall } cs) |
    d4 <b e>8 |
    <as e'> d(\prall cs) |
    d4 <b e>8 |
    <as e'>-. b-\slurShapeA ( cs |
    
    \barNumberCheck 25
    s4. |
    \staffUp \hideNoteHead fs8)\noBeam \staffDown b,8( cs |
    \oneVoice <fs, d'>4 <fs e'>8 |
    <fs fs'>-.)\noBeam \voiceThree b8( cs |
    \oneVoice <fs, d'>4 <fs e'>8) |
    \voiceThree fs16( fs') fs( e) e( ds!) |
    s4. |
    fs,16( fs') fs( e) e( ds) |
    
    \barNumberCheck 33
    s4. |
    fs,16( fs') fs( e) e( ds) |
    s4.*6 |
    
    \barNumberCheck 41
    s4. |
    s8 \clef treble g( fs |
    <e g>8 <d fs> <cs e>) |
    b'8\rest g( fs |
    <e g>8 <d fs> <cs e>) |
    b'8\rest g( fs |
    <e g>8 <d fs> <cs e>) |
    s4. |
    
    \barNumberCheck 49
    s4.*8 |
    
    \barNumberCheck 57
    s4.*2 |
    s8 \clef bass <b d>8(-\tieShapeA _~ <b cs e>) |
    s4.*5 |
    
    \barNumberCheck 65
    s4.*6 |
  }
  \repeat volta 2 {
    s4.*2 |
    
    \barNumberCheck 73
    s4.*8 |
    
    \barNumberCheck 81
    \clef treble s8 a'4~ |
    a4.~ |
    a8 a4~ |
    a4.~ |
    a8 a4~ |
    a4 r8 |
    r8 a4~ |
    a4.~ |
    
    \barNumberCheck 89
    a8 a4~ |
    a4. |
    s4.*3 |
    a4. |
    s4. |
    a4. |
    
    \barNumberCheck 97
    s4. |
    a4. |
    s4.*4 |
    \clef bass 
    b,,16( b') b( a) a( gs) |
    s4. |
    
    \barNumberCheck 105
    b,16( b') b( a) a( gs) |
    s4. |
    b,16( b') b( a) a( gs) |
    s4.*5 |
    
    \barNumberCheck 113
    e'4. |
    e4. |
    s4.*2 |
    \clef treble s8 c'( b |
    <a c>8 <g b> <fs a>) |
    r8 c'( b |
    <a c>8 <g b> <fs a>) |
    
    \barNumberCheck 121
    r8 c'( b |
    <a c>8 <g b> <fs a>) |
    s4.*6 |
    
    \barNumberCheck 129
    s4.*3 |
    \clef bass a,4. |
    s4. |
    s8 <e g>(-\tieShapeB _~ <e fs a>) |
    s4.*2 |
    
    \barNumberCheck 137
    s4.*8 |
    
    \barNumberCheck 145
    s4. |
  }
}

leftHandLower = \relative {
  \repeat volta 2 {
    \clef treble % After initial bass clef, see initial-clef-engraver.ily
    s4.*3 |
    \clef bass a8-. gs-. fs-. |
    \osp #'(0 . 2.5) e4( e,8) |
    \clef treble s4.*3 |
    
    \barNumberCheck 9
    \clef bass a'8-. gs-. fs-. |
    \osp #'(0 . 2.5) e4.( |
    e,8)\noBeam <e' gs> q( |
    <fs a>) q q( |
    <gs b>) q q( |
    \override Parentheses.font-size = #-2
    <a \parenthesize cs>4) \clef treble a'8-. |
    \voiceTwo a8( gs e |
    fs8 ds e) |
    
    \barNumberCheck 17
    a8( gs e |
    fs8 ds e) |
    \clef bass \oneVoice b8( b,) r |
    r8 \voiceTwo fs'4 |
    b8( a g |
    fs4) r8 |
    b8( a g |
    fs8) fs4 |
    
    \barNumberCheck 25
    \oneVoice <fs d'>4 <fs e'>8 |
    fs8-. \voiceTwo fs4
    s4. |
    s8 fs4 |
    s4. |
    fs4 b,8\rest |
    \oneVoice ds'8( cs b) |
    \voiceTwo fs4 b,8\rest |
    
    \barNumberCheck 33
    \oneVoice ds'8( cs b) |
    \voiceTwo fs4 b,8\rest |
    \oneVoice ds'8( cs b) |
    e8( ds cs) |
    fs8( e ds) |
    gs8-\slurShapeB ( fs e |
    ds8 cs b |
    as8 fs b |
    
    \barNumberCheck 41
    \stemDown e,8 fs fs,) |
    \clef treble r8 \voiceTwo b'4~ |
    b4. |
    b4.~ |
    b4. |
    b4.~ |
    b4. |
    \oneVoice <b d fs>4. |
    
    \barNumberCheck 49
    <b e g>4. |
    <as e' fs>4. |
    <as e'>4. |
    <b d fs>4. |
    <b e g>4. |
    <as e' fs>4. |
    <as e'>4. |
    \clef bass <b d>8( <cs e>) <d, d'>-. |
    
    \barNumberCheck 57
    e8( fs g |
    <fs d'>8 <e cs'> <d b'> |
    <e b'>8) \voiceTwo fs4 |
    \oneVoice <b, b'>4( ds!8 |
    \stemDown e8) fs( fs,) |
    <b b'>4( ds8 |
    e8) fs( fs,) |
    <b b'>4( ds8 |
    
    \barNumberCheck 65
    e8) fs( fs,) |
    <b b'>4( ds8 |
    e8) fs( fs, |
    \stemNeutral b4) r8 |
    r16 \osp #'(0 . -1) b'( fs ds  b[ fs] |
    b,4) r8 |
  }
  \repeat volta 2 {
    \clef treble s4.*2 |
    
    \barNumberCheck 73
    s4. |
    \clef bass <b' b'>4 r8 |
    q4. |
    \clef treble s4.*3 |
    \clef bass <cs cs'>4. |
    <cs gs' cs>4. |
    
    \barNumberCheck 81
    \clef treble r8 \voiceTwo fs'( e! |
    d8 cs b |
    a8) fs'( e |
    d8 cs b |
    a8) fs'( e |
    d8 cs b |
    a8) a'( gs |
    fs8 e d |
    
    \barNumberCheck 89
    cs8) a'( gs |
    fs8 e d |
    \addStaccato {
      \oneVoice <cs e a>8) q q |
      <ds! a' b>8 q q |
    }
    <e gs>8( <fs a> <gs b>) |
    \voiceTwo a,8( b cs |
    \oneVoice <b b'>-.) gs'-.( e-.) |
    \voiceTwo a,8( b cs |
    
    \barNumberCheck 97
    \oneVoice <b b'>-.) gs'-.( e-.) |
    \voiceTwo a,8( b cs) |
    \clef bass \oneVoice <b, e fs a b>4. |
    <c e fs a b>4. |
    <b e fs a b>4. |
    <c e fs a b>4. |
    \voiceTwo b4 r8 |
    \oneVoice gs'!8( fs e) |
    
    \barNumberCheck 105
    \voiceTwo b4 r8 |
    \oneVoice gs'8( fs e) |
    \voiceTwo b4 r8 |
    \oneVoice gs'8( fs e) |
    a8( gs fs) |
    b8( a gs) |
    cs8( b a) |
    ds8( cs b) |
    
    \barNumberCheck 113
    \voiceTwo e,8( fs gs |
    a!8 b cs |
    \oneVoice b8 a gs |
    a8 b-.) b,-. |
    \clef treble r8 \voiceTwo e'4~ |
    e4. |
    e4.~ |
    e4. |
    
    \barNumberCheck 121
    e4.~ |
    e4. |
    \clef bass \oneVoice <e, g b>4. |
    <e a c>4. |
    <ds a' b>4. |
    q4. |
    <e g b>4. |
    <e a c>4. |
    
    \barNumberCheck 129
    <ds a' b>4. |
    q4. |
    <e g>8( <fs a> <gs b>) |
    \voiceTwo a,( b c |
    \oneVoice <b g'>8 <a fs'> <g e'> |
    <a e'>8) \voiceTwo b4 |
    \oneVoice <e, e'>4 gs'8( |
    a8) b( b,) |
    
    \barNumberCheck 137
    <e, e'>4 gs'8( |
    a8) b( b,) |
    <e, e'>4 gs'8( |
    a8) b( b,) |
    <e, e'>4 gs'8( |
    a!8) b( b,) |
    e,4 r8 |
    r8 r16 e'( b gs |
    
    \barNumberCheck 145
    e4) r8 |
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
  \override Hairpin.after-line-breaking = ##f
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s4.-\tweak X-offset #-2 \f |
    s4.*4 |
    s4.\p |
    s4.*2 |
    
    \barNumberCheck 9
    s4.*2 |
    s16 \rotateHairpinA s8.\< s16 s\! |
    s4-\tweak Y-offset #1.5 \> s16 s\! |
    s16 \rotateHairpinA s8.\< s16 s\! |
    s4-\tweak Y-offset #1.5 \> s16 s\! |
    s4-\tweak Y-offset #1 \< \tuplet 3/2 { s8 s16\! } |
    s4-\tweak Y-offset #1 \> s16 s\! |
    
    \barNumberCheck 17
    s4-\tweak Y-offset #1 \< \tuplet 3/2 { s8 s16\! } |
    s4-\tweak Y-offset #1 \> s16 s\! |
    s4.*2 |
    s4 s8-\tweak Y-offset #-5 \f |
    s4.*3 |
    
    \barNumberCheck 25
    s4.*5 |
    s8 s4\p |
    s4.*2 |
    
    \barNumberCheck 33
    s4.*2 |
    s4.-\tweak Y-offset #-4 \cresc |
    s4.*2 |
    s4.\f |
    s4.*2 |
    
    \barNumberCheck 41
    s4.*8 |
    
    \barNumberCheck 49
    s4.*3 |
    s4.\p |
    s4.*3 |
    s4.\cresc |
    
    \barNumberCheck 57
    s4.*3 |
    s4.\f |
    s4.*3 |
    s4.\p |
    
    \barNumberCheck 65
    s4.*6 |
  }
  \repeat volta 2 {
    s4.\p |
    s4. |
    
    \barNumberCheck 73
    s4. |
    s4\< s16 s\! |
    s4.\f |
    s4.\f |
    s4.*2 |
    s4\< s16 s\! |
    s4.\f |
    
    \barNumberCheck 81
    s8 s4\mf |
    s4.*7 |
    
    \barNumberCheck 89
    s4.*2 |
    s8 s4\p |
    s4. |
    s4.\cresc |
    s4.*3 |
    
    \barNumberCheck 97
    s4.*2 |
    s4.\f |
    s4.*3 |
    s8 s4\p |
    s4. |
    
    \barNumberCheck 105
    s4.*3 |
    s4.-\tweak Y-offset #-1.5 \cresc |
    s4.*4 |
    
    \barNumberCheck 113
    s4.-\tweak X-offset #-0.5 -\tweak Y-offset #1  \f |
    s4.*3 |
    s8 s4\mf |
    s4 s8\< |
    s8\> s4\! |
    s4 s8\< |
    
    \barNumberCheck 121
    s8\> s4\! |
    s4 s8\< |
    s4.\f |
    s4.*3 |
    s4.\p |
    s4. |
    
    \barNumberCheck 129
    s4.*2 |
    s4.\cresc |
    s4.*3 |
    s4.\f |
    s4. |
    
    \barNumberCheck 137
    s4.*2 |
    s4.\p |
    s4. |
    s4.\cresc |
    s4. |
    s4.\f |
    s4. |
    
    \barNumberCheck 145
    s4. |
  }
}

tempi = {
  \repeat volta 2 {
    \once \override Score.MetronomeMark.Y-offset = #6.5
    \tempo "Allegro" 4. = 80
    s4.*64 |
    
    \barNumberCheck 65
    s4.*4 |
    \set Score.tempoHideNote = ##t
    s8 \tempo 4. = 72 s \tempo 4. = 66 s |
    \tempo 4. = 60 s4. |
  }
  \repeat volta 2 {
    \tempo 4. = 80
    s4.*2 |
    
    \barNumberCheck 73
    s4.*64 |
    
    \barNumberCheck 137
    s4.*7 |
    \tag layout { s4.*2 | }
    \tag midi {
      \alternative {
        {
          s8 \tempo 4. = 72 s \tempo 4. = 66 s |
          
          \barNumberCheck 145
          \tempo 4. = 60 s4. |
        }
        {
          \tempo 4. = 69 s8 \tempo 4. = 60 s \tempo 4. = 54 s |
          \tempo 4. = 40 s4. |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s4.*6 \break
  s4.*6 \break
  s4.*6 \break
  \grace { s16 } s4.*7 \break
  s4.*6 \break
  s4.*6 \pageBreak
  
  % page 2
  s4.*6 \break
  s4.*6 \break
  s4.*5 \break
  s4.*5 \break
  s4.*5 \break
  s4.*6 \pageBreak
  
  % page 3
  s4.*7 \break
  s4.*6 \break
  s4.*7 \break
  s4.*6 \break
  s4.*6 \break
  \grace { s16 } s4.*6 \pageBreak
  
  % page 4
  s4.*6 \break
  s4.*6 \break
  \grace { s8 } s4.*6 \break
  s4.*6 \break
  \grace { s16 } s4.*6 \break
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
