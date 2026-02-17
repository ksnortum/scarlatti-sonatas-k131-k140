%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.24"
\include "globals.ily"

\header { 
  title = "Sonata in D minor"
  opus = "K.138"
  source = "https://ks15.imslp.org/files/imglnks/usimg/d/dc/IMSLP626920-PMLP470720-Sonata_K._138_(as_L._464).pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'((0 . -1) (0 . 0.5) (0 . 0) (0 . -0.5)) \etc
slurShapeB = \shape #'(
                      ((0 . 0) (0 . -1) (0 . 0) (0 . 1.25))
                      ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                    ) \etc
slurShapeC = \shape #'((0 . 0) (0 . 0.5) (0 . 1) (0 . 0)) \etc
slurShapeD = \shape #'((0 . 0) (0 . 0) (0 . 1.5) (0 . -1)) \etc
slurShapeE = \shape #'((0 . 0) (0 . -2) (0 . 0) (0 . 1)) \etc
slurShapeF = \shape #'(
                        ((0 . 0) (0 . 0.5) (3 . 0.5) (3 . 0.25))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeG = \shape #'((0 . 1) (0 . 0) (2 . -0.5) (0 . 1)) \etc
slurShapeH = \shape #'((0 . -0.5) (0 . 0) (2 . 1.5) (0 . -1)) \etc
slurShapeI = \shape #'((0 . -0.75) (0 . 0) (2 . 2) (0 . -1)) \etc
slurShapeJ = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 1) (0 . -1))
                      ) \etc
slurShapeK = \shape #'((0 . 0) (0 . 0) (1 . 2.5) (0 . -1)) \etc
slurShapeL = \shape #'((0 . 0) (0 . 0) (1 . 1.5) (0 . -1)) \etc

%
% Music
%

global = {
  \time 3/8
  \key d \minor
}

