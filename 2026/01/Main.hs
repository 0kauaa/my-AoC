module Main where

import qualified Data.Map.Strict as Map
import Data.List (sortBy)
import Data.Ord  (comparing, Down(..))

counter :: Integral a => [a] ->  Map.Map a Int
counter = Map.fromListWith (+) . map (, 1)

sortMost :: Integral a => [(a,a)] -> [(a,a)]
sortMost = sortBy (comparing (Down . snd))

sortLess :: Integral a => [(a,a)] -> [(a,a)]
sortLess = sortBy (comparing snd)

getInput :: FilePath -> IO [Int]
getInput path = do
  file <- readFile path
  return $ map read . lines $ file

main :: IO ()
main = do
  entry <- getInput "input.txt"

  let list1 = (sortMost . Map.toList . counter) entry
      list2 = (sortLess . Map.toList . counter) entry

  print $ "part 1: " ++ show ((product . take 3 . map fst) list1)
  print $ "part 2: " ++ show ((product . take 3 . map fst) list2)
