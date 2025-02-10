-- @testpoint: Regress, Function, DDL_Circle
-- @owner: lidiankun

--测试用例41: 清理测试环境
--Step 1:
DROP TABLE IF EXISTS circle_tbl;
--Step 2:
DROP routine IF EXISTS circle_tangent(circle, circle) cascade ;
--Step 3:
DROP operator IF EXISTS ## (circle, circle);
