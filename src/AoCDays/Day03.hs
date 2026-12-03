module AoCDays.Day03 (partA, partB) where
import AoCUtils.AoCGrid (parseGrid, locationsOf, Coord)
import AoCUtils.AoCList (combos2)
import Data.Set (fromList, Set, member)

-- TODO: Implement Day 3. These placeholders are not puzzle answers.
partA :: [String] -> Int
partA = findSquaresWith checkCoords

partB :: [String] -> Int
partB = findSquaresWith checkCoordsWeird

findSquaresWith :: ((Coord, Coord) -> Set Coord -> Bool) -> [String] -> Int
findSquaresWith check input =
  let grid = parseGrid input
      allTrees = locationsOf '#' grid
      trees = fromList allTrees
      possibleSquares = combos2 allTrees
      squares = filter (\pair -> check pair trees) possibleSquares
  in length squares

checkCoords :: (Coord, Coord) -> Set Coord -> Bool
checkCoords ((x1, y1), (x2, y2)) trees = 
  let isDiagonal = x2 - x1 == y2 - y1 
      opposites = member (x1, y2) trees && member (x2, y1) trees
  in isDiagonal && opposites

checkCoordsWeird :: (Coord, Coord) -> Set Coord -> Bool
checkCoordsWeird ((x1, y1), (x2, y2)) trees = 
  let isDiagonal = x2 > x1 && y2 >= y1
      dx = x2 - x1
      dy = y2 - y1 
      corner1 = ((x1 + x2 - dy) `div` 2, (y1 + y2 + dx) `div` 2)
      corner2 = ((x1 + x2 + dy) `div` 2, (y1 + y2 - dx) `div` 2)
      integerCorners = even (x1 + x2 - dy) && even (y1 + y2 + dx)
      opposites =
        integerCorners
          && member corner1 trees
          && member corner2 trees
  in isDiagonal && opposites
