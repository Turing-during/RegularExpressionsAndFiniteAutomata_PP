module Regex where

import Data.Map (Map)
import Data.Map qualified as Map
import Data.Set (Set)
import Data.Set qualified as Set

data RE = Null | Term Char | Seq RE RE | Alt RE RE
        | Rep RE | Plus RE | Opt RE
        deriving (Eq, Show)

type State = Int
data Label = C Char | Eps deriving (Eq, Ord, Show)
type Transition = (State, State, Label)
type Automaton = (State, Set State, Set Transition)

{-|
Shows a regular expression in its usual compact notation:
this may be useful for testing.
-}
showRE :: RE -> String
showRE (Seq re re') = showRE re ++ showRE re'
showRE (Alt re re')
  = "(" ++ showRE re ++ "|" ++ showRE re' ++ ")"
showRE (Rep re) = showRE' re ++ "*"
showRE (Plus re) = showRE' re ++ "+"
showRE (Opt re) = showRE' re ++ "?"
showRE re = showRE' re

showRE' :: RE -> String
showRE' Null = ""
showRE' (Term c) = [c]
showRE' (Alt re re') = showRE (Alt re re')
showRE' re = "(" ++ showRE re ++ ")"

-------- Part I: basics (worth 12% of the test) --------

{-|
Removes every @Plus@ and @Opt@ from a regular expression, by
rewriting them in terms of the other operators.
-}
simplify :: RE -> RE
simplify (Plus e) = Seq e (Rep e)
simplify (Opt e) = Alt e Null
simplify (Seq e1 e2) = Seq (simplify e1) (simplify e2)
simplify (Alt e1 e2) = Alt (simplify e1) (simplify e2)
simplify e = e

---- Part II: functions on NDAs (worth 44% of the test) ----
--
startState :: Automaton -> State
startState = undefined -- TODO: part 2

terminalStates :: Automaton -> Set State
terminalStates = undefined -- TODO: part 2

transitions :: Automaton -> Set Transition
transitions = undefined -- TODO: part 2

{-|
Checks whether the given state is a terminal (accepting)
state.
-}
isTerminal :: State -> Automaton -> Bool
isTerminal = undefined -- TODO: part 2

{-|
Finds all of the transitions that leave the given state.
-}
transitionsFrom :: State -> Automaton -> Set Transition
transitionsFrom = undefined -- TODO: part 2

{-|
Finds the labels of the given transitions, except for @Eps@.
-}
labels :: Set Transition -> Set Label
labels = undefined -- TODO: part 2

{-|
Checks whether the given automaton accepts the whole of the
input string.

Pre: any cycle in the automaton must include at least one
     non-@Eps@ transition.
-}
accepts :: Automaton -> String -> Bool
accepts = undefined -- TODO: part 2

-- Part III: constructing an NDA (worth 32% of the test) --

{-|
Converts a regular expression into an equivalent NDA.

Pre: @Rep@ and @Plus@ are never applied to an expression
     that accepts the empty string. This ensures that any
     cycle in the NDA includes a non-@Eps@ transition.
-}
makeNDA :: RE -> Automaton
makeNDA re = (1, Set.singleton 2, transitions)
  where
    (transitions, k) = make (simplify re) 1 2 3

{-|
Given a (simplified) regular expression, and the states @m@,
@n@, and @k@, makes the transitions of an NDA that starts in
@m@ and ends in @n@. Any additional states are numbered from
@k@: the next available number is also returned.
-}
make :: RE -> Int -> Int -> Int -> (Set Transition, Int)
make = undefined -- TODO: part 3

-- Part IV: deterministic automata (worth 12% of the test) -

type MetaState = Set State
type MetaTransition = (MetaState, MetaState, Label)

{-|
Groups the target states of the given transitions by label,
ignoring @Eps@.
-}
groupTransitions :: Set Transition -> Map Label (Set State)
groupTransitions = undefined -- TODO: part 4

{-|
Finds the non-@Eps@ transitions that can be reached from the
given state by following only @Eps@ transitions. If a
terminal state @t@ can be reached, this includes the
"phantom" transition @(t, t, Eps)@.
-}
getFrontier :: State -> Automaton -> Set Transition
getFrontier = undefined -- TODO: part 4

{-|
Converts an NDA into an equivalent deterministic automaton.

Pre: any cycle in the NDA must include at least one
     non-@Eps@ transition.
-}
makeDA :: Automaton -> Automaton
makeDA = undefined -- TODO: part 4
