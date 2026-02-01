-- Elso feladat

fib :: (Eq t, Num t, Num b) => t -> b
fib n = fibo n (1, 1)
  where
    fibo n (a, b)
      | n == 0    = a
      | otherwise = fibo (n-1) (a+b, a)

-- Masodik feladat

fibTake :: Int -> [Integer]
fibTake n = take n fibo
  where
    fibo = 1 : 1 : [a + b | (a, b) <- zip fibo (tail fibo)]

-- Harmadik feladat

maxi2 :: [Integer]->[Integer]
maxi2 [] = []
maxi2 [x] = [x, x]
maxi2 [x, y]
  | x < y = [x, y]
  | y > x = [y, x]
maxi2 (x:xs)
  | x > x1 = [x, x1]
  | x > x2 = [x1, x]
  | otherwise = [x1,x2]
  where 
    [x1, x2] = maxi2 xs

-- Negyedik feladat

merge :: Ord a => [a] -> [a] -> [a]
merge x [] = x
merge [] x = x
merge (x:xs) (y:ys)
  | x <= y = x:merge xs (y:ys)
  | otherwise = y:merge (x:xs) ys

-- Otodik feladat

palindrom :: Eq a => [a] -> Bool
palindrom x
  | hossz <= 1 = True
  | kezd /= veg = False
  | otherwise = palindrom (init (tail x))
  where 
    kezd = head x
    veg = last x
    hossz = length x

-- Hatodik feladat

torolK :: Integral t => t -> [a] -> [a]
torolK k x = torK 1 k x
  where
    torK acc k (x:xs)
      | (length xs) == 0 = [x]
      | (acc `mod` k) == 0 = torK 1 k xs
      | otherwise = x:torK (acc+1) k xs

-- Hetedik feladat

kompakt :: (Eq a, Num b) => [a] -> [(a, b)]
kompakt [] = []
kompakt (x:xs) = kompaktal (x, 1) xs
  where
    kompaktal (elem, db) (x:xs)
      | (length xs) == 0 && (x == elem) = [(elem, (db+1))]
      | (length xs) == 0 && (x /= elem) = (elem, db):[(x, 1)]
      | x == elem = kompaktal (elem, (db+1)) xs
      | otherwise = (elem, db):kompaktal (x, 1) xs

-- Nyolcadik feladat

kiszur :: Integral a => a -> [a] -> [a]
kiszur t x = [ a | a <- x, (a `mod` t) /= 0]

szita :: [Integer]
szita = szures [2..]
  where 
    szures (x:xs) = x : szures (kiszur x xs)

valaszt :: Int -> Integer
valaszt n = szita !! (n - 1)

-- Kilences feladat

megold hatar (x:xs) = uniqueSum $ eltuntetListat $ listaOsszefuz $ megoldFeladatot hatar (x:xs)
  where
    generalTobbszorost x hatar = takeWhile (< hatar) (map (*x) [1..])

    uniqueSum [] = 0
    uniqueSum [x] = x
    uniqueSum (x:xs)
      | length xs == 1 && x == (head xs) = 0
      | length xs == 1 && x /= (head xs) = head xs + x
      | x == (head xs) = 0 + uniqueSum xs
      | otherwise = x + uniqueSum xs

    listaOsszefuz [] = [[]]
    listaOsszefuz [x1] = [x1]
    listaOsszefuz (x1:x2:xs)
      | length xs == 0 = [merge x1 x2]
      | otherwise = listaOsszefuz ((merge x1 x2):xs)

    eltuntetListat [x] = x

    megoldFeladatot hatar (x:xs)
          | length xs == 0 = [generalTobbszorost x hatar]
          | otherwise = (generalTobbszorost x hatar):megoldFeladatot hatar xs