-- @owner: huangwei
-- @testpoint: 聚集函数var_samp，入参为二进制类型,合理报错

drop table if exists t_nvl_rca_tab;

--预期失败：ERROR: type "raw" does not exist
create table t_nvl_rca_tab(col_1 raw);
--预期失败：ERROR: relation "t_nvl_rca_tab" does not exist
insert into t_nvl_rca_tab values (HEXTORAW('DEADBEEF'));
select var_samp(col_1) from t_nvl_rca_tab;

drop table if exists t_nvl_rca_tab;