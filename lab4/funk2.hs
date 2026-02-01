import Data.Char
import Data.List
import Data.Type.Bool

{-
------------------------------------------------------------------------------------------------------

1. Feladat

------------------------------------------------------------------------------------------------------

Írjunk egy kódoló algoritmust, ami egy string-et kódol, az alábbi módon.
  - kiszűrjük a szóközöket
  - kisbetűsítünk
  - egy m széles négyszöget alkotunk a szövegből
    pl. 
      "Alma a Fa aLatt" m=5 ->
        "almaa"
        "faala"
        "tt   "
  - majd, oszloponként olvassuk vissza a négyzet tartalmát: "aftlatmaalaa"
  - végül, c méretű darabokra osztjuk ezt a szöveget, szóközökkel elválasztva:
    c=5 esetén, az eredmény: "aftla tmaal aa"

-}
kodol :: (Eq t, Num t) => [Char] -> Int -> t -> [Char]
kodol s m c = szetoszt c $ visszaolvas $ negyszog m $ kisbetusit $ szokozt_szur s
  where
      szetoszt c x = szetosztas c x 0

      szetosztas i (x:xs) acc
        | null xs && acc == i - 1 = x:" "
        | null xs && acc /= i - 1 = x:""
        | acc == i - 1 = x:' ':szetosztas i xs 0
        | acc /= i - 1 = x:szetosztas i xs (acc + 1)

      visszaolvas s = intercalate "" $ map (\e -> oszlop_str s e (length s)) [0..(m-1)]
      oszlop_str s oszlop_ind n = filter (/= ' ') $ map (\e -> s!!e!!oszlop_ind) [0..(n-1)]

      negyszog m s = map (\v -> letr_sor s ((v - 1) * m) m) [1..length s `div` m + 1]    
      letr_sor s kezd_ind m = map (get_elem s) [kezd_ind..(kezd_ind+m-1)]
      get_elem s ind
        | ind >= length s = ' '
        | ind < length s = s!!ind

      kisbetusit = map toLower
      szokozt_szur = filter (/= ' ')

{-
------------------------------------------------------------------------------------------------------

2. Feladat

------------------------------------------------------------------------------------------------------

Modellezzük a régi - nyomógombos - mobilt, ahol egy üzenetet úgy írtunk, hogy minden betűhöz egyszer 
vagy többször nyomtunk meg adott gombot. Az alábbiakban a gombokat adjuk meg, asszociálva a gomb kimenetével 
ha egyszer, kétszer ... van megnyomva (nevezzük oldPhone kódolásnak).

-}

oldPhone :: [String]
oldPhone = [ "1", "aábc2", "deéf3","ghií4","jkl5", "mnoóöő6", "pqrs7", "tuúüűv8", "wxyz9", "+ 0",".,#", "*" ]

letezoKarakter :: Char -> Bool
letezoKarakter k = toLower k `elem` intercalate "" oldPhone

-- a.
-- Adjuk meg a függvényt, mely egy mondatra - Sztring-re - megmondja, ogy ábrázolható-e az oldPhone kódolásban.
-- Például a "Lehel! 2+4=6" nem ábrázolható.

--abrazolhato :: [Char] -> Bool
abrazolhato "" = True
abrazolhato (x:xs) 
  | not (letezoKarakter x) = False
  | otherwise = abrazolhato xs

-- b.
-- Határozzuk meg egy mondat oldPhone kódját.

