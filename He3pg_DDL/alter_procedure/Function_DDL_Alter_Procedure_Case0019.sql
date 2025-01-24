-- @owner: lvweijie
-- @testpoint: 系统管理员修改存储过程所有者,当前用户不是新所有者角色的成员,成功

--step1:创建用户 expect:成功
--step1:创建用户 expect:成功
DROP USER IF EXISTS u_alter_procedure_0019;
CREATE USER u_alter_procedure_0019 WITH PASSWORD 'test@123';

--step2:创建procedure expect:成功
CREATE OR REPLACE PROCEDURE p_alter_procedure_0019()
LANGUAGE plpgsql
AS $$
DECLARE
    var1 int := 1;
    var2 int := 2;
BEGIN
    DROP TABLE IF EXISTS t_alter_procedure_0019;
    CREATE TABLE t_alter_procedure_0019(c_int int);
    INSERT INTO t_alter_procedure_0019 VALUES (var1), (var2);
END;
$$;

--step3:修改procedure的所有者为新建用户 expect:成功
ALTER PROCEDURE p_alter_procedure_0019() OWNER TO u_alter_procedure_0019;

--step4:联合系统表pg_proc,pg_authid查询procedure的所有者
SELECT rolname
FROM pg_authid
WHERE oid = (SELECT proowner FROM pg_proc WHERE proname = 'p_alter_procedure_0019');

--step5:清理环境 expect:成功
DROP PROCEDURE IF EXISTS p_alter_procedure_0019;
DROP USER IF EXISTS u_alter_procedure_0019;