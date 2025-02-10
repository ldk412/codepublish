Function_Enum_Case0002.sql-- @testpoint: Regress, Function, Enum
-- @owner: zhangtao

-- 设置搜索路径
SET search_path = collate_tests;

-- 测试无效的枚举值，预期失败
SELECT 'mauve'::rainbow;  --fail



