-- @testpoint: Regress, Function, Transaction_Eric
-- @owner: zhongshikang 
-- 测试事务提交（Cursor 测试），预期成功
--start_ignore
drop table if exists ic_test_1;
--end_ignore
create table ic_test_1 as select i as c1, i as c2 from generate_series(1, 100000) i;
begin;
declare ic_test_cursor_c1 cursor for select * from ic_test_1;
commit;
drop table ic_test_1;