-- @testpoint: Regress, Function, Enum
-- @owner: zhangtao

-- 设置搜索路径
SET search_path = collate_tests;



-- 创建枚举类型的数组，成功
SELECT '{red,green,blue}'::rainbow[];

-- 查询数组中的特定元素，成功
SELECT ('{red,green,blue}'::rainbow[])[2];

-- 测试`ANY`操作符，成功
SELECT 'red' = ANY ('{red,green,blue}'::rainbow[]);
SELECT 'yellow' = ANY ('{red,green,blue}'::rainbow[]);

-- 测试`ALL`操作符，成功
SELECT 'red' = ALL ('{red,green,blue}'::rainbow[]);
SELECT 'red' = ALL ('{red,red}'::rainbow[]);

