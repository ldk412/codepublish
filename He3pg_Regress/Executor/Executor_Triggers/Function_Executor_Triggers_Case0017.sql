-- @testpoint: Regress, Function, Executor_Triggers
-- @owner: liangjingwen 
-- 删除触发器并测试（预期成功）
drop trigger trigger_alpha on trigtest;
insert into trigtest values(1, 'foo');
-- 更新数据
update trigtest set f2 = f2 || 'bar';
-- 删除数据
delete from trigtest;