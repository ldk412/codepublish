-- @testpoint: Regress, Function, Storage_Plancache
-- @owner: zhongshikang 
-- 创建分区表
CREATE TABLE pc_list_parted (a int) PARTITION BY LIST (a);
CREATE TABLE pc_list_part_null PARTITION OF pc_list_parted FOR VALUES IN (NULL);
CREATE TABLE pc_list_part_1 PARTITION OF pc_list_parted FOR VALUES IN (1);
CREATE TABLE pc_list_part_def PARTITION OF pc_list_parted DEFAULT;

-- 创建准备语句
PREPARE pstmt_def_insert (int) AS INSERT INTO pc_list_part_def VALUES ($1);
EXECUTE pstmt_def_insert(NULL); -- 预期失败：违反分区约束
-- 错误：
--  ERROR:  new row for relation "pc_list_part_def" violates partition constraint
--  DETAIL:  Failing row contains (NULL).

EXECUTE pstmt_def_insert(1); -- 预期失败：违反分区约束
-- 错误：
--  ERROR:  new row for relation "pc_list_part_def" violates partition constraint
--  DETAIL:  Failing row contains (1).

CREATE TABLE pc_list_part_2 PARTITION OF pc_list_parted FOR VALUES IN (2);
EXECUTE pstmt_def_insert(2);
-- 错误：
--  ERROR:  new row for relation "pc_list_part_def" violates partition constraint
--  DETAIL:  Failing row contains (2).
alter table pc_list_parted detach partition pc_list_part_null;
execute pstmt_def_insert(null);-- 预期成功

drop table pc_list_part_1;

execute pstmt_def_insert(1);-- 预期成功
-- 清理分区表
drop table pc_list_parted, pc_list_part_null;
deallocate pstmt_def_insert;