-- @owner: lvweijie
-- @testpoint: 系统管理员修改procedure所属模式为public，成功

--step1:创建schema expect:成功
DROP SCHEMA IF EXISTS s_alter_procedure_0015;
CREATE SCHEMA s_alter_procedure_0015;

--step2:切换至新建schema,创建procedure expect:成功
SET search_path = s_alter_procedure_0015;
CREATE OR REPLACE PROCEDURE p_alter_procedure_0015()
LANGUAGE plpgsql
AS $$
DECLARE
    var1 int := 1;
    var2 int := 2;
BEGIN
    DROP TABLE IF EXISTS t_alter_procedure_0015;
    CREATE TABLE t_alter_procedure_0015(c_int int);
    INSERT INTO t_alter_procedure_0015 VALUES (var1), (var2);
END;
$$;

--step3:系统管理员修改procedure的所属模式为public expect:成功
ALTER PROCEDURE p_alter_procedure_0015() SET SCHEMA public;

--step4:结合系统表pg_proc,pg_namespace查询存储过程所属schema expect:返回public
SELECT nspname 
FROM pg_namespace 
WHERE oid = (SELECT pronamespace FROM pg_proc WHERE proname = 'p_alter_procedure_0015');

--step5:清理环境 expect:成功
SET search_path = public;
DROP PROCEDURE IF EXISTS p_alter_procedure_0015;
DROP SCHEMA IF EXISTS s_alter_procedure_0015 CASCADE;