-- @testpoint: Regress, Function, Enum
-- @owner: zhangtao

-- 设置搜索路径
SET search_path = collate_tests;



-- 添加新值到枚举类型，成功
ALTER TYPE planets ADD VALUE 'uranus';