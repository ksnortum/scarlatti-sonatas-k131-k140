%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.24"
\include "globals.ily"

\header { 
  title = "Sonata in E major"
  opus = "K.135"
  source = "https://vmirror.imslp.org/files/imglnks/usimg/b/bb/IMSLP626917-PMLP469920-Sonata_K._135_(as_L._224).pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'(
                        ((0 . 0) (0 . 0.5) (0 . 1) (0 . 1))
                        ((0 . 0) (2 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeB = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.25 . 0) (0.25 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeC = \shape #'(
                        ((0 . -1.5) (0 . -1) (0 . 0) (0 . 0))
                        ((0 . -2.5) (0 . -2.5) (0 . -2.5) (0 . -2.5))
                      ) \etc
slurShapeD = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0.25) (0 . 0.25))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeE = \shape #'((0 . -1) (0 . 0.5) (0 . 0) (0 . -1)) \etc
slurShapeF = \shape #'(
                        ((0 . 0) (0 . 0.5) (0 . 0.5) (0 . 0))
                        ((0 . -2.5) (0 . -2.5) (0 . -2.5) (0 . -2.5))
                      ) \etc
slurShapeG = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . -2.75) (0 . -2.75) (0 . -2.75) (0 . -2.75))
                      ) \etc

%
% Music
%

global = {
  \time 6/8
  \key e \major
}

