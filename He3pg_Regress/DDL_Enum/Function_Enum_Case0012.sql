Function_Enum_Case0002.sql-- @testpoint: Regress, Function, Enum
-- @owner: zhangtao

-- 设置搜索路径
SET search_path = collate_tests;



-- 添加过长的枚举值，预期失败
ALTER TYPE planets ADD VALUE
  'plutoplutoplutoplutoplutoplutoplutoplutoplutoplutoplutoplutoplutopluto';  --fail

-- 添加不存在的值到指定位置，预期失败
ALTER TYPE planets ADD VALUE 'pluto' AFTER 'zeus';  --fail