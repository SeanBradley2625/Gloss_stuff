module Main where

import Graphics.Gloss
import Data.Sort (sortOn)
import Graphics.Gloss.Data.ViewPort


---- Example 1, creates a window with hello world displayed on it
--
--ex1 :: IO ()
--ex1 = display (InWindow "Hello World" (400, 500) (10, 10)) white ex1pic
--
--ex1pic = Translate (-170) (-20) $ scale 0.5 0.5 $ Text "Hello World"
--
--
---- Example 2
--
--ex2 :: IO ()
--ex2 = animate -- animate :: Display -> Color -> (Float -> Picture) -> IO ()
--      (InWindow 
--        "Tree" -- window name
--        (650, 500) -- window size
--        (20, 20)) -- ???
--      black -- background color
--      (ex2pic 6) -- Function taking time as an input, 
--
--ex2pic :: Int -> Float -> Picture
--ex2pic degree time = Translate -- Translate :: Float -> Float -> Picture -> Picture
--                     0 
--                     (-300) 
--                      $ tree degree time (dim $ dim brown)
--
--stump :: Color -> Picture
--stump color = Color color $ Polygon [(30, 0), (15, 300), (-15, 300), (-30, 0)]
--
--tree :: Int -> Float -> Color -> Picture
--tree 0 time color = stump color
--tree n time color = 
--  let smallTree = Rotate (sin time) $ Scale 0.5 0.5 $ tree (n - 1) (- time) (greener color)
--  in Pictures [stump color, 
--    Translate 0 300 $ smallTree,
--    Translate 0 240 $ Rotate 20 smallTree,
--    Translate 0 180 $ Rotate (-20) smallTree,
--    Translate 0 120 $ Rotate 40 smallTree,
--    Translate 0 60 $ Rotate (-40) smallTree
--  ]
--
--brown :: Color
--brown = makeColor 139 100 35 255
--
--greener :: Color -> Color
--greener c = mixColors 1 10 green c


-- Spinning Cube

data Angular3D = Angular3D Float Float Float deriving Show
data Vector3D = Vector3D Float Float Float deriving Show

data Positional3D = Positional3D Vector3D Angular3D deriving Show

data Col = Col Float Float Float Float deriving Show

data Triangle3D = Triangle3D Vector3D Vector3D Vector3D deriving Show
data Object3D = Object3D [Triangle3D] Col deriving Show


-- Vertex data for a cube with a centre origin and a corner origin

cube :: Object3D
cube = Object3D [
  -- South
  Triangle3D (Vector3D (-0.5) (-0.5) (-0.5)) (Vector3D (-0.5) ( 0.5) (-0.5)) (Vector3D ( 0.5) ( 0.5) (-0.5)),
  Triangle3D (Vector3D (-0.5) (-0.5) (-0.5)) (Vector3D ( 0.5) ( 0.5) (-0.5)) (Vector3D ( 0.5) (-0.5) (-0.5)),
  -- East
  Triangle3D (Vector3D ( 0.5) (-0.5) (-0.5)) (Vector3D ( 0.5) ( 0.5) (-0.5)) (Vector3D ( 0.5) ( 0.5) ( 0.5)),
  Triangle3D (Vector3D ( 0.5) (-0.5) (-0.5)) (Vector3D ( 0.5) ( 0.5) ( 0.5)) (Vector3D ( 0.5) (-0.5) ( 0.5)),
  -- North
  Triangle3D (Vector3D ( 0.5) (-0.5) ( 0.5)) (Vector3D ( 0.5) ( 0.5) ( 0.5)) (Vector3D (-0.5) ( 0.5) ( 0.5)),
  Triangle3D (Vector3D ( 0.5) (-0.5) ( 0.5)) (Vector3D (-0.5) ( 0.5) ( 0.5)) (Vector3D (-0.5) (-0.5) ( 0.5)),
  -- West
  Triangle3D (Vector3D (-0.5) (-0.5) ( 0.5)) (Vector3D (-0.5) ( 0.5) ( 0.5)) (Vector3D (-0.5) ( 0.5) (-0.5)),
  Triangle3D (Vector3D (-0.5) (-0.5) ( 0.5)) (Vector3D (-0.5) ( 0.5) (-0.5)) (Vector3D (-0.5) (-0.5) (-0.5)),
  -- Top
  Triangle3D (Vector3D (-0.5) ( 0.5) (-0.5)) (Vector3D (-0.5) ( 0.5) ( 0.5)) (Vector3D ( 0.5) ( 0.5) ( 0.5)),
  Triangle3D (Vector3D (-0.5) ( 0.5) (-0.5)) (Vector3D ( 0.5) ( 0.5) ( 0.5)) (Vector3D ( 0.5) ( 0.5) (-0.5)),
  -- Bottom
  Triangle3D (Vector3D ( 0.5) (-0.5) ( 0.5)) (Vector3D (-0.5) (-0.5) ( 0.5)) (Vector3D (-0.5) (-0.5) (-0.5)),
  Triangle3D (Vector3D ( 0.5) (-0.5) ( 0.5)) (Vector3D (-0.5) (-0.5) (-0.5)) (Vector3D ( 0.5) (-0.5) (-0.5))]
  $ Col 0 0 1 1

