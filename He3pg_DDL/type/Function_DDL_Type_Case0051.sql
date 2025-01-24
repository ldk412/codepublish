-- @owner: zhangshuai3
-- @testpoint: 存储过程中引用自定义类型做参数

--step1:创建自定义type
CREATE TYPE MSG_RET_T AS
    (
    RET_CODE VARCHAR(6),  -- 交易返回代码
    RET_MSG  VARCHAR(512) -- 交易返回信息
    );
--step2:创建存储过程
create or replace procedure p_test() as
    $$
begin
drop table if exists t_test;
create table t_test
(
    i MSG_RET_T
);
end; $$ language plpgsql;
/
--step3:调用存储过程
call p_test();
--step4:清理环境
drop type MSG_RET_T cascade;
drop procedure p_test;
drop table t_test;