-- @testpoint: Regress, Function, DDL_Geometry
-- @owner: zhangwenlin 
-- 用例描述：对PATH_TBL表中的路径进行平移操作。

-- Step1：路径的平移操作，成功
SELECT '' AS eight, p1.f1 + point '(10,10)' AS dist_add
FROM PATH_TBL p1;