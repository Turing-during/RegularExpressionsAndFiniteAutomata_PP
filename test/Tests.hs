module Main where

import IC.TestSuite

import Data.Map qualified as Map
import Data.Set qualified as Set

import Examples
import Regex

main :: IO ()
main = runTests tests

tests :: [TestGroup]
tests = [ testGroup "simplify" simplifyTests
        , testGroup "startState" startStateTests
        , testGroup "terminalStates" terminalStatesTests
        , testGroup "transitions" transitionsTests
        , testGroup "isTerminal" isTerminalTests
        , testGroup "transitionsFrom" transitionsFromTests
        , testGroup "labels" labelsTests
        , testGroup "accepts" acceptsTests
        , testGroup "makeNDA" makeNDATests
        , testGroup "groupTransitions" groupTransitionsTests
        , testGroup "makeDA" makeDATests
        , testGroup "makeDA determinism" deterministicTests
        ]

-------- Part I: basics --------

simplifyTests =
  [ simplify Null --> Null
  , simplify (Term 'a') --> Term 'a'
  , simplify re3 --> re3
  , simplify (Plus (Term 'a'))
      --> Seq (Term 'a') (Rep (Term 'a'))
  , simplify (Opt (Term 'a')) --> Alt (Term 'a') Null
  , simplify re5
      --> Seq (Alt (Seq (Term 'a') (Term 'b')) Null)
              (Seq (Term 'd') (Rep (Term 'd')))
  , simplify (Rep (Alt (Plus (Term 'a')) (Term 'b')))
      --> Rep (Alt (Seq (Term 'a') (Rep (Term 'a')))
                   (Term 'b'))
  , simplify (Plus (Seq (Opt (Term 'a')) (Term 'b')))
      --> Seq (Seq (Alt (Term 'a') Null) (Term 'b'))
              (Rep (Seq (Alt (Term 'a') Null) (Term 'b')))
  ]

-------- Part II: functions on NDAs --------

startStateTests =
  [ startState nda1 --> 1
  , startState da --> 0
  ]

terminalStatesTests =
  [ terminalStates nda1 --> Set.fromList [2]
  , terminalStates da4 --> Set.fromList [2, 3]
  ]

transitionsTests =
  [ transitions da2
      --> Set.fromList [(1, 2, C 'x'), (2, 2, C '\'')]
  , transitions da4
      --> Set.fromList [(1, 2, C 'a'), (2, 3, C 'a')]
  ]

isTerminalTests =
  [ isTerminal 2 nda1 --> True
  , isTerminal 2 da4 --> True
  , isTerminal 3 da4 --> True
  , isTerminal 1 da4 --> False
  , isTerminal 5 nda2 --> False
  ]

transitionsFromTests =
  [ transitionsFrom 5 ndaFigure
      --> Set.fromList [(5, 7, Eps), (5, 9, Eps)]
  , transitionsFrom 10 nda3
      --> Set.fromList [(10, 6, C 'b')]
  , transitionsFrom 2 nda1 --> Set.empty
  , transitionsFrom 99 nda1 --> Set.empty
  ]

labelsTests =
  [ labels Set.empty --> Set.empty
  , labels (Set.fromList [(1, 2, Eps)]) --> Set.empty
  , labels (Set.fromList [(1, 2, C 'a'), (2, 3, C 'a')])
      --> Set.fromList [C 'a']
  , labels (transitions nda3)
      --> Set.fromList [C 'a', C 'b', C 'c']
  ]

acceptsTests =
  [ accepts ndaFigure "" --> False
  , accepts ndaFigure "c" --> True
  , accepts ndaFigure "d" --> False
  , accepts ndaFigure "ac" --> True
  , accepts ndaFigure "abababc" --> True
  , accepts nda1 "x1" --> True
  , accepts nda1 "y" --> False
  , accepts nda1 "y2" --> True
  , accepts nda2 "x" --> True
  , accepts nda2 "" --> False
  , accepts nda2 "x'''" --> True
  , accepts nda3 "aaaaa" --> False
  , accepts nda3 "abababacacab" --> False
  , accepts nda3 "ab" --> True
  , accepts nda3 "abc" --> True
  , accepts nda3 "ac" --> False
  , accepts nda4 "" --> False
  , accepts nda4 "a" --> True
  , accepts nda4 "aa" --> True
  , accepts nda4 "aaaaa" --> False
  , accepts nda5 "" --> False
  , accepts nda5 "ababd" --> False
  , accepts nda5 "abd" --> True
  , accepts nda5 "d" --> True
  ]