rightHand = \relative {
  \global
  \repeat volta 2 {
    r16 a'-\slurShapeA ( a' g) f(\prall e |
    f16 d cs d cs d) |
    r16 \osp #'(-0.5 . 0) e( a g) f(\prall e |
    f16 d cs d cs d) |
    r16 \osp #'(-0.5 . 0) e( a g) f(\prall e |
    f16 d d' c! bf a |
    g16 bf a g f e) |
    \acciaccatura { g8 } f16( e d c bf a |
    
    \barNumberCheck 9
    g16 bf a g f e) |
    \acciaccatura { g8 } f16( e d c bf a |
    \clef bass g16 bf a g f e |
    \tag layout { d4)\prallprall } \tag midi { d)\prall } r8 |
    \clef treble r16 a''-\slurShapeB ( d f a a, |
    bf8-.) bf'-. g-. |
    r16 a,( cs e g e |
    f8-.) d'-. a-. |
    
    \barNumberCheck 17
    r16 a,( d f a a, |
    bf8-.) bf'-. g-. |
    r16 a,( cs e g e |
    f8-.) d'-. a-. |
    r16 d( b gs f d |
    e8-.) c'!-. a-. |
    r16 b( gs f e b |
    c8-.) a'-. e-. |
    
    \barNumberCheck 25
    r16 a( f d b gs |
    a8-.) e'-. c-. |
    r16 d( b gs f d |
    c16)-\slurShapeC ( a e' c a' c, |
    d16 b gs' d b' d, |
    e16 c a' e c' e, |
    f16 d b' f d' f, |
    gs16 e b' gs d' b) |
    
    \barNumberCheck 33
    c,16( a e' c a' c, |
    d16 b gs' d b' d, |
    e16 c a' e c' e, |
    f16 d b' f d' f,) |
    gs16-\slurShapeD ( e b' gs d' b |
    c16 a e' c a' c,) |
    gs16( e b' gs d' b |
    c16 a e' c a' c,) |
    
    \barNumberCheck 41
    gs16( e b' gs d' b |
    c16 a gs' e a e |
    b'16) c32( d c16 b a gs) |
    c,16-\slurShapeE ( a e' c a' c,) |
    gs16( e b' gs d' b |
    c16 a e' c a' c,) |
    gs16( e b' gs d' b |
    c16 a gs' e a e |
    
    \barNumberCheck 49
    b'16) c32-\slurShapeF ( d c16 b a gs |
    a16 g! f e ds e |
    b c cs d! e d |
    c8-.)\prall b16( c a b |
    c16 d) b(\prall a b gs |
    a16 g! f e ds e |
    b c cs d! e d |
    c8-.)\prall b16( c a b |
    
    \barNumberCheck 57
    c16 d) b(\prall a b gs) |
    \appoggiatura { gs16 } a4 r8 |
  }
  \repeat volta 2 {
    r16 e'( e' d) cs(\prall b) |
    a'16( a, e' d) cs(\prall b) |
    a'16( a, e' d) cs(\prall b) |
    a'16( a, a' g!) f(\prall e) |
    d'16( d, a' g) f(\prall e) |
    d'16( d, a' g) f(\prall e) |
    
    \barNumberCheck 65
    d'16( d, d' c!) bf(\prall a) |
    d16( d, d' c) bf(\prall a) |
    d16( d, d' c) bf(\prall a) |
    \acciaccatura { c8 } bf16( a g f! ef d |
    c16 ef d c bf a) |
    \acciaccatura { c8 } bf16( a g f ef d |
    c16 ef d c bf a |
    \tag layout { bf8.\prallprall } \tag midi { bf\prall } a16 g8) |
    
    \barNumberCheck 73
    r16 g'( bf d g bf |
    a8-.) d-. a-. |
    r16 g,( bf cs e! g |
    f8-.) d'-. a-. |
    r16 g,( bf d g bf |
    a8-.) d-. a-. |
    r16 g,( bf cs e g |
    f8-.) d'-. a-. |
    
    \barNumberCheck 81
    r16 bf( g e cs bf |
    a8-.) a'-. f-. |
    r16 g( e cs g e |
    f8-.) f'-. d-. |
    r16 e( cs bf g e |
    f16 f' d a f d) |
    r16 e'( cs bf g e |
    f16 f' d a f d) |
    
    \barNumberCheck 89
    r16 e'-\slurShapeG ( cs bf g e |
    f16 d' a f d a' |
    bf16 g e cs g' bf |
    a16 f d a f' a |
    g16 e cs g e' g) |
    \clef bass f,16-\slurShapeH ( d a' f d' f, |
    g16 e cs' g e' g,) |
    f16-\slurShapeH ( d a' f d' f, |
    
    \barNumberCheck 97
    g16 e cs' g e' g,) |
    \clef treble cs16( a e' cs g' e |
    f16 d a' f d' f,) |
    cs'16-\slurShapeI ( a e' cs g' e |
    f16 d a' f d' f,) |
    cs16-\slurShapeJ ( a e' cs g' e |
    f16 d a' f d' f,) |
    cs16( a e' cs g' e |
    
    \barNumberCheck 105
    f16 d cs' a d a |
    g16-.) a32-\slurShapeL ( bf a16 g f e |
    f d g e bf' d,) |
    cs16-\slurShapeK ( a e' cs g' e |
    f16 d a' f d' f,) |
    cs16-\slurShapeK ( a e' cs g' e |
    f16 d a' f d' f,) |
    cs16( a e' cs g' e |
    
    \barNumberCheck 113
    f16 d cs' a d a |
    g16-.) a32( bf a16 g f e |
    d' c! bf a gs a |
    e f fs g! a g |
    f!8)\prall e16( f d e |
    f16 g) e(\prall d e cs |
    d16 c! bf a gs a |
    e16 f fs g! a g |
    
    \barNumberCheck 121
    f8)\prall e16( f d e |
    f16 g) e(\prall d e cs) |
    \appoggiatura { cs16 } d4 r8 |
  }
}