atalakit :: (Num b, Ord b) => [Char] -> [(Char, b)]
atalakit s
  | abrazolhato s = atalakit_ s
  | otherwise = error "Nem abrazolhato a megadott string!"
  where 
    
    atalakit_ [] = []
    atalakit_ (x:xs)
      | isUpper x = ('*', 1) : megkeres (toLower x) 0 : atalakit_ xs
      | otherwise = megkeres (toLower x) 0 : atalakit_ xs

    megkeres x i = (hanyadikStr, lenyomasokSzama)
      where
          hanyadikStr = last (pozKeres x oldPhone)                        --szamjegy az utolso karakter a gombon
          lenyomasokSzama = hanyadikPozicio x (pozKeres x oldPhone) 1                --hanyszor kell lenyomni a szmjegyig


    pozKeres :: Char -> [String] -> [Char]
    pozKeres _ [] = ""
    pozKeres k (x:xs)                                                 --keresem a string tombben a karaktert tartalmazo stringet
        | k `elem` x = x
        | otherwise = pozKeres k xs 

    hanyadikPozicio :: (Eq t1, Num t2) => t1 -> [t1] -> t2 -> t2
    hanyadikPozicio k (x:xs) n                                             --a stringben hanyadik a szam
        | x == k = n
        | otherwise = hanyadikPozicio k xs (n+1)

{-
------------------------------------------------------------------------------------------------------

3. Feladat

------------------------------------------------------------------------------------------------------

Az until függvény használatával számítsuk ki a Haskell valós precizitását a kettes számrendszerben. 
A precizitás a kettőnek az a legnagyobb negatív hatványa, mely kettővel osztva nullát eredményez.

-}
prec :: (Eq a, Fractional a, Num b) => a -> (a, b)
prec x = until f eloszt (x, 0)
  where
    f (x, _) = x == 0
    eloszt (x, db) = (x / 2, db + 1)

precizitas :: IO ()
precizitas = do
  let (_, n) = prec 1
  print n


{-
4. Feladat

------------------------------------------------------------------------------------------------------

Az until függvény használatával határozzuk meg egy pozitív szám természetes alapú logaritmusának 
- ln(y)-nek - az értékét.
Használjuk a következő sorbafejtést: ln(1+x) = - sum_{k,1,inf} (-x)^k/k
Írjuk úgy a kódot, hogy minél hatékonyabb legyen a függvény. Alakítsuk át a divergens sorozatokat 
a ln(y)=-ln(1/y) összefüggéssel (amely akkor kell, ha |x|>=1).

-}

ln x 
  | abs x < 1 = (-1) * last (lognat (x-1))
  | otherwise = last (lognat (1/x - 1))

lognat :: (Ord a, Floating a) => a -> [a]
lognat x = until cond count [1,0]
  where
    cond [k,sum] = abs(-x**k/k) <= 1e-15
    count [k, sum] = [k+1, sum + (-x)**k/k ]

{-
------------------------------------------------------------------------------------------------------

5. Feladat

------------------------------------------------------------------------------------------------------

A cumul_op függvény implementálása: 
Írjunk függvényt, mely egy listából és egy operátorból azt a listát állítja elő, mely egy pozíciójának
a k-adik eleme a bemenő lista első k elemének az op szerinti összetevése. 
Példa: 
  cumul_op (+) [2,4,3,4,3] -> [2,6,9,13,16] 
  cumul_op (++) ["a","l","m","a"]) -> ["a","al","alm","alma"] 
Nem használható foldl/r vagy scanl/r.

-}

