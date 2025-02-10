-- @testpoint: Regress, Function, Enum
-- @owner: zhangtao

-- 设置搜索路径
SET search_path = collate_tests;



-- 创建新的枚举类型，成功
CREATE TYPE insenum AS ENUM ('L1', 'L2');

-- 插入多个值到枚举类型，成功
ALTER TYPE insenum ADD VALUE 'i1' BEFORE 'L2';
ALTER TYPE insenum ADD VALUE 'i2' BEFORE 'L2';
-- 省略中间的插入操作...
ALTER TYPE insenum ADD VALUE 'i29' BEFORE 'L2';
ALTER TYPE insenum ADD VALUE 'i30' BEFORE 'L2';

-- 查询枚举值及其排序顺序，成功
SELECT enumlabel,
       CASE WHEN enumsortorder > 20 THEN NULL ELSE enumsortorder END AS so
FROM pg_enum
WHERE enumtypid = 'insenum'::regtype
ORDER BY enumsortorder;


--清理环境
drop TYPE insenum;