leftHand = \relative {
  \global
  \clef bass
  \repeat volta 2 {
    <d' f>4 <cs e>8-. |
    <d f>4 <bf d e>8-. |
    <g d' e>4 <a cs d e>8-. |
    <d f>4 <bf d e>8-. |
    <g d' e>4 <a cs d e>8-. |
    d8( e f |
    g8 a) a,-. |
    d,8( e f |
    
    \barNumberCheck 9
    g8 a) a,-. |
    d,8( e f |
    g8 a) a,-. |
    d4 r8 |
    \addStaccato {
      \clef treble <d'' f>8 q q |
      <d g>8 q q |
      <cs e g>8 q q |
      <d f a>8 q q |
      
      \barNumberCheck 17
      <d f>8 q q |
      <d g>8 q q |
      <cs e g>8 q q |
      <d f a>8 q q |
      <b d e gs a>8 q q |
      <c! e a>8 q q |
      \clef bass <gs b d e>8 q q |
      <a c e>8 q q |
      
      \barNumberCheck 25
      <d f>8 q q |
      <c e>8 q q |
      <gs b d>8 q q |
      a16 r c r a r |
      b16 r d r b r |
      c16 r e r c r |
      d16 r f r d r |
      e16 r gs r e r |
      
      \barNumberCheck 33
      a,16 r c r a r |
      b16 r d r b r |
      c16 r e r c r |
      d16 r f r d r |
      \clef treble e16 r gs r e r |
      a16 r c r a r |
      e16 r gs r e r |
      a16 r c r a r |
      
      \barNumberCheck 41
      e16 r gs r e r |
      a16 r b r c r |
    }
    << { <d, d'>8_. <a' c>( b) } \\ { s8 e,4 } >> |
    \addStaccato {
      a16 r c r a r |
      e16 r gs r e r |
      a16 r c r a r |
      e16 r gs r e r |
      a16 r b r c r |
    }
    
    \barNumberCheck 49
    << { <d, d'>8_. <a' c>( b) } \\ { s8 e,4 } >> |
    a,4 a'8( |
    gs8-.) fs-. e-. |
    \clef bass a,8( b c |
    d8 e) e,-. |
    a,4 a'8( |
    gs8-.) fs-. e-. |
    a,8( b c |
    
    \barNumberCheck 57
    d8 e) e,-. |
    a4 r8 |
  }
  \repeat volta 2 {
    <a' d e>4 <gs d' e>8-. |
    <a d e>4 <gs d' e>8-. |
    <a d e>4 <gs d' e>8-. |
    <a d e>4 \clef treble  <cs g'! a>8-. |
    <d g a>4 <cs g' a>8-. |
    <d g a>4 <cs g' a>8-. |
    
    \barNumberCheck 65
    <d f a>4 <fs a>8-. |
    <g bf>4 <fs a>8-. |
    <g bf>4 <fs a>8-. |
    g8( a bf |
    \clef bass c,8 d) d,-. |
    g8( a bf |
    c,8 d) d,-. |
    g4 r8 |
    
    \barNumberCheck 73
    \addStaccato {
      <g' bf d>8 q q |
      <f a d>8 q q |
      <e! g a cs>8 q q |
      <d f a d>8 q q |
      <g bf d>8 q q |
      <f a d>8 q q |
      <e g a cs>8 q q |
      <d f a d>8 q q |
      
      \barNumberCheck 81
      <e g a cs>8 q q |
      <f a d>8 q q |
      <cs g' a>8 q q |
      <d f a>8 q q |
    }
    <g d' e>4 <a cs d e>8-. |
    <d, a' d>4 <f a d>8-. |
    <g d' e>4 <a cs d e>8-. |
    <d, a' d>4 <f a d>8-. |
    
    \barNumberCheck 89
    <g d' e>4 <a cs d e>8-. |
    d,8( e f |
    \addStaccato {
      <g bf>8) q q |
      <f a>8 q q |
      <e g>8 q q |
      d16 r f r d r |
      e16 r g r e r |
      d16 r f r d r |
      
      \barNumberCheck 97
      e16 r g r e r |
      a16 r cs r a r |
      d16 r f r d r |
      \clef treble a'16 r cs r a r |
      d16 r f r d r |
      a16 r cs r a r |
      d16 r f r d r |
      a16 r cs r a r |
    }
    
    \barNumberCheck 105
    d,8( e f |
    g8 a) a,-. |
    \addStaccato {
      d'16 r bf r g r |
      a16 r cs r a r |
      d16 r f r d r |
      a16 r cs r a r |
      d16 r f r d r |
      a16 r cs r a r |
    }
    
    \barNumberCheck 113
    d,8( e f |
    g8 a) a,-. |
    d4 d'8( |
    cs8-.) b-. a-. |
    d,8( e f |
    g a) \clef bass a,-.\noBeam |
    d,4 d'8( |
    cs8-.) b-. a-. |
    
    \barNumberCheck 121
    d,8( e f |
    g a) a,-. |
    <d, d'>4 r8 |
  }
}

