-- @testpoint: Regress, Function, Executor_Triggers
-- @owner: liangjingwen 
-- 创建表并测试多个触发器（预期成功）

create table trigtest (f1 int, f2 text);
create function f1_times_10() returns trigger as
$$ begin new.f1 := new.f1 * 10; return new; end $$ language plpgsql;
create trigger trigger_alpha
	before insert or update on trigtest
	for each row execute procedure f1_times_10();
create trigger trigger_zed
	before insert or update on trigtest
	for each row execute procedure f1_times_10();
insert into trigtest values(1, 'foo');
-- 更新数据，触发器修改值
update trigtest set f2 = f2 || 'bar';
-- 删除数据
delete from trigtest;