rightHandUpper = \relative { 
  \repeat volta 2 {
    b''8( gs e  b gs e |
    b4.) r4 a''8-. |
    gs8(\prall fs e)  fs(\prall e ds) |
    e8( b gs  e b gs) |
    \clef bass b,4. r4 \clef treble a''8-. |
    gs8(\prall fs e)  fs(\prall e ds) |
    \appoggiatura { ds8 } e4. a'( |
    gs8 e b) <b ds fs>4.( |
    
    \barNumberCheck 9
    gs'8 e b) <b fs'a>4.( |
    gs'8 e b) <b ds fs>4.( |
    gs'8 e b) <b fs'a>4. |
    \acciaccatura { a'8 } gs( fs e)  b'( gs e |
    es8 fs b)  ds,( e b') |
    cs,8( ds b')  as,-\slurShapeA ( cs e |
    \voiceOne ds8 e fs \oneVoice gs bs, cs) |
    fs8( as, b!)  e( gs, as) |
    
    \barNumberCheck 17
    <b ds>( <cs e> <ds fs>~  q <cs e> <b ds>)~ |
    \override Parentheses.font-size = #-2
    \tag layout { \appoggiatura { q8 } \startParenthesis 
                  <\parenthesize as cs>4.~\prallprall } 
      \tag midi { \appoggiatura { <b ds>8 } <as cs>4.~\prall }
      \endParenthesis <\parenthesize as cs>8 r r | 
    r8 \voiceOne fs4 b8\rest g4 |
    b8\rest fs4 b8\rest g4 |
    b8\rest fs4 b8\rest g4 |
    fs8( gs! as  b4 cs8 |
    ds4.) e4( ds8)~ |
    \oneVoice \tag layout { \appoggiatura { <b ds>8 } \startParenthesis
                            <\parenthesize as cs>4.~\prallprall }
      \tag midi { \appoggiatura { <b ds>8 } <as cs>4.~\prall }
      \endParenthesis <\parenthesize as cs>8 r r |
    
    \barNumberCheck 25
    r8 \voiceOne fs'4 b,8\rest g'4 |
    b,8\rest fs'4 b,8\rest g'4 |
    b,8\rest cs'4 b,8\rest cs'4 |
    b,8\rest cs'4 b,8\rest cs'4 |
    b,8\rest cs'4 b,8\rest cs'4 |
    \oneVoice r8 <cs, cs'>4~ q8 <fs d'>( <e cs'> |
    <d b'>8 <cs as'>) <b b'>-.  <cs e>( <b d> <as cs> |
    b8-.)\noBeam \voiceOne fs'4 b,8\rest g'4 |
    
    \barNumberCheck 33
    b,8\rest fs'4 b,8\rest g'4 |
    b,8\rest cs'4 b,8\rest cs'4 |
    b,8\rest cs'4 b,8\rest cs'4 |
    b,8\rest cs'4 b,8\rest cs'4 |
    \oneVoice r8 <cs, cs'>4~ q8 <fs d'>( <e cs'> |
    <d b'>8 <cs as'>) <b b'>-.  <cs e>( <b d> <as cs> |
    b4) b'8-.  as16( gs! fs e ds! cs |
    ds16 b ds fs b8-.)  as16-\slurShapeB ( gs fs e ds cs |
    
    \barNumberCheck 41
    ds16 b ds fs b8-.)  as16( gs fs e ds cs |
    ds16 fs e ds cs b  cs ds e cs b as) |
    b16( fs ds b b'8-.)  as16( gs fs e ds cs |
    ds16 b ds fs b8-.)  as16( gs fs e ds cs |
    ds16 b ds fs b8-.)  as16( gs fs e ds cs |
    ds16 fs e ds cs b  cs ds e cs b as |
    b4) fs'8(  gs e) as-. |
    b8( fs) fs'(  gs e) as-. |
    
    \barNumberCheck 49
    b8( ds, b)  cs(\prall b as) |
    b8( ds, b)  cs(\prall b as) |
    \appoggiatura { as8 } b4 r8 r4 r8 |
  }
  \repeat volta 2 {
    \voiceOne fs'4( gs8 a!4 gs8 |
    fs4 gs8 a4 gs8 |
    \oneVoice <ds fs>8) <a' cs>( <gs b>  <fs a> <e gs> <ds fs>) |
    \voiceOne fs4.\( \grace { gs16( } gs4)\trill fs16 gs32 a |
    b4\)( cs8 d4 cs8 |
    
    \barNumberCheck 57
    b4 cs8 d4 cs8 |
    \oneVoice <gs b>8) <d' fs>( <cs e>  <b d> <a cs> <gs b>) |
    \stemDown <gs b>4.( 
      \tag layout { <\parenthesize a cs>4)\prallprall ^\trillNatural }
      \tag midi { <a cs>)\prall } r8 |
    cs'8( es, fs  b ds,! e |
    a8 gs fs) \grace { fs16( } \sdbII #1 #2 fs8.)(\trill \sdb #1 es16
      \tuplet 3/2 { fs gs a } |
    b8 ds, e!  a cs, ds |
    gs8 fs e) \grace { e16( } \sdbII #1 #2 e8.)(\trill \sdb #1 ds16
      \tuplet 3/2 { e fs gs } |
    a8 cs, ds  gs bs, cs |
    
    \barNumberCheck 65
    fs8 e ds) \grace { ds16( } \sdbII #1 #2 ds8.)(\trill \sdb #1 cs16
      \tuplet 3/2 { ds e fs } |
    gs8 bs, cs  fs as, b) |
    e8( fs gs  a! ds, cs) |
    cs8(\prall bs gs'  a ds, cs) |
    cs8(\prall bs gs'  a ds, cs) |
    cs8(\prall bs cs  ds e fs) |
    r8 es( fs) r \voiceOne <d b'>4 |
    b8\rest b'4 b,8\rest <d b'>4 |
    
    \barNumberCheck 73
    b8\rest b'4 b,8\rest <d b'>4 |
    \oneVoice r8 es( fs  gs a b~ |
    b8 a gs)  gs-\slurShapeD ( fs e!~ |
    e8 ds e  fs gs a) |
    r8 b4\prall r8 b4\prall |
    r8 b4\prall r8 b4\prall |
    r8 b4\prall r8 b4\prall |
    r8 b4\prall r8 b4\prall |
    
    \barNumberCheck 81
    r8 b4\prall r8 b4\prall |
    r8 b4\prall r8 b4\prall |
    r8 b4\prall r8 b4\prall |
    r8 b4\prall r8 \osp #'(0 . -1.75) b4(~\prall |
    b16 a gs fs e ds32 cs  b16 a gs fs e ds32 cs |
    b4)\prallprall \fermata r8 r4 r8 |
    \voiceOne b'8\rest <ds, fs>( <e g>) b'8\rest <fs a>( <e g>) |
    b'8\rest <ds, fs>( <e g>) b'8\rest \osp #'(0 . 2) <fs a>( <e g> |
    
    \barNumberCheck 89
    <ds fs>) \oneVoice <a' c>( <g b>  <fs a> <e g> <ds fs>) |
    \voiceOne r8 <gs! b>( <a c>)  r <b d>( <a c>) |
    r8 <gs b>( <a c>)  r <b d>( <a c> |
    <gs b>) <d' f>( <c e>  <b d> <a c> <gs b> |
    \oneVoice a8) a'( g) \voiceOne \acciaccatura { a } g( fs e~ |
    e8 ds e~  e fs e~ |
    e8 ds e~  e fs e~ |
    e8 ds e~  e fs e~ |
    
    \barNumberCheck 97
    e8 ds e \oneVoice fs gs a |
    b8 gs e)  fs(\prall e ds) |
    b'16( a gs fs e fs32 gs  fs8-.) e-. ds-. |
    b'16( a gs fs e fs32 gs  fs8-.) e-. ds-. |
    b'16( a gs fs e gs  fs e ds cs b a) |
    b'16( a gs fs e gs  fs e ds cs b a) |
    b'16( a gs fs e gs  fs e ds cs b a |
    gs8 b) gs'-.  fs(\prall e) ds-. |
    
    \barNumberCheck 105
    e8( e,) e'-.  ds16( cs b a gs fs |
    gs16 e gs b e8-.)  ds16( cs b a gs fs |
    gs16 e gs b e8-.)  ds16( cs b a gs fs |
    gs16 a b gs fs e  fs gs a fs e ds |
    e4) b'8(  cs a) ds-. |
    e8( b') e,-.  fs(\prall e) ds-. |
    e4-> b,8(  cs a) ds-. |
    e8( b') e,-.  fs(\prall e) ds-. |
    
    \barNumberCheck 113
    \appoggiatura { ds8 } e4 r8 r4 r8 |
  }
}

