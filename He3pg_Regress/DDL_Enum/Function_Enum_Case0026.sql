-- @testpoint: Regress, Function, Enum
-- @owner: zhangtao

-- 设置搜索路径
SET search_path = collate_tests;



-- 创建基于枚举类型的域，成功
CREATE DOMAIN rgb AS rainbow CHECK (VALUE IN ('red', 'green', 'blue'));

-- 测试有效的域值，成功
SELECT 'red'::rgb;

-- 测试无效的域值，预期失败
SELECT 'purple'::rgb;  --fail

-- 测试通过显式类型转换绕过检查，预期失败
SELECT 'purple'::rainbow::rgb;  --fail

-- 删除域，成功
DROP DOMAIN rgb;