cumulOp :: (a -> a -> a) -> [a] -> [a]
cumulOp (#) [] = []
cumulOp (#) (x:xs) = x : cumul (#) xs x
  where
    cumul :: (a -> t -> a) -> [t] -> a -> [a]
    cumul (#) [] _ = []
    cumul (#) (x:xs) current = (current # x) : cumul (#) xs (current # x)

{-
------------------------------------------------------------------------------------------------------

6. Feladat

------------------------------------------------------------------------------------------------------

A bináris fák ábrázolásához tekintsük a következő típust:
data BinFa a = Nodus (BinFa a) a (BinFa a)
  | Level
mely egy bináris fát ábrázol.
A következőkben a fákat rendezett keresési fáknak tekintjük: a nódusban található elem mindig nagyobb,
mint a bal oldali fa összes eleme és kisebb a jobb oldali fa összes eleménél.

Írjuk meg a következő függvényeket:
  1. A beszur függvényt, mely egy bináris fába szúr be egy elemet.
  2. A listából függvényt, egy számlistát alakít át bináris fává.
  3. A torol függvényt, mely egy bináris fából egy elemet töröl. Használjuk a MayBe típust a hibakezelésre.
-}

data BinFa a = Nodus (BinFa a) a (BinFa a)
  | Level
  deriving (Show)

beszur :: Ord a => a -> BinFa a -> BinFa a
beszur e Level = Nodus Level e Level
beszur x (Nodus bal e jobb)                             
   | x < e = Nodus ujBal e jobb
   | x > e = Nodus bal e ujJobb
   | otherwise = Nodus bal e jobb
   where
      ujBal = beszur x bal
      ujJobb = beszur x jobb    

listabol :: Ord a => [a] -> BinFa a
listabol lista = beszurListaElemet lista Level
  where
    beszurListaElemet [] fa = fa
    beszurListaElemet (x:xs) fa = beszur x (beszurListaElemet xs fa)

torol :: Ord a => a -> BinFa a -> Maybe (BinFa a)
torol x Level = Nothing                                       
torol x (Nodus bal e jobb)
    | x < e = case torol x bal of
        Nothing -> Nothing
        Just reszfa -> Just (Nodus reszfa e jobb)
    | x > e = case torol x jobb of
        Nothing -> Nothing
        Just reszfa -> Just (Nodus bal e reszfa)
    | otherwise = Just (reszFa bal jobb)
    where
      reszFa bal Level = bal
      reszFa bal jobb =
          let (l,j) = legkisebb jobb in Nodus bal l j

      legkisebb (Nodus Level e jobb) = (e, jobb)
      legkisebb (Nodus (Nodus b f j) e jobb) = legkisebb (Nodus b f j)

{-
------------------------------------------------------------------------------------------------------

7. Feladat

------------------------------------------------------------------------------------------------------

A komplex számok a+i.b alakúak, ahol a a valós része, b az imaginárius része a számnak, az i meg a -1 négyzetgyöke.
Definiáljuk a C komplex szám adattípust. Írjuk meg a show, az aritmetikai műveleteknek (+,-,*,/,abs) a Haskell kódját.

-}

data C = Komplex { 
  a :: Double,
  b :: Double
}

instance Show C where
    show :: C -> String
    show (Komplex 0.0 k) = show k ++ " * i"
    show (Komplex v 0.0) = show v
    show (Komplex v k)
        | v == 1 && k == 1 = "i"
        | k == 1 = show v ++ " + i"
        | k == -1 = show v ++ " - i"
        | v > 0 && k > 0 = show v ++ " + " ++ show k ++ "*i"
        | v > 0 && k < 0 = show v ++ " " ++ show k ++ "*i"
        | v < 0 = show v ++ " " ++ show k ++ "*i"

instance Num C where
    (+) :: C -> C -> C
    (Komplex v1 i1) + (Komplex v2 i2) = Komplex (v1+v2) (i1+i2)
    (-) :: C -> C -> C
    (Komplex v1 i1) - (Komplex v2 i2) = Komplex (v1-v2) (i1-i2)
    (*) :: C -> C -> C
    (Komplex v1 i1) * (Komplex v2 i2) = Komplex (v1*v2-i1*i2) (v1*i2+v2*i1)
    fromInteger :: Integer -> C
    fromInteger x = Komplex (fromInteger x) 0
    abs :: C -> C
    abs (Komplex v i) = Komplex (sqrt ((v*v)+(i*i))) 0
    signum :: C -> C
    signum x = 0

instance Fractional C where
    (/) :: C -> C -> C
    (Komplex v1 i1) / (Komplex v2 i2) = Komplex ((v1*v2+i1*i2)/nevezo) ((v1*i2-v2*i1)/nevezo)
        where nevezo = v2 * v2 + (i2 * i2)
    fromRational :: Rational -> C
    fromRational x = Komplex (fromRational x) 0

{-
------------------------------------------------------------------------------------------------------

8. Feladat

------------------------------------------------------------------------------------------------------

-}