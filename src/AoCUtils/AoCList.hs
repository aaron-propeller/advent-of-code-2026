module AoCUtils.AoCList (
    count, safeHead, safeTail,
    chunks, windows, freqMap,
    iterateUntilStable, unique, uniquePairs,
    combinations, combos2, combos4,
    padTo, zipMerge, mergeAll,
) where

import qualified Data.Map as Map
import qualified Data.Set as Set
import Data.List (tails)
import Control.Monad (foldM, zipWithM)

-- Common utility functions
count :: (a -> Bool) -> [a] -> Int
count predicate = length . filter predicate

safeHead :: [a] -> Maybe a
safeHead [] = Nothing
safeHead (x:_) = Just x

safeTail :: [a] -> [a]
safeTail [] = []
safeTail (_:xs) = xs

-- List utilities
chunks :: Int -> [a] -> [[a]]
chunks _ [] = []
chunks n xs = take n xs : chunks n (drop n xs)

windows :: Int -> [a] -> [[a]]
windows n xs = map (take n) (take (length xs - n + 1) (iterate tail xs))

padTo :: Int -> a -> [a] -> [a]
padTo n filler xs = xs ++ replicate pad filler
  where
    pad = (n - length xs `mod` n) `mod` n


-- Point-wise combine two lists with a partial op.
-- Fails (Nothing) on length mismatch or when the op returns Nothing.
zipMerge :: (a -> a -> Maybe a) -> [a] -> [a] -> Maybe [a]
zipMerge f a b
 | length a == length b = zipWithM f a b
 | otherwise            = Nothing

-- Fold 'zipMerge' over a non-empty list of lists.
mergeAll :: (a -> a -> Maybe a) -> [[a]] -> Maybe [a]
mergeAll _ []     = Nothing
mergeAll f (x:xs) = foldM (zipMerge f) x xs

-- Create frequency map from list
freqMap :: Ord a => [a] -> Map.Map a Int
freqMap = Map.fromListWith (+) . map (\x -> (x, 1))

-- Iterate function until result stabilizes (no change between iterations)
iterateUntilStable :: Eq a => (a -> a) -> a -> a
iterateUntilStable f initial = 
  let states = iterate f initial
      pairs = zip states (tail states)
  in fst . head $ dropWhile (uncurry (/=)) pairs

-- Remove duplicates, returning values in ascending order.
unique :: Ord a => [a] -> [a]
unique = Set.toList . Set.fromList

-- Generate all unique pairs from a list, avoiding duplicates (a,b) and (b,a)
uniquePairs :: Ord a => [a] -> [(a, a)]
uniquePairs xs = [(a, b) | a <- xs, b <- xs, a /= b, a < b]

combinations :: Int -> [a] -> [[a]]
combinations 0 _      = [[]]
combinations _ []     = []
combinations k (x:xs) = map (x:) (combinations (k - 1) xs) ++ combinations k xs

combos2 :: [a] -> [(a, a)]
combos2 xs = 
  [ (x1, x2)
  | (x1:t1) <- tails xs
  , (x2:_) <- tails t1
  ]


combos4 :: [a] -> [(a, a, a, a)]
combos4 xs = 
  [ (x1, x2, x3, x4)
  | (x1:t1) <- tails xs
  , (x2:t2) <- tails t1
  , (x3:t3) <- tails t2
  , (x4:_ ) <- tails t3
  ]

