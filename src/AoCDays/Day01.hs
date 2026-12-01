module AoCDays.Day01 (partA, partB) where
import Data.List (group, sort, sortOn)
import Data.Ord (Down(..))

partA :: [String] -> Int
partA input =
  let numbers = map read input :: [Int]
  in findProduct Down numbers

partB :: [String] -> Int
partB input =
  let numbers = map read input :: [Int]
  in findProduct id numbers

findProduct :: Ord key => (Int -> key) -> [Int] -> Int
findProduct ord numbers =
  let sums = [(x, length g) | g@(x:_) <- group (sort numbers)]
      top3 = take 3 (sortOn (ord . snd) sums)
  in product (map fst top3)
