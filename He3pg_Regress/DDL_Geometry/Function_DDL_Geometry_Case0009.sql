-- @testpoint: Regress, Function, DDL_Geometry
-- @owner: zhangwenlin
-- 用例描述：对BOX_TBL表中的盒子进行平移操作。

-- Step1：盒子的平移操作，成功
SELECT '' AS twentyfour, b.f1 + p.f1 AS translation
FROM BOX_TBL b, POINT_TBL p;

-- Step2：盒子的平移操作（减法），成功
SELECT '' AS twentyfour, b.f1 - p.f1 AS translation
FROM BOX_TBL b, POINT_TBL p;