cube' :: Object3D
cube' = Object3D [
  -- South
  Triangle3D (Vector3D 0 0 0) (Vector3D 0 1 0) (Vector3D 1 1 0),
  Triangle3D (Vector3D 0 0 0) (Vector3D 1 1 0) (Vector3D 1 0 0),
  -- East
  Triangle3D (Vector3D 1 0 0) (Vector3D 1 1 0) (Vector3D 1 1 1),
  Triangle3D (Vector3D 1 0 0) (Vector3D 1 1 1) (Vector3D 1 0 1),
  -- North
  Triangle3D (Vector3D 1 0 1) (Vector3D 1 1 1) (Vector3D 0 1 1),
  Triangle3D (Vector3D 1 0 1) (Vector3D 0 1 1) (Vector3D 0 0 1),
  -- West
  Triangle3D (Vector3D 0 0 1) (Vector3D 0 1 1) (Vector3D 0 1 0),
  Triangle3D (Vector3D 0 0 1) (Vector3D 0 1 0) (Vector3D 0 0 0),
  -- Top
  Triangle3D (Vector3D 0 1 0) (Vector3D 0 1 1) (Vector3D 1 1 1),
  Triangle3D (Vector3D 0 1 0) (Vector3D 1 1 1) (Vector3D 1 1 0),
  -- Bottom
  Triangle3D (Vector3D 1 0 1) (Vector3D 0 0 1) (Vector3D 0 0 0),
  Triangle3D (Vector3D 1 0 1) (Vector3D 0 0 0) (Vector3D 1 0 0)]
  $ Col 1 0 0 1


--     011-----111
--    / |     / |
--  010-----110 | 
--   |  |    |  | 
--   |  |    |  | 
--   | 001---|-101
--   |/      |/ 
--  000-----100  

boid :: Object3D
boid = Object3D [
  -- TOP LEFT
  Triangle3D (Vector3D 0 0 (-0.5))        (Vector3D 0 (-0.5) (0.5))    (Vector3D (-0.5) 0 (0.5))   ,
  -- BOTTOM LEFT                                      
  Triangle3D (Vector3D 0 0 (-0.5))        (Vector3D (-0.5) 0 (0.5))    (Vector3D 0 0.5 (0.5))      ,
  -- TOP RIGHT
  Triangle3D (Vector3D 0 (-0.5) (0.5))    (Vector3D 0 0 (-0.5))        (Vector3D 0.5 0 (0.5))      ,
  -- BOTTOM RIGHT
  Triangle3D (Vector3D 0.5 0 (0.5))       (Vector3D 0 0 (-0.5))        (Vector3D 0 (0.5) (0.5))    ,
  -- BACK LEFT
  Triangle3D (Vector3D 0 (-0.5) (0.5))    (Vector3D 0 0.5 (0.5))       (Vector3D (-0.5) 0 (0.5))   ,
  -- BACK RIGHT
  Triangle3D (Vector3D 0.5 0 (0.5))       (Vector3D 0 0.5 (0.5))       (Vector3D 0 (-0.5) (0.5))   ]
  $ Col 1 0 0 1

boid' :: Object3D
boid' = Object3D [
  -- TOP LEFT
  Triangle3D (Vector3D 0 0 0)        (Vector3D 0 (-0.5) 1)   (Vector3D (-0.5) 0 1)   ,
  -- BOTTOM LEFT                                      
  Triangle3D (Vector3D 0 0 0)        (Vector3D (-0.5) 0 1)   (Vector3D 0 0.5 1)      ,
  -- TOP RIGHT
  Triangle3D (Vector3D 0 (-0.5) 1)   (Vector3D 0 0 0)        (Vector3D 0.5 0 1)      ,
  -- BOTTOM RIGHT
  Triangle3D (Vector3D 0.5 0 1)      (Vector3D 0 0 0)        (Vector3D 0 (0.5) 1)    ,
  -- BACK LEFT
  Triangle3D (Vector3D 0 (-0.5) 1)   (Vector3D 0 0.5 1)      (Vector3D (-0.5) 0 1)   ,
  -- BACK RIGHT
  Triangle3D (Vector3D 0.5 0 1)      (Vector3D 0 0.5 1)      (Vector3D 0 (-0.5) 1)   ]
  $ Col 1 0 0 1


