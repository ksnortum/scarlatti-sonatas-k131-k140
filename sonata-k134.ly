%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.24"
\include "globals.ily"

% Spurious barcheck warnings because of bug in articulate.ly concerning
% initial grace notes
#(expect-warning-times 7 "barcheck failed")

\header { 
  title = "Sonata in E major"
  opus = "K.134"
  source = "https://vmirror.imslp.org/files/imglnks/usimg/c/c9/IMSLP626916-PMLP469646-Sonata_K._134_(as_L._221).pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'((0.25 . 0) (0.25 . 0) (0 . 0) (0 . 0)) \etc
slurShapeB = \shape #'((0.25 . 0) (0.25 . 0) (0 . 0) (0 . 0)) \etc
slurShapeC = \shape #'((0 . 1) (0 . -1) (0 . -1) (0 . 1)) \etc
slurShapeD = \shape #'((0 . 0) (0 . 0) (-0.6 . -0.2) (-0.6 . -0.2)) \etc
slurShapeE = \shape #'((0 . 0) (0 . 4) (0 . 6) (0 . 5.5)) \etc
slurShapeF = \shape #'(
                        ((0 . 1) (0 . 1) (0 . 1) (0 . 0))
                        ((0 . 3) (0 . 3) (0 . 3) (0 . 3))
                      ) \etc
slurShapeG = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 2) (0 . 2) (0 . 2) (0 . 2))
                      ) \etc
slurShapeH = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . -0.5) (0 . -0.5))
                      ) \etc
slurShapeI = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.25 . 0) (0.25 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeJ = 
  \shape #'((-0.3 . -0.2) (-0.6 . -0.8) (-0.7 . -0.8) (-0.7 . -0.7)) \etc
slurShapeK = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0.25) (0 . 0.25) (0 . 0.25) (0 . 0.25))
                      ) \etc
slurShapeL = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0.25) (0 . 0.25) (0 . 0) (0 . 0))
                      ) \etc

%
% Music
%

global = {
  \time 2/4
  \key e \major
}