rightHandLower = \relative {
  \repeat volta 2 {
    s2.*8 |
    
    \barNumberCheck 9
    s2.*6 |
    \voiceFour b'4. s |
    s2. |
    
    \barNumberCheck 17
    s2.*2 |
    s8 cs,( ds) s e( ds) |
    s8 cs( ds) s e( ds) |
    s8 cs( ds) s e( ds) |
    cs4.(~ cs8 ds e |
    fs8 e fs  gs as b8) |
    s2. |
    
    \barNumberCheck 25
    s8 cs( d) s e( d) |
    s8 cs( d) s e( d) |
    s8 cs( d) s e( d) |
    s8 cs( d) s e( d) |
    s8 cs( d) s e( d) |
    s2.*2 |
    s8 cs( d) s e( d) |
    
    \barNumberCheck 33
    s8 cs( d) s e( d) |
    s8 cs( d) s e( d) |
    s8 cs( d) s e( d) |
    s8 cs( d) s e( d) |
    s2.*4 |
    
    \barNumberCheck 41
    s2.*8 |
    
    \barNumberCheck 49
    s2.*3 |
  }
  \repeat volta 2 {
    ds,8( b e  fs b, e |
    ds8 b e  fs b, e |
    \hideNoteHead ds8) s4 s4. |
    \override Parentheses.font-size = #-2
    \startParenthesis \parenthesize ds4.( \endParenthesis \parenthesize e) |
    gs8( e a  b e, a |
    
    \barNumberCheck 57
    gs8 e a  b e, a |
    \hideNoteHead gs8) s4 s4. |
    s2.*6 |
    
    \barNumberCheck 65
    s2.*6 |
    s4. s8 gs'( fs) |
    s8 es( fs)  s gs( fs) |
    
    \barNumberCheck 73
    s8 es( fs)  s gs( fs) |
    s2.*7 |
    
    \barNumberCheck 81
    s2.*6 |
    b,,4.( c |
    b4. c |
    
    \barNumberCheck 89
    b8) s4 s4. |
    e4.( f |
    e4. f |
    e8) s4 s4. |
    s4. c'-\slurShapeF ( |
    b4. c |
    b4. c |
    b4. c |
    
    \barNumberCheck 97
    b8) s4 s4. |
    s2.*7 |
    
    \barNumberCheck 105
    s2.*8 |
    
    \barNumberCheck 113
    s2. |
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
    s2.*16 |
    
    \barNumberCheck 17
    s2.*2 |
    \voiceThree r8 as( b)  r cs( b) |
    r8 as( b)  r cs( b) |
    r8 as( b)  r cs( b) |
    as4. b |
    s2.*2 |
    
    \barNumberCheck 25
    \clef treble r8 as'( b) r cs( b) |
    r8 as( b) r cs( b) |
    r8 as( b) r cs( b) |
    r8 as( b) r cs( b) |
    r8 as( b) r cs( b) |
    s2.*2 |
    r8 as( b) r cs( b) |
    
    \barNumberCheck 33
    r8 as( b) r cs( b) |
    r8 as( b) r cs( b) |
    r8 as( b) r cs( b) |
    r8 as( b) r cs( b) |
    s2.*4 |
    
    \barNumberCheck 41
    s2.*7 |
    \clef bass b,2. |
    
    \barNumberCheck 49
    b4. s |
    s2.*2 |
  }
  \repeat volta 2 {
    s2.*5 |
    
    \barNumberCheck 57
    s2.*8 |
    
    \barNumberCheck 65
    s2.*2 |
    \oneVoice cs8( ds e)~ \voiceThree e fs( e)~ |
    e8 ds( e)~  e fs( e)~ |
    e8 ds( e)~  e fs( e)~ |
    e8 ds( cs \oneVoice bs as gs) |
    \clef treble \voiceThree b'8\rest gs( a!)~  a b( a)~ |
    a8 gs( a)~  a b( a)~ |
    
    \barNumberCheck 73
    a8 gs( a)~  a b( a)~ |
    a8 \osp #'(0 . 2) gs( fs  es ds! cs |
    \hideNoteHead fs,8) s4 s4. |
    s2.*5 |
    
    \barNumberCheck 81
    s2.*8 |
    
    \barNumberCheck 89
    s2.*4 |
    a4. a'4( g8)~ |
    g8 fs( g)~  g a( g)~ |
    g8 fs( g)~  g a( g)~ |
    g8 fs( g)~  g a( g) |
    
    \barNumberCheck 97
    s2.*16 |
    
    \barNumberCheck 113
    s2. |
  }
}