-- Rotation functions

rotateX :: Float -> Vector3D -> Vector3D
rotateX r (Vector3D x y z) = Vector3D x rotY rotZ
  where rotY = (y*(cos r)) + (z*(-(sin r)))
        rotZ = (y*(sin r)) + (z*(cos r))

rotateY :: Float -> Vector3D -> Vector3D
rotateY r (Vector3D x y z) = Vector3D rotX y rotZ
  where rotX = (x*(cos r)) + (z*(sin r))
        rotZ = (x*(-(sin r))) + (z*(cos r))

rotateZ :: Float -> Vector3D -> Vector3D
rotateZ r (Vector3D x y z) = Vector3D rotX rotY z
  where rotX = (x*(cos r)) + (y*(-(sin r)))
        rotY = (x*(sin r)) + (y*(cos r))

rotatePoint :: Angular3D -> Vector3D -> Vector3D
rotatePoint (Angular3D x y z) = (rotateX x) . (rotateY y) . (rotateZ z)

rotateTri :: Angular3D -> Triangle3D -> Triangle3D
rotateTri a (Triangle3D p1 p2 p3) = Triangle3D p1r p2r p3r
  where p1r = rotatePoint a p1
        p2r = rotatePoint a p2
        p3r = rotatePoint a p3

rotateObj :: Angular3D -> Object3D -> Object3D
rotateObj a (Object3D triangles c) = Object3D (map (rotateTri a) triangles) c


-- Transform functions

transformX :: Float -> Vector3D -> Vector3D
transformX t (Vector3D x y z) = Vector3D (x+t) y z

transformY :: Float -> Vector3D -> Vector3D
transformY t (Vector3D x y z) = Vector3D x (y+t) z

transformZ :: Float -> Vector3D -> Vector3D
transformZ t (Vector3D x y z) = Vector3D x y (z+t)

transformPoint :: Vector3D -> Vector3D -> Vector3D
transformPoint (Vector3D x y z) = (transformX x) . (transformY y) . (transformZ z)

transformTriangle :: Vector3D -> Triangle3D -> Triangle3D
transformTriangle v (Triangle3D p1 p2 p3) = Triangle3D p1t p2t p3t
  where p1t = (transformPoint v p1)
        p2t = (transformPoint v p2)
        p3t = (transformPoint v p3)

transformObj :: Vector3D -> Object3D -> Object3D
transformObj v (Object3D triangles c) = Object3D (map (transformTriangle v) triangles) c


-- Manipulation

manipulateObj :: Positional3D -> Object3D -> Object3D
manipulateObj (Positional3D v a) = (transformObj v) . (rotateObj a)


-- Projection functions

projectPoint :: Float -> Float -> Float -> Float -> Vector3D -> Vector3D
projectPoint near far fov aspr (Vector3D x y z) = 
  if proW /= 0.0 
  then Vector3D (proX/proW) (proY/proW) (proZ/proW)
  else Vector3D proX proY proZ
  where fovRad = 1.0 / (tan $ fov * 0.5 / 180.0 * pi)
        proX = (x*aspr*fovRad)
        proY = (y*fovRad)
        proZ = (z*(far/(far-near))) + (((-far)*near)/(far-near))
        proW = z

projectPoint' :: Vector3D -> Vector3D
projectPoint' = projectPoint 0.1 1000.0 70.0 (600.0/800.0)
        
projectPoint'' :: Vector3D -> Vector3D
projectPoint'' (Vector3D x y z) = Vector3D x y z
        
