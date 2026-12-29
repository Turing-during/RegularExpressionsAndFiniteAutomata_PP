module Examples where

import Data.Set qualified as Set

import Regex (RE(..), Label(..), Automaton)

-- Regular expressions

-- (a|b)*c
reFigure :: RE
reFigure = Seq (Rep (Alt (Term 'a') (Term 'b'))) (Term 'c')

-- (x|y)(1|2)
re1 :: RE
re1 = Seq (Alt (Term 'x') (Term 'y'))
          (Alt (Term '1') (Term '2'))

-- x'*
re2 :: RE
re2 = Seq (Term 'x') (Rep (Term '\''))

-- (ab|c)*
re3 :: RE
re3 = Rep (Alt (Seq (Term 'a') (Term 'b')) (Term 'c'))

-- (a|)a
re4 :: RE
re4 = Seq (Alt (Term 'a') Null) (Term 'a')

-- (ab)?d+
re5 :: RE
re5 = Seq (Opt (Seq (Term 'a') (Term 'b')))
          (Plus (Term 'd'))

-- (a|b)a*b
re :: RE
re = Seq (Alt (Term 'a') (Term 'b'))
         (Seq (Rep (Term 'a')) (Term 'b'))

-- Non-deterministic automata

-- (a|b)*c
ndaFigure :: Automaton
ndaFigure = (1, Set.singleton 2, Set.fromList
  [ (1, 3, Eps), (1, 5, Eps), (3, 4, Eps), (4, 2, C 'c')
  , (5, 7, Eps), (5, 9, Eps), (6, 3, Eps), (6, 5, Eps)
  , (7, 8, C 'a'), (8, 6, Eps), (9, 10, C 'b'), (10, 6, Eps)
  ])

-- (x|y)(1|2)
nda1 :: Automaton
nda1 = (1, Set.singleton 2, Set.fromList
  [ (1, 5, Eps), (1, 7, Eps), (3, 4, Eps), (4, 9, Eps)
  , (4, 11, Eps), (5, 6, C 'x'), (6, 3, Eps), (7, 8, C 'y')
  , (8, 3, Eps), (9, 10, C '1'), (10, 2, Eps)
  , (11, 12, C '2'), (12, 2, Eps)
  ])

-- x'*
nda2 :: Automaton
nda2 = (1, Set.singleton 2, Set.fromList
  [ (1, 3, C 'x'), (3, 4, Eps), (4, 2, Eps), (4, 5, Eps)
  , (5, 6, C '\''), (6, 2, Eps), (6, 5, Eps)
  ])

-- (ab|c)*
nda3 :: Automaton
nda3 = (1, Set.singleton 2, Set.fromList
  [ (1, 2, Eps), (1, 3, Eps), (3, 5, Eps), (3, 7, Eps)
  , (4, 2, Eps), (4, 3, Eps), (5, 9, C 'a'), (6, 4, Eps)
  , (7, 8, C 'c'), (8, 4, Eps), (9, 10, Eps), (10, 6, C 'b')
  ])

-- (a|)a
nda4 :: Automaton
nda4 = (1, Set.singleton 2, Set.fromList
  [ (1, 5, Eps), (1, 7, Eps), (3, 4, Eps), (4, 2, C 'a')
  , (5, 6, C 'a'), (6, 3, Eps), (7, 8, Eps), (8, 3, Eps)
  ])

-- (ab)?d+
nda5 :: Automaton
nda5 = (1, Set.singleton 2, Set.fromList
  [ (1, 5, Eps), (1, 7, Eps), (3, 4, Eps), (4, 11, C 'd')
  , (5, 9, C 'a'), (6, 3, Eps), (7, 8, Eps), (8, 3, Eps)
  , (9, 10, Eps), (10, 6, C 'b'), (11, 12, Eps)
  , (12, 2, Eps), (12, 13, Eps), (13, 14, C 'd')
  , (14, 2, Eps), (14, 13, Eps)
  ])

nd :: Automaton
nd = (1, Set.singleton 4, Set.fromList
  [ (1, 2, C 'a'), (1, 3, C 'b'), (2, 3, Eps), (2, 4, C 'c')
  ])

nd' :: Automaton
nd' = (1, Set.singleton 4, Set.fromList
  [ (1, 2, Eps), (1, 3, C 'a'), (2, 4, C 'a'), (2, 4, C 'b')
  , (3, 4, C 'b'), (3, 4, Eps)
  ])

da :: Automaton
da = (0, Set.singleton 3, Set.fromList
  [ (0, 1, C 'a'), (0, 2, C 'a'), (0, 2, C 'b')
  , (1, 2, C 'a'), (1, 3, C 'b'), (2, 2, C 'a')
  , (2, 1, C 'a'), (2, 3, C 'b')
  ])

-- Deterministic automata

-- (a|b)*c
daFigure :: Automaton
daFigure = (1, Set.singleton 2, Set.fromList
  [ (1, 1, C 'a'), (1, 1, C 'b'), (1, 2, C 'c')
  ])

-- (x|y)(1|2)
da1 :: Automaton
da1 = (1, Set.singleton 3, Set.fromList
  [ (1, 2, C 'x'), (1, 2, C 'y'), (2, 3, C '1')
  , (2, 3, C '2')
  ])

-- x'*
da2 :: Automaton
da2 = (1, Set.singleton 2, Set.fromList
  [ (1, 2, C 'x'), (2, 2, C '\'')
  ])

-- (ab|c)*
da3 :: Automaton
da3 = (1, Set.singleton 1, Set.fromList
  [ (1, 1, C 'c'), (1, 2, C 'a'), (2, 1, C 'b')
  ])

-- (a|)a
da4 :: Automaton
da4 = (1, Set.fromList [2, 3], Set.fromList
  [ (1, 2, C 'a'), (2, 3, C 'a')
  ])

-- (ab)?d+
da5 :: Automaton
da5 = (1, Set.singleton 2, Set.fromList
  [ (1, 2, C 'd'), (1, 3, C 'a'), (2, 2, C 'd')
  , (3, 4, C 'b'), (4, 2, C 'd')
  ])
