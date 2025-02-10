-- @testpoint: Regress, Function, Enum
-- @owner: zhangtao

-- 设置搜索路径
SET search_path = collate_tests;


-- 测试有效的枚举值，成功
SELECT 'red'::rainbow;