rightHandUpper = \relative { 
  \repeat volta 2 {
    \appoggiatura { a''16 } gs8( fs16 e  b ds fs a) |
    \appoggiatura { a16 } gs8( fs16 e  b ds fs a) |
    \appoggiatura { a16 } gs8( fs16 e  fs a cs e,) |
    \appoggiatura { fs16 } \osp #'(-1 . 0) e4(\trill ds8-.) r |
    <b e gs>4-> r16 b'( b, ds) |
    \appoggiatura { ds16 } e4  r16 b'( b, ds) |
    ds16( e fs gs)  gs( fs e ds |
    e16 cs) cs( b)  b( a) a( gs) |
    
    \barNumberCheck 9
    gs16( a) a( b)  b( cs ds e) |
    ds16( e) e( fs)  fs( gs a b) |
    gs,16( a) a( b)  b( cs ds e) |
    ds,16( e) e( fs)  fs( gs a b) |
    gs16( as) as( b)  b( cs ds e) |
    as,16( b) b( cs)  cs( ds e fs) |
    ds16( e) e( fs)  fs( gs as b) |
    as,16( b) b( cs)  cs( ds e cs |
    
    \barNumberCheck 17
    fs16) fs( e ds)  ds( e ds e |
    fs16) fs( e ds)  ds( e ds e |
    fs16) fs( e ds)  ds( e ds e) |
    \tag layout { ds8(\prallprall } \tag midi { ds\prall } cs) r4 |
    \voiceOne \appoggiatura { e16 } d8( cs16 b  fs as cs e) |
    \appoggiatura { e16 } d8( cs16 b  fs as cs e) |
    \appoggiatura { e16 } d8( cs16 b  fs as cs e) |
    \oneVoice \grace { a!16-\slurShapeD ( } <b, e g)>8( fs'16 e  b as cs e) |
    
    \barNumberCheck 25
    \grace { a!16-\slurShapeD ( } <b, e g)>8( fs'16 e  b as cs e) |
    \voiceOne \appoggiatura { cs'16 } b8( as16 b  e8) r |
    \appoggiatura { cs16 } b8 as16 b  e8 r |
    \oneVoice \tag layout { d,8(\prallprall } \tag midi { d(\prall } cs)
      r16 d( cs as) |
    \voiceOne as16( b as b)  b( cs d e) |
    e16( d) d( cs) \acciaccatura { e8 } d16( cs b as) |
    as16( b as b)  b( cs d e) |
    e16( d) d( cs) \acciaccatura { e8 } d16( cs b as |
    
    \barNumberCheck 33
    b16 as b cs  as cs b as |
    b16 as b cs  as fs) b( cs |
    r8*1/2 \voiceFour \hideNoteHead fs,16) \voiceOne d'4-\slurShapeF ( cs8~ |
    cs8 b4 as8 |
    \oneVoice <d, b'>16-.) cs'-\slurShapeG ( d cs  b a g fs |
    g16 g' fs e  d cs b as |
    b16 b' a g  fs e d cs |
    d16 d' cs b  as g fs e |
    
    \barNumberCheck 41
    \voiceOne fs2)~ |
    fs16 e( d cs  fs8 e |
    \voiceFour \hideNoteHead b16) s8. s8 \voiceOne as'-. |
    b4.-> as8-. |
    b8-. s4. |
    \oneVoice b,16 ds-\slurShapeI ( fs e  ds cs b as |
    b16 ds fs e  ds cs b as |
    b16 gs' fs e  ds cs b as |
    
    \barNumberCheck 49
    b16) \osp #'(0 . 2) b'( es, gs  ds fs cs e |
    ds16 fs e gs  fs e ds cs |
    b16) cs( es, gs  fs gs cs, e |
    ds16 fs e gs  fs e ds cs) |
    \appoggiatura { cs8 } b4 r4 |
  }
  \repeat volta 2 {
    \appoggiatura { e'16 } \osp #'(-2 . 0) ds8( cs16 b \voiceOne fs as cs e) |
    \oneVoice \appoggiatura { e16 } \osp #'(-2 . 0) ds8( cs16 b \voiceOne
      fs as cs e) |
    \oneVoice \appoggiatura { e16 } ds8( cs16 b  cs e gs b,) |
    
    \barNumberCheck 57
    \appoggiatura { cs16 } b4(\trill as8) r |
    <fs b ds>4-> r16 fs'( fs, as) |
    \appoggiatura { as16 } b4 r16 fs'( fs, as) |
    as16( b cs ds)  ds( cs b as) |
    ds,16( e) e( fs)  fs( gs as b) |
    as16( b) b( cs)  cs( ds e fs) |
    ds16( e) e( fs)  fs( gs as b) |
    as,16( b) b( cs)  cs( ds e fs) |
    
    \barNumberCheck 65
    \tag layout { ds8(\prallprall } \tag midi { ds(\prall } cs)
      r16 fs, fs(\prall es32 fs |
    g16 as cs e!) \appoggiatura { a! } g8( fs16 e!) |
    \appoggiatura { fs16 } e8( d16 cs  b a g fs |
    g16 as cs e) \appoggiatura { a! } g8( fs16 e) |
    \tag layout { e8(\prallprall } \tag midi { e(\prall } ds)  r16 fs( e b |
    c16 ds fs a) \appoggiatura { d } c8( b16 a) |
    \appoggiatura { b16 } a8( g16 fs  e d c b |
    c16 ds! fs a) \appoggiatura { d } c8( b16 a) |
    
    \barNumberCheck 73
    a16( gs!) gs( a)  b( gs fs e) |
    ds16( e) e( fs)  fs( gs a b) |
    gs,16( a) a( b)  b( cs ds e) |
    ds,16( e) e( fs)  fs( gs a b) |
    gs,16( a) a( b)  b( cs ds e) |
    ds16( e) e( fs)  fs( gs a b) |
    gs16( a) a( b)  b( cs ds e) |
    \appoggiatura { e16 } ds8.(\prall cs16 \voiceOne b) g'( fs ds) |
    
    \barNumberCheck 81
    ds16( e ds e)  ds( fs g a) |
    a16( g fs e)  e( fs e ds) |
    ds16( e ds e)  ds( fs g a) |
    a16( g fs e)  e( fs e ds) |
    e16( fs e fs  ds fs e ds |
    e16 ds e fs  ds b) e( fs |
    ds16 b) g'4( fs8~ |
    fs8 e4 ds8 |
    
    \barNumberCheck 89
    e8-.) s4. |
    s2 |
    \oneVoice gs,,!16( a) a( b)  b( cs ds e) |
    ds16( e) e( fs)  fs(gs a b) |
    gs16( a) a( b)  b( cs ds e) |
    ds16( e) e( fs)  fs( gs a b) |
    \tag layout { gs8(\prallprall } \tag midi { gs(\prall } fs) r4 |
    \voiceOne \appoggiatura { a16 } g8( fs16 e  b ds fs a) |
    
    \barNumberCheck 97
    \appoggiatura { a16 } g8( fs16 e  b ds fs a) |
    \oneVoice \appoggiatura { a16 } g8( fs16 e \voiceOne b ds fs a) |
    \appoggiatura { d16 } c8( b16 a \oneVoice e ds! fs a) |
    \voiceOne \appoggiatura { d16 } c8( b16 a \oneVoice e ds! fs a) |
    \grace { d16-\slurShapeJ ( } <e, c')>8( b'16 a  g fs e ds! |
    e16 ds e ds  e ds e ds |
    e16) c( b a  g fs e ds |
    e16 ds e ds  e ds e ds |
    
    \barNumberCheck 105
    e16 g fs e  fs a gs fs |
    gs16 b a gs  a b cs ds |
    e16 b cs a'  gs fs e ds |
    e16 b) gs'( a  b e, fs ds |
    e16 b) gs'-\slurShapeK ( a  b e, fs ds |
    e16 gs fs a  gs fs e ds |
    e16 b) <e gs>( <fs a>  <gs b> <fs a> <e gs> <ds fs> |
    <e gs>16 <ds fs> <e gs> <fs a>  <gs b> <fs a> <e gs> <ds fs> |
    
    \barNumberCheck 113
    <e gs>16 <ds fs> <e gs> <fs a>  <gs b> <fs a> <e gs> <ds fs> |
    <e gs>16) b'-\slurShapeL ( a cs  b a gs fs |
    e16 gs) as,( cs  b cs fs, a |
    gs16 b a fs  b a gs fs |
    e16 gs) as,( cs  b cs fs, a |
    gs16 b a fs  b a gs fs) |
    \appoggiatura { fs8 } e4 r |
  }
}

rightHandLower = \relative {
  \repeat volta 2 {
    \grace { s16 } s2*16 |
    
    \barNumberCheck 17
    s2*4 |
    \voiceFour g'4 fs |
    g4 fs |
    g4 fs |
    s2 |
    
    \barNumberCheck 25
    s2 |
    e'4~ e16 g-\slurShapeE ^( fs as |
    e4~ e16) g^( fs e) |
    s2 |
    g,4->( fs)~ |
    fs2 |
    g4->( fs)~ |
    fs2 |
    
    \barNumberCheck 33
    g4->( fs) |
    g4( fs8) g |
    as16 fs b( a  g b a g |
    fs16 a g fs  e g fs e |
    \hideNoteHead d16) s4.. |
    s2*3 |
    
    \barNumberCheck 41
    fs'16( e d cs  b a g fs |
    g4) d'16 b cs as |
    b16 b'-\slurShapeH ( ds,! e  fs e ds cs |
    ds16 cs ds e  fs e ds cs |
    ds16 e fs gs  fs e ds cs |
    \hideNoteHead b16) s4.. |
    s2*2 |
    
    \barNumberCheck 49
    s2*5 |
  }
  \repeat volta 2 {
    \grace { s16 } s4 fs |
    s4 fs |
    s2 |
    
    \barNumberCheck 57
    s2*16 |
    
    \barNumberCheck 73
    s2*7 |
    s4 b |
    
    \barNumberCheck 81
    c4(-> b) |
    c4(-> b) |
    c4(-> b) |
    c4(-> b) |
    c4(-> b) |
    c4(-> b8) c |
    b8\noBeam e16( d  c e d c |
    b16 d c b  a c b a |
    
    \barNumberCheck 89
    g16 a b a \oneVoice g fs e ds |
    e16 c' b a  g fs e ds) |
    s2*5 |
    \voiceFour <c' e>4 b |
    
    \barNumberCheck 97
    <c e>4 b |
    s4 b |
    e4 s |
    e4 s |
    s2*4 |
    
    \barNumberCheck 105
    s2*8 |
    
    \barNumberCheck 113
    s2*7 |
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
    \grace { s16 } s2*32 |
    
    \barNumberCheck 33
    s2*4 |
    \voiceThree b2~ |
    b8 e4-> r8 |
    s2 |
    b4.-> s8 |
    
    \barNumberCheck 41
    s2 |
    s4 <b d>8( cs |
    \hideNoteHead b8) s4. |
    s2*5 |
    
    \barNumberCheck 49
    s2*5 |
  }
  \repeat volta 2 {
    \grace { s16 } s2*3 |
    
    \barNumberCheck 57
    s2*8 |
    
    \barNumberCheck 65
    s2*4 |
    b8( fs' g4 |
    \oneVoice \hideNoteHead a8) s4. |
    s2*2 |
    
    \barNumberCheck 73
    s2*24 |
    
    \barNumberCheck 97
    s2*4 |
    \clef treble \voiceThree <e fs a>8 s4. |
    s2*3 |
    
    \barNumberCheck 105
    s2*8 |
    
    \barNumberCheck 113
    s2*7 |
  }
}

