module Regex where

import Data.Maybe
import Data.List

data RE = Null | Term Char | Seq RE RE | Alt RE RE
        | Rep RE | Plus RE | Opt RE
        deriving (Eq, Show)

type State = Int
data Label = C Char | Eps deriving (Eq, Ord, Show)
type Transition = (State, State, Label)
type Automaton = (State, [State], [Transition])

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

-------- Part I: basics (worth 16% of the test) --------

{-|
Looks up an item in a list of item/value pairs.

Pre: there is exactly one occurrence of the item being
     looked up.
-}
lookUp :: Eq a => a -> [(a, b)] -> b
lookUp = undefined -- TODO: part 1

{-|
Removes every @Plus@ and @Opt@ from a regular expression, by
rewriting them in terms of the other operators.
-}
simplify :: RE -> RE
simplify = undefined -- TODO: part 1

---- Part II: functions on NDAs (worth 44% of the test) ----

startState :: Automaton -> State
startState = undefined -- TODO: part 2

terminalStates :: Automaton -> [State]
terminalStates = undefined -- TODO: part 2

transitions :: Automaton -> [Transition]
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
transitionsFrom :: State -> Automaton -> [Transition]
transitionsFrom = undefined -- TODO: part 2

{-|
Finds the labels of the given transitions, without
duplicates or @Eps@.
-}
labels :: [Transition] -> [Label]
labels = undefined -- TODO: part 2

{-|
Checks whether the given automaton accepts the whole of the
input string.
-}
accepts :: Automaton -> String -> Bool
accepts = undefined -- TODO: part 2

-- Part III: constructing an NDA (worth 32% of the test) --

makeNDA :: RE -> Automaton
makeNDA re = (1, [2], sort transitions)
  where
    (transitions, k) = make (simplify re) 1 2 3

{-|
Given a (simplified) regular expression, and the states @m@,
@n@, and @k@, makes the transitions of an NDA that starts in
@m@ and ends in @n@. Any additional states are numbered from
@k@: the next available number is also returned.
-}
make :: RE -> Int -> Int -> Int -> ([Transition], Int)
make = undefined -- TODO: part 3

-- Part IV: deterministic automata (worth 8% of the test) --

type MetaState = [State]
type MetaTransition = (MetaState, MetaState, Label)

{-|
Finds the non-@Eps@ transitions that can be reached from the
given state by following only @Eps@ transitions. If a
terminal state @t@ can be reached, this includes the
"phantom" transition @(t, t, Eps)@.
-}
getFrontier :: State -> Automaton -> [Transition]
getFrontier = undefined -- TODO: part 4

{-|
Groups the target states of the given transitions by label,
ignoring @Eps@.
-}
groupTransitions :: [Transition] -> [(Label, [State])]
groupTransitions = undefined -- TODO: part 4

{-|
Converts an NDA into an equivalent deterministic automaton.

Pre: any cycle in the NDA must include at least one
     non-@Eps@ transition.
-}
makeDA :: Automaton -> Automaton
makeDA = undefined -- TODO: part 4
