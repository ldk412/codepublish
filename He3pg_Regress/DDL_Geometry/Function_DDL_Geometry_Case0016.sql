-- @testpoint: Regress, Function, DDL_Geometry
-- @owner: zhangwenlin 
-- 用例描述：对PATH_TBL表中的路径进行缩放和旋转操作。

-- Step1：路径的缩放和旋转操作，成功
SELECT '' AS eight, p1.f1 * point '(2,-1)' AS dist_mul
FROM PATH_TBL p1;