leftHandLower = \relative {
  \beamEighthNotes.24
  \repeat volta 2 {
    \grace { s16 } <e b' e>4.-> <ds' fs>8-. |
    <e, b' e>4.-> <ds' fs>8-. |
    e8( gs, a as) |
    \osp #'(0 . 2.5) b4( b,8-.) r |
    \clef treble \appoggiatura { a''16 } gs8-\slurShapeA ( fs16 e  b ds fs a) |
    \appoggiatura { a16 } gs8-\slurShapeA ( fs16 e  b ds fs a) |
    \appoggiatura { a16 } gs8-\slurShapeB ( fs16 e) \clef bass a,8( b |
    e,4) r |
    
    \barNumberCheck 9
    \clef treble e'8( fs gs e) |
    b'8( cs ds b) |
    e,8( fs gs e) |
    b8( cs ds b) |
    e8( fs gs e) |
    fs8( gs as fs) |
    b8( cs ds b) |
    fs8( gs as fs |
    
    \barNumberCheck 17
    \revertBeaming
    ds8) b'-\slurShapeC ( cs, as' |
    ds,8 b' cs, as' |
    ds,8 b' cs, as') |
    \clef bass b,8( fs) r4 |
    <b e>4.-> <as cs e>8-. |
    <g b cs e>4.-> <fs as cs e>8-. |
    <g b cs e>4.-> <fs as cs e>8-. |
    <e b' cs e>4.-> <fs as cs e>8-. |
    
    \barNumberCheck 25
    <e b' cs e>4.-> <fs as cs e>8-. |
    <e b' cs e>4.-> <fs as cs e>8-. |
    <g b cs e>4.-> <fs as cs e>8-. |
    \beamEighthNotes.24
    b8( fs) r \clef treble fs''(\< |
    g8\> e fs)\! \clef bass cs,(\noBeam |
    d8 as b) \clef treble fs''(\<\noBeam |
    g8\> e fs)\! \clef bass cs,(\noBeam |
    d8 as b) \clef treble fs''(\<\noBeam |
    
    \barNumberCheck 33
    g8\> e fs)\! \clef bass <fs,,, fs'>8(\noBeam |
    <g g'> <e e'> <fs fs'>) <e e'>-. |
    \addStaccato {
      <fs fs'>8 <b b'> <e, e'> <a a'> |
      <d, d'>8 <g g'> <cs, cs'> <fs fs'> |
    }
    \voiceTwo b4.( d8 |
    e4.) fs8^( |
    \oneVoice g8-.) e-. as-. fs-. |
    \voiceTwo b8( b,) \oneVoice r cs'( |
    
    \barNumberCheck 41
    d8-.) d,-. r d'( |
    e8-.) e,-. \voiceTwo \osp #'(-2.5 . -2.5) fs4( |
    \addStaccato {
      \oneVoice b8)\noBeam <b, b'> <ds! ds'!> <fs fs'> |
      <b b'>8\noBeam <b, b'> <ds ds'> <fs fs'> |
    }
    <b b'>8-.\noBeam e( fs-.) fs,-. |
    \addStaccato {
      b8\noBeam <b,, b'> <ds ds'> <fs fs'> |
      <b b'>8\noBeam <b, b'> <ds ds'> <fs fs'> |
    }
    <b b'>8-. e( fs-.) fs,-. |
    
    \barNumberCheck 49
    b'8-. gs( as fs |
    b8)e,-. fs-. fs,-. |
    gs8-. gs'( as fs |
    b8) e,-. fs-. fs,-. |
    b4-> r |
  }
  \repeat volta 2 {
    \grace { s16 } <b fs' b>4.-> <as' cs>8-. |
    <b, fs' b>4.-> <as' cs>8-. |
    b8( ds, e es) |
    
    \barNumberCheck 57
    \osp #'(0 . 2.5) fs4( fs,8-.) r |
    \appoggiatura { e''16 } ds8( cs16 b  fs as cs e) |
    \appoggiatura { e16 } ds8( cs16 b  fs as cs e) |
    \appoggiatura { e16 } ds8( cs16 b)  e,8( fs) |
    b8( cs ds b) |
    \clef treble fs'( gs as fs) |
    b8( cs ds b) |
    fs8( gs as fs) |
    
    \barNumberCheck 65
    b8( fs) r \clef bass ds( |
    e8 cs as fs |
    b8 cs d b) |
    e8( cs as fs) |
    \voiceTwo b4.( e8 |
    \oneVoice <a, a'>8) fs'( ds b |
    e8 fs g e |
    <a, a'>) fs'( ds b |
    
    \barNumberCheck 73
    \clef treble e8 fs gs a) |
    b8( cs ds b) |
    e,8( fs gs e) |
    \clef bass b8( cs ds b) |
    e,8( fs gs e) |
    b'8( cs ds b) |
    e8( fs gs a |
    <b, b'>4) r8 \clef treble b''(\< |
    
    \barNumberCheck 81
    c8\> a b)\! \clef bass ds,,(\noBeam |
    e8 c b) \clef treble b''(\<\noBeam |
    c8\> a b)\! \clef bass ds,,(\noBeam |
    e8 c b) \clef treble b''(\<\noBeam |
    c8\> a ds)\! \clef bass <b,,, b'>(\noBeam |
    <c c'>8 <a a'> <b b'>) <a a'>-. |
    \addStaccato {
      <b b'>8 <e e'> <a, a'> <d d'> |
      <g, g'>8 <c c'> <fs, fs'> <b b'> |
      
      \barNumberCheck 89
      <e, e'> <g g'> <a a'> <b b'> |
    }
    <c c'>8-. <a a'>-. b'[( b,]) |
    e8( fs gs e) |
    b'8( cs ds b) |
    \clef treble e8( fs gs e) |
    b'8( cs ds b) |
    e8( b) r4 |
    <e, a>4.-> <ds fs a>8-. |
    
    \barNumberCheck 97
    <c e fs a>4.-> <b ds fs a>8-. |
    <c e fs a>4.-> <b ds fs a>8-. |
    <a e' fs a>4.-> <b ds fs a>8-. |
    <a e' fs a>4.-> <b ds fs a>8-. |
    \voiceTwo a4.-> \clef bass \oneVoice b8( |
    c8 b c b |
    c8 a) r b( |
    c8 b c b |
    
    \barNumberCheck 105
    c8 a b ds, |
    e8 e' fs, a |
    gs8 a b b, |
    e8)\noBeam <e, e'>-. <gs gs'>-. <b b'>-. |
    <e e'>8-.\noBeam <e, e'>-. <gs gs'>-. <b b'>-. |
    <e e'>8-. a( b) b,-. |
    e8-.\noBeam <e, e'>-. <gs gs'>-. <b b'>-. |
    <e e'>8-.\noBeam <e, e'>-. <gs gs'>-. <b b'>-. |
    
    \barNumberCheck 113
    <e e'>8-.\noBeam <e, e'>-. <gs gs'>-. <b b'>-. |
    <e e'>8-. a( b) b,-. |
    e'8-. cs(  ds b |
    e8) a,-. b-. b,-. |
    cs,8-. cs'(  ds b |
    e8) a,-. b-. b,-. |
    e4-> r |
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
    \grace { s16 } s2\f |
    s2*3 |
    s2\mf |
    s2*2 |
    s8 s\> s8. s16\! |
    
    \barNumberCheck 9
    s2\p\< |
    s4 s8.\> s16\! |
    s2\p |
    s2*2 |
    s2\< s4 s8.\> s16\! |
    s4\p\< s8. s16\! |
    
    \barNumberCheck 17
    s16\f s8.\p s4\cresc |
    s2*2 |
    s2\f |
    s2\p |
    s2\cresc |
    s2*2 |
    
    \barNumberCheck 25
    s2 |
    s2\f |
    s2 |
    s4 s16 s8.-\tweak Y-offset #-2 \p |
    s4 s\< |
    s8.\> s16\! s4 |
    s4 s\< |
    s8.\> s16\! s4 |
    
    \barNumberCheck 33
    s4. s8\mf |
    s2 |
    s8 s4.\f |
    s2*5 |
    
    \barNumberCheck 41
    s2*5 |
    s16 s4..-\tweak Y-offset #-1.5 \p |
    s2-\tweak extra-offset #'(0 . -1) \cresc |
    s2 |
    
    \barNumberCheck 49
    s2\f |
    s2*4 |
  }
  \repeat volta 2 {
    \grace { s16 } s2-\tweak Y-offset #-2 \mf |
    s2*2 |
    
    \barNumberCheck 57
    s2 |
    s2\p |
    s2 |
    s8.\< s16\! s8.\> s16\! |
    s2\p |
    s8.-\tweak Y-offset #-1 \< s16\! s8.-\tweak Y-offset #-1 \> s16\! |
    s2-\tweak Y-offset #-1 \p |
    s4 s8.-\tweak Y-offset #-1 \< s16\! |
    
    \barNumberCheck 65
    s8-\tweak Y-offset #-1 \> s\! s4-\tweak Y-offset #-1 \mf |
    s4\< \grace { s16\> } s4 |
    s2\! |
    s8.\< s16\! s8.\> s16\! |
    s2 |
    s8.\< s16\! s8.\> s16\! |
    s2 |
    s8.\< s16\! s8.\> s16\! |
    
    \barNumberCheck 73
    s8.\< s16\! s8.\> s16\! |
    s2\p |
    s2*2 |
    s2-\tweak Y-offset #-1 \cresc |
    s2*2 |
    s4-\tweak X-offset #-2.5 \f s16 s8.-\tweak Y-offset #-2.5 \mf |
    
    \barNumberCheck 81
    s2*4 |
    s4. s8\f |
    s2*3 |
    
    \barNumberCheck 89
    s2 |
    s4 s8.-\tweak Y-offset #-1 \> s16\! |
    s4-\tweak Y-offset #-1 \p s4\< |
    s4 s8.\> s16\! |
    s4\p s4\< |
    s4 s\! |
    s4\f\> s\! |
    s2\p |
    
    \barNumberCheck 97
    s2\cresc |
    s2 |
    s2\f |
    s2*2 |
    s16 s4..\p |
    s2*2 |
    
    \barNumberCheck 105
    s2\cresc |
    s2*2 |
    s2\f |
    s2*4 |
    
    \barNumberCheck 113
    s2*7 |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegro" 4 = 104
    \grace { s16 } s2*48 |
    
    \barNumberCheck 49
    s2*3 |
    \set Score.tempoHideNote = ##t
    \tempo 4 = 96 s4 \tempo 4 = 88 s |
    \tempo 4 = 80 s2 |
  }
  \repeat volta 2 {
    \tempo 4 = 104
    \grace { s16 } s2*3 |
    
    \barNumberCheck 57
    s2*56 |
    
    \barNumberCheck 113
    s2*5 |
    \tag layout { s2*2 | }
    \tag midi {
      \alternative {
        {
          \tempo 4 = 96 s4 \tempo 4 = 88 s |
          \tempo 4 = 80 s2 |
        }
        {
          \tempo 4 = 88 s4 \tempo 4 = 72 s |
          \tempo 4 = 60 s8 \tempo 4 = 30 s4. |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  \grace { s16 } s2*5 \break
  \grace { s16 } s2*5 \break
  s2*5 \break
  s2*5 \break
  \grace { s16 } s2*4 \pageBreak
  
  % page 2
  \grace { s16 } s2*4 \break
  s2*4 \break
  s2*4 \break
  s2*4 \break
  s2*4 \pageBreak
  
  % page 3
  s2*4 \break
  s2*5 \break
  \grace { s16 } s2*5 \break
  \grace { s16 } s2*5 \break
  s2*5 \pageBreak
  
  % page 4
  s2*5 \break
  s2*6 \break
  \grace { s16 } s2*5 \break
  s2*5 \break
  s2*6 \pageBreak
  
  % page 5
  \grace { s16 } s2*5 \break
  \grace { s16 } s2*5 \break
  s2*5 \break
  s2*4 \break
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
