-- @owner: lvweijie
-- @testpoint: 存储过程中修改表数据,成功

--step1:建表并插入数据 expect:成功
drop table if exists t_alter_procedure_0043;
create table t_alter_procedure_0043(c_int int,c_text text);
insert into t_alter_procedure_0043 values (10,'test1'),(15,'test2'),(20,'test3');

--step2:创建存储过程 expect:成功
CREATE OR REPLACE PROCEDURE p_alter_procedure_0043()
LANGUAGE plpgsql
AS $$
BEGIN
    UPDATE t_alter_procedure_0043
    SET c_text = 'update_test3'
    WHERE c_int = 20;
END;
$$;
/

--step4:调用存储过程 expect:成功
call p_alter_procedure_0043();

--step5:清理环境 expect:成功
drop procedure p_alter_procedure_0043;
drop table t_alter_procedure_0043;