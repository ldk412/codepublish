-- @testpoint: Regress, Function, Executor_Union
-- @owner: zhongshikang

-- 创建表，预期成功
drop table if exists INT8_TBL;
CREATE TABLE INT8_TBL(q1 int8, q2 int8);
INSERT INTO INT8_TBL VALUES('  123   ','  456');
INSERT INTO INT8_TBL VALUES('123   ','4567890123456789');
INSERT INTO INT8_TBL VALUES('4567890123456789','123');
INSERT INTO INT8_TBL VALUES(+4567890123456789,'4567890123456789');
INSERT INTO INT8_TBL VALUES('+4567890123456789','-4567890123456789');

-- 检查 与追加关系(UNION ALL)相关常量条件简化为AND形式，预期成功
explain (costs off)
select * from
    (select *, 0 as x from int8_tbl a
     union all
     select *, 1 as x from int8_tbl b) ss
where (x = 0) or (q1 >= q2 and q1 <= q2);
select * from
    (select *, 0 as x from int8_tbl a
     union all
     select *, 1 as x from int8_tbl b) ss
where (x = 0) or (q1 >= q2 and q1 <= q2);

-- 清理环境
drop table INT8_TBL;