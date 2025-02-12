-- @testpoint: Regress, Function, Select_Parallel
-- @owner: ruanxiaodong


-- 测试在删除活动角色后，并行查询的合理性。
-- 预期成功

drop role if exists regress_parallel_worker; 
-- 如果存在，删除角色 regress_parallel_worker

create role regress_parallel_worker; 
-- 创建角色 regress_parallel_worker

set role regress_parallel_worker; 
-- 将当前会话的角色设置为 regress_parallel_worker

reset session authorization; 
-- 重置会话授权，恢复默认角色

drop role regress_parallel_worker; 
-- 删除角色 regress_parallel_worker

set force_parallel_mode = 1; 
-- 强制启用并行模式

select count(*) from tenk1; 
-- 执行一个简单的查询，测试并行查询是否正常工作

reset force_parallel_mode; 
-- 恢复默认的并行模式设置

reset role; 
-- 恢复默认角色