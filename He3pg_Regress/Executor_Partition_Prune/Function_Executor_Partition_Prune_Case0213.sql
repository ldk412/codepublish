-- @testpoint: Regress, Function, Executor_Partition_Prune
-- @owner: huangwei
-- 清理测试环境
drop table list_part;
drop function list_part_fn;
drop function explain_parallel_append;
drop table boolvalues;
drop table pp_recpart;
drop type pp_rectype;
drop table pp_intrangepart;
drop table inh_lp1;
drop table inh_lp2;
drop table inh_lp;
drop table pp_arrpart;
drop table pp_lp;