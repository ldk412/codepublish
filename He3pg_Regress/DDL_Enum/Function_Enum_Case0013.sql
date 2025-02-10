Function_Enum_Case0002.sql-- @testpoint: Regress, Function, Enum
-- @owner: zhangtao

-- 设置搜索路径
SET search_path = collate_tests;



-- 添加已存在的值，预期失败
ALTER TYPE planets ADD VALUE 'mercury';  --fail

-- 添加已存在的值，但使用`IF NOT EXISTS`，成功
ALTER TYPE planets ADD VALUE IF NOT EXISTS 'mercury';

-- 验证最后一个枚举值是否正确，成功
SELECT enum_last(NULL::planets);

-- 添加新值并验证最后一个枚举值，成功
ALTER TYPE planets ADD VALUE IF NOT EXISTS 'pluto';
SELECT enum_last(NULL::planets);