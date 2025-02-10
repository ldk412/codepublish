-- @testpoint: Regress, Function, Float8
-- @owner: zhangtao
-- 设置搜索路径
SET search_path = collate_tests;




-- 查询所有数据，成功
SELECT '' AS five, * FROM FLOAT8_TBL;

-- 查询不等于特定值的数据，成功
SELECT '' AS four, f.* FROM FLOAT8_TBL f WHERE f.f1 <> '1004.3';

-- 查询等于特定值的数据，成功
SELECT '' AS one, f.* FROM FLOAT8_TBL f WHERE f.f1 = '1004.3';

-- 查询小于特定值的数据，成功
SELECT '' AS three, f.* FROM FLOAT8_TBL f WHERE '1004.3' > f.f1;

-- 查询大于特定值的数据，成功
SELECT '' AS three, f.* FROM FLOAT8_TBL f WHERE  f.f1 < '1004.3';

-- 查询大于等于特定值的数据，成功
SELECT '' AS four, f.* FROM FLOAT8_TBL f WHERE '1004.3' >= f.f1;

-- 查询小于等于特定值的数据，成功
SELECT '' AS four, f.* FROM FLOAT8_TBL f WHERE  f.f1 <= '1004.3';