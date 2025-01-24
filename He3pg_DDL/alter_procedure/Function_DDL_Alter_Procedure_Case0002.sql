-- @owner: lvweijie
-- @testpoint: 创建包含参数的存储过程
-- step1:创建存储过程 expect:成功
CREATE OR REPLACE PROCEDURE p_alter_procedure_0002(OUT var1 TEXT)
LANGUAGE plpgsql
AS $$
DECLARE
BEGIN
    var1 := (SELECT 1 + 2);
END;
$$;

--step2:修改存储过程名称不指定参数类型 expect:合理报错
alter procedure p_alter_procedure_0002(var1 out) rename to p_alter_procedure_0002_01;

--step3:清理环境 expect:成功
DROP PROCEDURE IF EXISTS p_alter_procedure_0002_01;