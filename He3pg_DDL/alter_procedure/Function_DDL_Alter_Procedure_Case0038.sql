-- @owner: lvweijie
-- @testpoint: 修改函数稳定性为 immutable 后进行参数的简单运算,成功

--step1: 创建函数 expect: 成功
CREATE OR REPLACE FUNCTION p_alter_function_0038()
RETURNS int
LANGUAGE plpgsql
AS $$
DECLARE
    var1 int;
BEGIN
    var1 := 1 + 3;
    RETURN var1;
END;
$$;

--step2: 修改函数稳定性为 immutable expect: 成功
ALTER FUNCTION p_alter_function_0038() IMMUTABLE;

--step3: 调用函数 expect: 成功
SELECT p_alter_function_0038();

--step4: 清理环境 expect: 成功
DROP FUNCTION IF EXISTS p_alter_function_0038();