projectTriangle :: Triangle3D -> Triangle3D
projectTriangle (Triangle3D p1 p2 p3) =
  Triangle3D (projectPoint' p1) (projectPoint' p2) (projectPoint' p3)

projectObj :: Object3D -> Object3D
projectObj (Object3D triangles c) =
  Object3D (map projectTriangle triangles) c


-- Triangle culling based on normal, this is done after projection

cullTriangles :: Object3D -> Object3D
cullTriangles (Object3D triangles c) =
  Object3D (filter normalNegative triangles) c
  where normalNegative :: Triangle3D -> Bool
        normalNegative (Triangle3D (Vector3D x1 y1 _) (Vector3D x2 y2 _) (Vector3D x3 y3 _)) =
          ((x2-x1)*(y3-y1) - (y2-y1)*(x3-x1)) < 0


-- 2D Scaling

scalePoint :: Float -> Float -> Vector3D -> Vector3D
scalePoint sx sy (Vector3D x y z) = Vector3D xs ys zs
  where xs = sx * x
        ys = sy * y
        zs = z * 20000

scaleTriangle :: Float -> Float -> Triangle3D -> Triangle3D
scaleTriangle sx sy (Triangle3D p1 p2 p3) = Triangle3D p1s p2s p3s
  where p1s = scalePoint sx sy p1
        p2s = scalePoint sx sy p2
        p3s = scalePoint sx sy p3

scaleObj :: Float -> Float -> Object3D -> Object3D
scaleObj sx sy (Object3D triangles c) =
  Object3D (map (scaleTriangle sx sy) triangles) c


-- Convert my triangle types to render-able types

tri2Wire :: Triangle3D -> Picture
tri2Wire (Triangle3D (Vector3D x1 y1 _) (Vector3D x2 y2 _) (Vector3D x3 y3 _)) = 
  Color green $ Line [(x1, y1), (x2, y2), (x3, y3), (x1, y1)]

tri2Poly :: Col -> Vector3D -> Triangle3D -> Picture
tri2Poly (Col r g b a)
         (Vector3D xl yl zl) 
         (Triangle3D (Vector3D x1 y1 z1) (Vector3D x2 y2 z2) (Vector3D x3 y3 z3)) = 
  Color (makeColor (dp*r) (dp*g) (dp*b) a) $ Polygon [(x1, y1), (x2, y2), (x3, y3)]
  where xn = (y2-y1)*(z3-z1) - (z2-z1)*(y3-y1)
        yn = (z2-z1)*(x3-x1) - (x2-x1)*(z3-z1)
        zn = (x2-x1)*(y3-y1) - (y2-y1)*(x3-x1)
        nl = sqrt(xn*xn + yn*yn + zn*zn)
        ll = sqrt(xl*xl + yl*yl + zl*zl)
        dp = (xn/nl) * (xl/ll) + (yn/nl) * (yl/ll) + (zn/nl) * (zl/ll)

obj2Poly :: Vector3D -> Object3D -> Picture
obj2Poly l (Object3D triangles c) = Pictures $ map (tri2Poly c l) triangles

obj2PolyWire :: Vector3D -> Object3D -> Picture
obj2PolyWire l (Object3D triangles c) = Pictures [
  Pictures (map (tri2Poly c l) triangles),
  Pictures (map (tri2Wire) triangles)]
 
-- Orders objects for rendering

orderObjects :: [Object3D] -> [Object3D]
orderObjects os = reverse $ sortOn averageZObj os
  where averageZObj :: Object3D -> Float
        averageZObj (Object3D triangles _) = 
          (sum (map averageZTri triangles))/(fromIntegral (length triangles) :: Float)
        averageZTri :: Triangle3D -> Float
        averageZTri (Triangle3D (Vector3D _ _ z1) (Vector3D _ _ z2) (Vector3D _ _ z3)) =
          (z1 + z2 + z3) / 3


-- Convert object to render-able type

renderable :: [Object3D] -> Picture
renderable = 
  (Pictures) .
  (map $ obj2PolyWire (Vector3D 0 (0.4) (-0.6))) .
  (map $ scaleObj 800 600) .
  (map $ cullTriangles) .
  (map $ projectObj)


picture :: Float -> Picture
picture time = renderable . orderObjects $ [
  manipulateObj (Positional3D (Vector3D (0) (0.2) (((sin time)*4)+10)) (Angular3D (time*1) (time*2) (time*3))) cube
  ,
  manipulateObj (Positional3D (Vector3D (0) (-0.2) (((cos time)*4)+10)) (Angular3D (time*1) (time*2) (time*3))) boid
  ]
  --manipulateObj (Positional3D (Vector3D 0 0 2) (Angular3D (time) (time) (time))) boid]
  --manipulateObj (Positional3D (Vector3D 0 0 2) (Angular3D 0 0 (time))) boid]
  --manipulateObj (Positional3D (Vector3D 0 0 2) (Angular3D 0 (time) 0)) boid]
  --manipulateObj (Positional3D (Vector3D 0 0 2) (Angular3D (time) 0 0)) boid]

-- Main

main :: IO ()
main = animate (InWindow "CUBE" (800, 600) (20, 20)) black picture


-- Setting up a super simple state driven simulation

data State = State Float deriving Show

model :: State -> State 
model (State n) = State $ n + 1

render :: State -> Picture
render s = (Color green) . text . show $ s

step :: ViewPort -> Float -> State -> State
step v t ls = model ls

test :: IO ()
test = simulate (InWindow "CUBE" (800, 600) (20, 20)) black 30 (State 10.0) render step