-------- Part III: constructing an NDA --------

makeNDATests =
  [ accepts (makeNDA reFigure) "" --> False
  , accepts (makeNDA reFigure) "c" --> True
  , accepts (makeNDA reFigure) "d" --> False
  , accepts (makeNDA reFigure) "ac" --> True
  , accepts (makeNDA reFigure) "abababc" --> True
  , accepts (makeNDA re1) "x1" --> True
  , accepts (makeNDA re1) "y" --> False
  , accepts (makeNDA re1) "y2" --> True
  , accepts (makeNDA re2) "x" --> True
  , accepts (makeNDA re2) "" --> False
  , accepts (makeNDA re2) "x'''" --> True
  , accepts (makeNDA re3) "aaaaa" --> False
  , accepts (makeNDA re3) "abababacacab" --> False
  , accepts (makeNDA re3) "ab" --> True
  , accepts (makeNDA re3) "abc" --> True
  , accepts (makeNDA re3) "ac" --> False
  , accepts (makeNDA re4) "" --> False
  , accepts (makeNDA re4) "a" --> True
  , accepts (makeNDA re4) "aa" --> True
  , accepts (makeNDA re4) "aaaaa" --> False
  , accepts (makeNDA re5) "" --> False
  , accepts (makeNDA re5) "ababd" --> False
  , accepts (makeNDA re5) "abd" --> True
  , accepts (makeNDA re5) "d" --> True
  ]

-------- Part IV: deterministic automata --------

groupTransitionsTests =
  [ groupTransitions Set.empty --> Map.empty
  , groupTransitions (Set.fromList [(2, 2, Eps)])
      --> Map.empty
  , groupTransitions (transitions nda3)
      --> Map.fromList [ (C 'a', Set.fromList [9])
                       , (C 'b', Set.fromList [6])
                       , (C 'c', Set.fromList [8]) ]
  , groupTransitions (transitions nda4)
      --> Map.fromList [(C 'a', Set.fromList [2, 6])]
  ]

makeDATests =
  [ accepts (makeDA ndaFigure) "" --> False
  , accepts (makeDA ndaFigure) "c" --> True
  , accepts (makeDA ndaFigure) "d" --> False
  , accepts (makeDA ndaFigure) "ac" --> True
  , accepts (makeDA ndaFigure) "abababc" --> True
  , accepts (makeDA nda1) "x1" --> True
  , accepts (makeDA nda1) "y" --> False
  , accepts (makeDA nda1) "y2" --> True
  , accepts (makeDA nda2) "x" --> True
  , accepts (makeDA nda2) "" --> False
  , accepts (makeDA nda2) "x'''" --> True
  , accepts (makeDA nda3) "aaaaa" --> False
  , accepts (makeDA nda3) "abababacacab" --> False
  , accepts (makeDA nda3) "ab" --> True
  , accepts (makeDA nda3) "abc" --> True
  , accepts (makeDA nda3) "ac" --> False
  , accepts (makeDA nda4) "" --> False
  , accepts (makeDA nda4) "a" --> True
  , accepts (makeDA nda4) "aa" --> True
  , accepts (makeDA nda4) "aaaaa" --> False
  , accepts (makeDA nda5) "" --> False
  , accepts (makeDA nda5) "ababd" --> False
  , accepts (makeDA nda5) "abd" --> True
  , accepts (makeDA nda5) "d" --> True
  ]

deterministicTests =
  [ isDeterministic (makeDA ndaFigure) --> True
  , isDeterministic (makeDA nda1) --> True
  , isDeterministic (makeDA nda2) --> True
  , isDeterministic (makeDA nda3) --> True
  , isDeterministic (makeDA nda4) --> True
  , isDeterministic (makeDA nda5) --> True
  ]

{-|
Checks that there are no @Eps@ transitions, and that no
state has two transitions with the same label.
-}
isDeterministic :: Automaton -> Bool
isDeterministic (_, _, ts) =
  all (\(_, _, label) -> label /= Eps) ts
    && Set.size (Set.map (\(s, _, label) -> (s, label)) ts)
         == Set.size ts
