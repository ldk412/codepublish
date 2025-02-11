-- @testpoint: Regress, Function, DDL_Insert_conflict
-- @owner: lijing3 
-- 测试部分唯一索引冲突，预期成功
insert into insertconflicttest values (23, 'Blackberry') on conflict (key) where fruit like '%berry' and fruit = 'inconsequential' do nothing;