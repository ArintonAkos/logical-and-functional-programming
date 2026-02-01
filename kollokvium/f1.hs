dupParos :: Integral a => [a] -> [a]
dupParos (x:xs)
  | even x && null xs = [x, x]
  | even x && not (null xs) = x:x:dupParos xs 
  | null xs = []
  | otherwise = dupParos xs

max100alatt :: (Integral a) => [a] -> Maybe a
max100alatt x = 
  case filter (< 100) x of
    [] -> Nothing
    ys -> Just (maximum ys)

-- f :: ([b] -> [c] -> a) -> [b] -> [c] -> [a]
f a b c
  | null b || null c = []
  | otherwise = a [head b] [head c] : f a (tail b) (tail c)

type Coord = (Float, Float)
type Radius = Float
type Gear = (Coord, Radius)
type Gears = [Gear]

getX :: Gear -> Float
getX a = fst $ fst a

getY :: Gear -> Float
getY a = snd $ fst a

getR :: Gear -> Float
getR = snd

rosszul :: Gears -> Bool
rosszul gs = any (\(a, b) -> distance a b < getR a + getR b) [((g1, r1), (g2, r2)) | (g1, r1) <- gs, (g2, r2) <- gs, g1 /= g2]

touches :: Gears -> Gear -> Gears
touches gs g = filter (\a -> distance a g == getR a + getR g) [g1 | g1 <- gs, g1 /= g]
 
distance :: Gear -> Gear -> Float
distance a b = sqrt ( (getX a - getX b) ^ 2 + (getY a - getY b) ^ 2)

a :: Gear
a = ((0, 0), 5)
b :: Gear
b = ((8, 4), 3)
c :: Gear
c = ((14, 5), 4)
d :: Gear
d = ((6, -4), 2)
e :: Gear
e = ((6, 0), 2)

gears12 :: Gears
gears12 = [a, b, c, d]

-- Megmondja, hogy egy adott fogaskerek erint-e egy masik fogaskereket
fg :: Gears -> Gear -> Bool
fg gears = not . null . touches gears


quickSort :: Ord a => [a] -> [a]
quickSort [] = []
quickSort (c:b) = quickSort (filter (< c) b) ++ c: quickSort (filter (>= c) b)

i :: Bool -> p -> p -> p
i True x _ = x
i _ _ x = x

j :: Ord a => [a] -> a
j (x:xs) = foldr (\x y -> i (x > y) x y) x xs