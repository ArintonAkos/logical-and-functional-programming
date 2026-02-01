import Data.List
import Data.Maybe
import Data.Either

primek :: Integral a => a -> [a]
primek n = [x | x <- [2..n], prim x]
  where
    f (k, x) = x `mod` k == 0 || k > x
    novel (k, x) = (k + 1, x)

    prim x
      | x < 2 = False
      | x == 2 = True
      | otherwise = fst (until f novel (2, x)) >= x

foldr' :: a -> (a -> a -> a) -> [a] -> a
foldr' a (#) [] = a
foldr' a (#) (x:xs)
  | null xs = (#) a x
  | otherwise = (#) a val
  where 
    val = foldr' x (#) xs 


type Text = String

data PlainRes = String
  deriving Show
data HtmlRes  = Text
  deriving Show
data GetResult = NotFound | PlainRes | HtmlRes

type GetResultA = Maybe (Either PlainRes HtmlRes)

lab = [[0, 1, 0, 0], [0, 0, 0, 0], [1, 0, 1, 0], [0, 0, 0, 0]]

n = length lab

next (i, j) = filter isOutOfBound [(i+1,j), (i-1,j), (i,j-1), (i,j+1)]

isOutOfBound (a, b) = 
  a < n && a >= 0 &&
  b < n && b >= 0 &&
  notWall (a, b)

notWall (a, b) = lab !! a !! b == 0

--search :: (Eq a, Ord a) => (a, a) -> [(a, a)] -> [[(a,a)]]

-- search :: (Int, Int) -> [[(Int, Int)]] -> [[(Int, Int)]]
-- search (3, 3) paths = reverse paths
-- search (i, j) paths = [ fullPath | path <- paths, nextPos <- next (i,j), not $ inList nextPos path, fullPath <- search nextPos [ nextPos : path ] ]

-- tens = [10 * i + j | i <- [1..9], j <- [0..9]]
-- pairs = [(x,y) | x<-tens, y<-tens]

-- digits k
--   | maradek > 0 = utolsoSzamjegy : digits maradek
--   | otherwise = [utolsoSzamjegy]
--   where 
--     utolsoSzamjegy =  k `mod` 10
--     maradek =  k `div` 10

-- nicePairs = filter nice_pairs pairs
--   where
--     nice_pairs (x, y) = containsAll (xd ++ yd) szD
--       where
--         xd = digits x
--         yd = digits y
--         szD = digits (x * y)
    
--     containsAll [] [] = True
--     containsAll [x] [y] = x == y
--     containsAll xFull@(x:xs) y
--       | length xFull /= length y = False
--       | otherwise = containsAll xs ys
--       where 
--         removeFirstOccurence x y
--           | isNothing xPoz = y
--           | otherwise = remove xPoz y
--           where
--             xPoz = find (==x) y
--             remove poz arr = fmap take (poz arr) ++ fmap drop ((poz + 1) arr)

--         ys = removeFirstOccurence x y

findOccurences :: Eq a => a -> [a] -> (a, Int)
findOccurences c x = (c, length $ filter (== c) x)

freq1 :: Eq a => [a] -> [a] -> [(a, Int)]
freq1 x y = map (`findOccurences` y) x

freq2 :: Eq a => [a] -> [a] -> [(a, Int)]
freq2 x y = foldl (\v c -> v ++ [findOccurences c y]) [] x

fromEitherToBool :: Either () () -> Bool
fromEitherToBool (Left ()) = False
fromEitherToBool (Right ()) = True

fromBoolToEither :: Bool -> Either () ()
fromBoolToEither False = Left ()
fromBoolToEither True = Right ()

fromMaybeToBool :: Maybe () -> Bool
fromMaybeToBool Nothing = False
fromMaybeToBool (Just a) = True

fromMaybeToEither :: Maybe a -> Either () a
fromMaybeToEither Nothing = Left ()
fromMaybeToEither (Just a) = Right a

fromBoolToMaybe :: Bool -> Maybe ()
fromBoolToMaybe False = Nothing
fromBoolToMaybe True = Just ()

fromEitherToMaybe :: Either a b -> Maybe b
fromEitherToMaybe (Left a) = Nothing
fromEitherToMaybe (Right b) = Just b

fromMaybeToInt :: Maybe Int -> Int
fromMaybeToInt Nothing = -1
fromMaybeToInt (Just x) = x