-- @owner: zhangshuai3
-- @testpoint: 在procedure中创建自定义类型

--step1:在procedure中创建自定义类型
create or replace procedure p_test() as
$$
begin
CREATE TYPE MSG_RET_T AS
    (
    RET_CODE VARCHAR(6),  -- 交易返回代码
    RET_MSG  VARCHAR(512) -- 交易返回信息
    );
end; $$ language plpgsql;
/
--step2:调用存储过程
call p_test();
--step3:使用新建自定义类型建表
drop table if exists t_procdure_test_0050;
create table t_procdure_test_0050
(
    id     int,
    c_type MSG_RET_T
);
--step4:清理环境
drop procedure p_test;
drop type MSG_RET_T cascade;
drop table t_procdure_test_0050 cascade;