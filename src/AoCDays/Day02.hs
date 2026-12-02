module AoCDays.Day02 (partA, partB) where
import Data.List (elemIndex, sortOn)

waypoints :: String
waypoints = "roygbv"

order:: String
order = "rvbgyo"

-- TODO: Implement Day 2. These placeholders are not puzzle answers.
partA :: [String] -> Int
partA [cs] = advanceRobot cs 'r' 0
partA _ = -1


partB :: [String] -> Int
partB [cs] = advanceRobot (sortInstructions cs) 'r' 0
partB _ = -1


sortInstructions :: String -> String 
sortInstructions i = sortOn (\c -> elemIndex c order) i

advanceRobot :: String -> Char -> Int -> Int
advanceRobot [] _ currentDistance = currentDistance
advanceRobot (xs:xss) x currentDistance =
  let newDistance = currentDistance + distanceToNextLocation x xs
  in advanceRobot xss xs newDistance


distanceToNextLocation:: Char -> Char -> Int 
distanceToNextLocation current next = 
  case (elemIndex current waypoints, elemIndex next waypoints) of
         (Just currentLocation, Just nextLocation) ->
           let distance = (nextLocation - currentLocation) `mod` 6
           in (if distance /= 0 then distance  else 6)
         _ -> error "Unknown waypoint"