dynamics = {
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s4.\p |
    s4. |
    s4.\cresc |
    s4.*2 |
    s4.\f |
    s4.*2 |
    
    \barNumberCheck 9
    s4.*4 |
    s4.\mf |
    s4.*3 |
    
    \barNumberCheck 17
    s4.\p |
    s4.*3 |
    s4.\f |
    s4. |
    s4.\dim |
    s4. |
    
    \barNumberCheck 25
    s4.*2 |
    s4.\p |
    s4. |
    s4.\cresc |
    s4.*2 |
    s4.-\tweak Y-offset #1 \f |
    
    \barNumberCheck 33
    s4.\p\cresc |
    s4.*3 |
    s4.\f |
    s4. |
    s4.\p |
    s4. |
    
    \barNumberCheck 41
    s4.\f |
    s4.*3 |
    s4.\p\cresc |
    s4.*3 |
    
    \barNumberCheck 49
    s4.\f |
    s4.*2 |
    s8 s4\p\cresc |
    s4.*3 |
    s4.-\tweak Y-offset #-2 \f |
    
    \barNumberCheck 57
    s4.*2 |
  }
  \repeat volta 2 {
    s4.\p |
    s4.\f |
    s4.*4 |
    
    \barNumberCheck 65
    s4.*8 |
    
    \barNumberCheck 73
    s4.\mf |
    s4. |
    s4.\p |
    s4. |
    s4.\mf |
    s4. |
    s4.\p |
    s4. |
    
    \barNumberCheck 81
    s4.\mf |
    s4.*3 |
    s4.\p\cresc |
    s4.*3 |
    
    \barNumberCheck 89
    s4.-\tweak Y-offset #1 \f |
    s4.*4 |
    s4.\p\cresc |
    s4.*2 |
    
    \barNumberCheck 97
    s4. |
    s4.\f |
    s4.*3 |
    s4.\p |
    s4. |
    s4.\f |
    
    \barNumberCheck 105
    s4.*3 |
    s4.\p\cresc |
    s4.*3 |
    s4.\f |
    
    \barNumberCheck 113
    s4.*4 |
    s8 s4\p\cresc |
    s4.*3 |
    
    \barNumberCheck 121
    s4.\f |
    s4.*2 |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegro" 4. = 80
    s4.*56
    
    \barNumberCheck 57
    \set Score.tempoHideNote = ##t
    s8 \tempo 4. = 72 s \tempo 4. = 66 s |
    \tempo 4. = 60 s4. |
  }
  \repeat volta 2 {
    \tempo 4. = 80
    s4.*6 |
    
    \barNumberCheck 65
    s4.*56 |
    
    \barNumberCheck 121
    s4. |
    \tag layout { s4.*2 | }
    \tag midi {
      \alternative {
        {
          s8 \tempo 4. = 72 s \tempo 4. = 66 s |
          \tempo 4. = 60 s4. |
        }
        {
          \tempo 4. = 69 s8 \tempo 4. = 60 s \tempo 4. = 54 s |
          \tempo 4. = 48 s8 \tempo 4. = 20 s4 |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s4.*6 \break
  s4.*7 \break
  s4.*7 \break
  s4.*7 \break
  s4.*6 \break
  s4.*6 \pageBreak
  
  % page 2
  s4.*6 \break
  s4.*6 \break
  s4.*7 \break
  s4.*7 \break
  s4.*7 \break
  s4.*8 \pageBreak
  
  % page 3
  s4.*8 \break
  s4.*7 \break
  s4.*7 \break
  s4.*7 \break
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
