-- @testpoint: Regress, Function, Float8
-- @owner: zhangtao
-- 设置搜索路径
SET search_path = collate_tests;



-- 插入NaN，成功
SELECT 'NaN'::float8;

-- 插入小写的NaN，成功
SELECT 'nan'::float8;

-- 插入带空格的NaN，成功
SELECT '   NAN  '::float8;

-- 插入正无穷，成功
SELECT 'infinity'::float8;

-- 插入负无穷，成功
SELECT '          -INFINiTY   '::float8;

-- 插入格式错误的NaN，预期失败
SELECT 'N A N'::float8;

-- 插入格式错误的NaN，预期失败
SELECT 'NaN x'::float8;

-- 插入格式错误的无穷，预期失败
SELECT ' INFINITY    x'::float8;