leftHandLower = \relative {
  \repeat volta 2 {
    <e, b' e>4.\arpeggio r4 r8 |
    \clef treble \osp #'(0 . 2.5) a'''( fs ds  a fs ds |
    e4 gs8) \clef bass a,4( b8) |
    e,4 r8 r4 r8 |
    a'8( fs ds  a fs ds |
    e4 gs8) a4( b8) |
    e,4. \clef treble \osp #'(0 . 2.5) fs''8( ds b |
    e,4.) a8( fs b, |
    
    \barNumberCheck 9
    e4.) fs8( ds b |
    e4.) a8( fs b, |
    e4.) \osp #'(0 . 1) fs8_( ds b |
    \clef bass e,4.) <e' gs>( |
    <ds fs>4. <cs e> |
    <b fs'>4.) <fs cs' e>( |
    b4.) e( |
    <ds fs>4. <cs e>) |
    
    \barNumberCheck 17
    b4.( e, |
    <fs, fs'>4.~ q8) r r |
    \voiceTwo fs'4.( e |
    fs4. e |
    fs4. e |
    \osp #'(-1.5 . -1.5) fs4)( e8 ds4 cs8 |
    \oneVoice <b b'>4.) \osp #'(-2.5 . 0) <e b'>_( |
    \override Parentheses.font-size = #-2
    \startParenthesis <fs, \parenthesize fs'>4.)~ \endParenthesis
      <fs \parenthesize fs'>8 r r |
    
    \barNumberCheck 25
    \clef treble \voiceTwo fs''4.( e |
    fs4. e |
    fs4. e |
    fs4. e |
    fs4. e) |
    % Second beat, d natural according to an urtext
    \oneVoice fs4( e8 d4 fs8 |
    g4) fs8-. e4( fs8 |
    b,8-.)\noBeam \voiceTwo fs'4( e4. |
    
    \barNumberCheck 33
    fs4. e |
    fs4. e |
    fs4. e |
    fs4. e) |
    \oneVoice fs4( e8 d4 fs8 |
    g4) fs8-. e4( fs8) |
    \clef bass b,,8( b') ds!-.  \stemDown fs,,-. fs'-. as-. |
    b,8( b') ds-.  fs,,-. fs'-. as-. |
    
    \barNumberCheck 41
    b,8( b') ds-.  fs,,-. fs'-. as-. |
    b4( ds,8) e4( fs8) |
    b,8( b') ds-.  fs,,-. fs'-. as-. |
    b,8( b') ds-.  fs,,-. fs'-. as-. |
    b,8( b') ds-.  fs,,-. fs'-. as-. |
    b4( ds,8) e4( fs8) |
    \stemNeutral \osp #'(0 . -0.5) b,8( cs ds  e4) <cs e>8-. |
    \voiceTwo \osp #'(0.5 . 0.5) <ds fs>4( b8 <e gs>4) <cs e>8-. |
    
    \barNumberCheck 49
    \osp #'(-2.5 . -2.5) ds4( gs8) \oneVoice e4( fs8) |
    \osp #'(02.5 . 0) b,4( ds8) e4( fs8) |
    b,4 r8 r4 r8 |
  }
  \repeat volta 2 {
    <b, b'>2. |
    <b b'>2. |
    <b b'>2.( |
    e4) r8 r4 r8 |
    <e e'>2. |
    
    \barNumberCheck 57
    <e e'>2. |
    <e e'>2.( |
    a4.) r4 r8 |
    \clef treble \osp #'(-2.5 . 0) <a'' cs>4._( <gs b> |
    <fs a>4.) \osp #'(-2.5 . 0) <a cs>_( |
    <gs b>4. <fs a> |
    <e gs>4.) <gs b>( |
    <fs a>4. <e gs> |
    
    \barNumberCheck 65
    <ds fs>4.) <fs a>( |
    <e gs>4. <ds fs>) |
    \clef bass s4. \voiceTwo fs,-\slurShapeC ( |
    gs4. fs |
    gs4. fs |
    gs4) d8\rest s4. |
    \clef treble cs'4.( b |
    cs4. b |
    
    \barNumberCheck 73
    cs4. b |
    cs4) r8 s4. |
    \oneVoice fs,8-. fs'( gs  a b cs |
    b,8) b'-\slurShapeE ( cs  ds cs b |
    \addStaccato {
      e,8) e' gs  ds, ds' fs |
      cs,8 cs' e  b, b' ds |
      a,8 a' cs  gs, gs' b |
      \clef bass fs,8 fs' a  e, e' gs |
      
      \barNumberCheck 81
      ds,8 ds' fs  cs, cs' e |
      b,8 b' ds  a, a' cs |
      gs,8 gs' b  fs, fs' a |
    }
    e,8-. e'-. gs-. b,,4.~ |
    b4. r4 r8 |
    b4->\fermata r8 r4 r8 |
    b'4.( a |
    b4. a |
    
    \barNumberCheck 89
    b4.) <b fs' a> |
    e4.( d |
    e4. d |
    e4.) <e b' d>_( |
    \voiceTwo a2.) |
    b4.-\slurShapeG ( a |
    b4. a |
    b4. a |
    
    \barNumberCheck 97
    b4.) \clef treble \oneVoice b'4( a8 |
    gs4 cs8) \osp #'(2.5 . 0) a4( b8) |
    \osp #'(2 . 2) gs4( cs8 a4) b8-. |
    \osp #'(2 . 2) gs4( cs8 a4) b8-. |
    \clef bass e,,8( e') gs-.  b,,-. b'-. ds-. |
    e,8( e') gs-.  b,,-. b'-. ds-. |
    e,8( e') gs-.  b,,-. b'-. ds-. |
    e4 gs,8-. a4 b8-. |
    
    \barNumberCheck 105
    e,,8( e') gs-.  b,-. b'-. ds-. |
    e,,8( e') gs-.  b,-. b'-. ds-. |
    e,,8( e') gs-.  b,-. b'-. ds-. |
    e4 gs,8-. a4 b8-. |
    e,8( fs gs  a4) fs8-. |
    gs4 cs8-. a4 b8-. |
    e,8( fs gs  a,4) fs8-. |
    gs4 cs8-. a4 b8-. |
    
    \barNumberCheck 113
    e,4 r8 r4 r8 |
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
    s2.\f |
    s2.*5 |
    s4. s\p |
    s2. |
    
    \barNumberCheck 9
    s2.*8 |
    
    \barNumberCheck 17
    s2.*2 |
    s2.-\tweak Y-offset #-5.5 \p |
    s2.*2 |
    s2.\cresc |
    s4. s\mf |
    s4.-\tweak Y-offset #1 \> s\! |
    
    \barNumberCheck 25
    s2.\p |
    s2. |
    s2.\mf |
    s2.*2 |
    s2.\f |
    s2. |
    s8 s4\p s4. |
    
    \barNumberCheck 33
    s2. |
    s2.\mf |
    s2.*2 |
    s2.\f |
    s2.*3 |
    
    \barNumberCheck 41
    s2.*2 |
    s2.\mf |
    s2.*3 |
    s4-\tweak Y-offset #-1 \> s8-\tweak Y-offset #-1 \p s4. |
    s2.\cresc |
    
    \barNumberCheck 49
    s2.\f |
    s2.*2 |
  }
  \repeat volta 2 {
    s4.\p\< s4\> s8\! |
    s4.\< s4\> s8\! |
    s8 s4-\tweak Y-offset #1.5 \> s4 s8\! |
    s4. s4-\tweak Y-offset #1.5 \< s16. s32\! |
    s4.-\tweak Y-offset #1 \p\< s4\> s8\! |
    
    \barNumberCheck 57
    s4.\< s4\> s8\! |
    s4.\> s4 s8\! |
    s4.\> s\! |
    s2.\p |
    s4. s4\< \tuplet 3/2 { s8 s16\! } |
    s4.\> s4 s8\! |
    s4. s4\< \tuplet 3/2 { s8 s16\! } |
    s4.-\tweak Y-offset #-3 \> s4 s8\! |
    
    \barNumberCheck 65
    s4. s4-\tweak Y-offset #-3 \< \tuplet 3/2 { s8 s16\! } |
    s4.-\tweak Y-offset #-3 \> s4 s8\! |
    s4.\< s4\> s8\! |
    s8. s\< s4\> s8\! |
    s8. s\< s4\> s8\! |
    s2. |
    s2.-\tweak Y-offset #-0.5 \cresc |
    s2. |
    
    \barNumberCheck 73
    s2. |
    s4.\mf\< s4 s8\! |
    s2. |
    s4. s4\> s8\! |
    s8\p s4\cresc s4. |
    s2.*2 |
    s2.\f |
    
    \barNumberCheck 81
    s2.*6 |
    s2.-\tweak Y-offset #-2 \p |
    s2. |
    
    \barNumberCheck 89
    s8 s4\> s s8\! |
    s2.*2 |
    s8 s4\> s s8\! |
    s4. s-\tweak X-offset #-2 \mf |
    s2.*3 |
    
    \barNumberCheck 97
    s8 s4-\tweak Y-offset #1 \< s s8\! |
    s4-\tweak Y-offset #1 \> s8\! s4. |
    s16\p s\cresc s4 s4. |
    s2. |
    s2.\f |
    s2.*3 |
    
    \barNumberCheck 105
    s4\> s8\p s4. |
    s4. s\cresc |
    s2.*2 |
    s4\f\> s8\p s4.\cresc |
    s2. |
    s2.\f |
    s2. |
    
    \barNumberCheck 113
    s2. |
  }
}

pedal = {
  \repeat volta 2 {
    s2.-\tweak Y-offset #-1 \sd |
    \tag layout { s2.\sd } \tag midi { s\sud } |
    s2.\su |
    s2. |
    s2.\sd |
    s2.\su |
    s4. s\sd |
    s4.\su s\sd |
    
    \barNumberCheck 9
    s4.-\tweak Y-offset #-1 \su s\sd |
    s4.\su s\sd |
    s4.\su s\sd |
    s2.\su |
    s2.*4 |
    
    \barNumberCheck 17
    s2.*32 |
    
    \barNumberCheck 49
    s2.*3 |
  }
  \repeat volta 2 {
    s2.*5 |
    
    \barNumberCheck 57
    s2.*56 |
    
    \barNumberCheck 113
    s2. |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegro" 4. = 120
    s2.*48 |
    
    \barNumberCheck 49
    s2. |
    \set Score.tempoHideNote = ##t
    \tempo 4. = 112 s4. \tempo 4. = 104 s |
    \tempo 4. = 80 s8 \tempo 4. = 40 s \tempo 4. = 120 s s4. |
  }
  \repeat volta 2 {
    \tempo 4. = 120
    s2.*5 |
    
    \barNumberCheck 57
    s2.*24 |
    
    \barNumberCheck 81
    s2.*5 |
    \tempo 4. = 40 s4 \tempo 4. = 120 s8 s4. |
    s2.*2 |
    
    \barNumberCheck 89
    s2.*16 |
    
    \barNumberCheck 105
    s2.*7 |
    \tag layout { s2.*2 | }
    \tag midi {
      \alternative {
        {
          \tempo 4. = 112 s4. \tempo 4. = 104 s |
          
          \barNumberCheck 113
          \tempo 4. = 80 s8 \tempo 4. = 40 s \tempo 4. = 120 s s4. |
        }
        {
          \tempo 4. = 108 s4. \tempo 4. = 96 s |
          \tempo 4. = 60 s8 \tempo 4. = 20 s \tempo 4. = 120 s s4. |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s2.*4 \break
  s2.*5 \break
  s2.*5 \break
  s2.*5 \break
  s2.*5 \break
  s2.*5 \pageBreak
  
  % page 2 
  s2.*4 \break
  s2.*4 \break
  s2.*3 \break
  s2.*3 \break
  s2.*3 \break
  s2.*5 \pageBreak
  
  % page 3
  s2.*6 \break
  s2.*6 \break
  s2.*6 \break
  s2.*6 \break
  s2.*6 \break
  s2.*5 \pageBreak
  
  % page 4
  s2.*5 \break
  s2.*5 \break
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
