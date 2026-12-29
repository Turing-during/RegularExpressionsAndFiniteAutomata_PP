module Main where

import IC.TestSuite

import Examples
import Regex

main :: IO ()
main = runTests tests

tests :: [TestGroup]
tests = [ testGroup "accepts" acceptsTests
        , testGroup "makeNDA" makeNDATests
        , testGroup "makeDA" makeDATests
        ]

-------- Part II: functions on NDAs --------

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
