-- @testpoint: Regress, Function, Excutor_partition_aggregate
-- @owner: jikang 
-- 测试用例 1：删除表

-- 删除表，预期成功
drop table if exists pagg_tab;
drop table if exists pagg_tab_p1;
drop table if exists pagg_tab_p2;
drop table if exists pagg_tab_p3;
drop table if exists pagg_tab1;
drop table if exists pagg_tab1_p1;
drop table if exists pagg_tab1_p2;
drop table if exists pagg_tab1_p3;
drop table if exists pagg_tab2;
drop table if exists pagg_tab2_p1;
drop table if exists pagg_tab2_p2;
drop table if exists pagg_tab2_p3;
drop table if exists pagg_tab_m;
drop table if exists pagg_tab_m_p1;
drop table if exists pagg_tab_m_p2;
drop table if exists pagg_tab_m_p3;

drop table if exists pagg_tab_ml;
drop table if exists pagg_tab_ml_p1;
drop table if exists pagg_tab_ml_p2;
drop table if exists pagg_tab_ml_p2_s1;
drop table if exists pagg_tab_ml_p2_s2;

drop table if exists pagg_tab_ml_p3;
drop table if exists pagg_tab_ml_p3_s1;
drop table if exists pagg_tab_ml_p3_s2;

drop table if exists pagg_tab_para_p1;
drop table if exists pagg_tab_para_p2;
drop table if exists pagg_tab_para_p3;

drop table if exists pagg_tab_para;
drop table if exists pagg_tab_para_p1;
drop table if exists pagg_tab_para_p2;
drop table if exists pagg_tab_para_p3;

--创建表脚本，用例2,3,4,26,46,52,63