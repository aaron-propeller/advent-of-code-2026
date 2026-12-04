module AoCDays.Day04 (partA, partB) where
import Data.List (nub, length, elemIndex, foldl')
import Data.Maybe (fromJust)
import AoCUtils.AoCList (padTo, chunks)

-- TODO: Implement Day 4. These placeholders are not puzzle answers.
partA :: [String] -> Int
partA = sum . map minimumInstructions

partB :: [String] -> Int
partB = sum . map minimumInstructions . (:[]) . concat

minimumInstructions :: String -> Int 
minimumInstructions barcode =
  let requiredColors = filter (/= '?') barcode
      checks = [checkInstructionLength barcode x | x <- [1..(length barcode)]]
  -- Start at 2, pad with ? until divisible by two
  -- Split into chunks of 2, collapse chunks making sure nothing overlaps

  in 
    if length requiredColors == 0 || length requiredColors == 1
    then 1
    else fromJust (elemIndex True checks) + 1

checkInstructionLength :: String -> Int -> Bool
checkInstructionLength barcode chunkSize =
      -- pad string until divisible by chunksize
  let padded = padTo chunkSize '?' barcode
      -- chunk string
      chunked = chunks chunkSize padded
      -- fold chunks onto each other and see if any collisions
      foldable = mergeAll chunked
  in case foldable of
    Just _ -> True
    Nothing -> False

-- Merge two chars: '?' is a wildcard
mergeChar :: Char -> Char -> Maybe Char
mergeChar '?' c   = Just c
mergeChar c '?' = Just c
mergeChar a b
 | a == b    = Just a
 | otherwise = Nothing

-- Merge two strings position-by-position
mergeStr :: String -> String -> Maybe String
mergeStr a b
 | length a /= length b = Nothing
 | otherwise = sequence (zipWith mergeChar a b)

-- Fold a list of strings into one merged string (or Nothing on conflict)
mergeAll :: [String] -> Maybe String
mergeAll []     = Nothing
mergeAll (x:xs) = foldl' step (Just x) xs
 where
   step acc s = acc >>= \a -> mergeStr a s
