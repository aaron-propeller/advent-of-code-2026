module AoCDays.Day04 (partA, partB) where
import AoCUtils.AoCList (padTo, chunks, mergeAll)

-- TODO: Implement Day 4. These placeholders are not puzzle answers.
partA :: [String] -> Int
partA = sum . map minimumInstructions

partB :: [String] -> Int
partB = sum . map minimumInstructions . (:[]) . concat

minimumInstructions :: String -> Int 
minimumInstructions barcode
  | atMostOne required = 1
  | (n:_) <- [ x | x <- [1..length barcode]
                    , checkInstructionLength barcode x ] = n
  | otherwise = error "minimumInstructions: no valid chunk size"
  where
       required     = filter (/= '?') barcode
       atMostOne xs = null (drop 1 xs)

checkInstructionLength :: String -> Int -> Bool
checkInstructionLength barcode chunkSize =
      -- pad string until divisible by chunksize
  let padded = padTo chunkSize '?' barcode
      -- chunk string
      chunked = chunks chunkSize padded
      -- fold chunks onto each other and see if any collisions
      foldable = mergeAll mergeChar chunked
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
