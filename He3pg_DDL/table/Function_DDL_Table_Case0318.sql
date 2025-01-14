-- @owner: haomeng802
-- @date: 2023/4/21
-- @testpoint: 未开启TDE功能，修改表透明数据加密密钥轮转，合理报错

--step1：查看tde； expect：未开启为off
show enable_tde;

--step2：建表; expect：成功
drop table if exists t_table_case0318 cascade;
create table t_table_case0318(col int);

--step3:设置CMK的id编号; expect:设置成功
alter system set tde_cmk_id to 'test';

--step4：执行alter table ENCRYPTION KEY ROTATION; expect：合理报错
alter table t_table_case0318 ENCRYPTION KEY ROTATION;

--step5：清理环境; expect：成功
drop table t_table_case0318;
