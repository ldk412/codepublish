-- @testpoint: Regress, Function, Enum
-- @owner: zhangtao

-- 设置搜索路径
SET search_path = collate_tests;



-- 查询枚举类型的第一个值，成功
SELECT enum_first(NULL::rainbow);

-- 查询枚举类型的最后一个值，成功
SELECT enum_last('green'::rainbow);

-- 查询枚举类型的范围，成功
SELECT enum_range(NULL::rainbow);


-- 清理测试环境
DROP SCHEMA collate_tests CASCADE;