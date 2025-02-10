-- @testpoint: Regress, Function, Enum
-- @owner: zhangtao

-- 设置搜索路径
SET search_path = collate_tests;


-- 枚举类型转换为文本类型并拼接字符串，成功
SELECT 'red'::rainbow::text || 'hithere';

-- 文本类型转换为枚举类型并进行比较，成功
SELECT 'red'::text::rainbow = 'red'::rainbow;


