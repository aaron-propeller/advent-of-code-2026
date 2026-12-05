module AoCDays.Day05 (partA, partB) where
import AoCUtils.AoCParsing (captures)
import AoCUtils.AoCList (unique)
import Numeric (showOct)
import Control.Monad (replicateM)
import Data.Set (Set, unions, fromList, toList, singleton)

partA :: [String] -> Int
partA [input] =
  let buttons = words input
      combos = [1..3] >>= (`replicateM` buttons)
      reachable = unique $ map reachableNumbers combos
  in sum reachable
partA _ = error "invalid input"


partB :: [String] -> Int
partB [input] = 
  let buttons = words input
      -- Sets of values reachable after exactly 0, 1, 2, ... presses
      states = iterate (nextValues buttons) (singleton 0)
       -- Combine results from 1 through 100 presses. Hope it's enough
      reachable = unions (take 100 states)
  in sum reachable
partB _ = error "invalid input"

nextValues :: [String] -> Set Int -> Set Int
nextValues buttons values =
 fromList
   [ pressButtonNoMoreThanFour value button
   | value <- toList values
   , button <- buttons
   ]

reachableNumbers :: [String] -> Int
reachableNumbers = foldl' pressButton 0

pressButtonNoMoreThanFour :: Int -> String -> Int
pressButtonNoMoreThanFour val button =
  let res = pressButton val button 
  in noMoreThanFour val res

noMoreThanFour :: Int -> Int -> Int
noMoreThanFour old new = if (length $ show new) > 4 then old else new

pressButton :: Int -> String -> Int
pressButton val button
  | [digit] <- captures "^\\[([0-9])\\]$" button = press val digit
  | [factor] <- captures "^\\[\\*([0-9])\\]$" button = multiply val factor
  | [divisor] <- captures "^\\[/([0-9])\\]$" button = divide val divisor
  | [from, to] <- captures "^\\[([0-9])->([0-9])\\]$" button = replace val from to
  | button == "[oct]"  = oct val
  | button == "[bksp]" = bksp val
  | otherwise = error "Invalid button"

-- Button types
press :: Int -> String -> Int
press val n = val * 10 + read n

multiply :: Int -> String -> Int
multiply val n = val * read n

divide :: Int -> String -> Int
divide val n = val `div` read n

replace :: Int -> String -> String -> Int
replace val [from] [to] = read $ map (\c -> if c == from then to else c) (show val)
replace _ _ _ = error "invalid input"

oct :: Int -> Int
oct val = read $ showOct val ""

bksp :: Int -> Int
bksp val = val `div` 10
