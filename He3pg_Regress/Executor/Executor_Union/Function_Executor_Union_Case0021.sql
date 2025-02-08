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

-- 检查子查询的自然排序（即子查询本身的排序顺序）包含多余路径键（排序键）时，是否能够正确处理并优化外部查询所需的排序，预期成功
explain (costs off)
select distinct q1 from
    (select distinct * from int8_tbl i81
     union all
     select distinct * from int8_tbl i82) ss
where q2 = q2;

select distinct q1 from
    (select distinct * from int8_tbl i81
     union all
     select distinct * from int8_tbl i82) ss
where q2 = q2;

explain (costs off)
select distinct q1 from
    (select distinct * from int8_tbl i81
     union all
     select distinct * from int8_tbl i82) ss
where -q1 = q2;

select distinct q1 from
    (select distinct * from int8_tbl i81
     union all
     select distinct * from int8_tbl i82) ss
where -q1 = q2;

-- 清理环境
drop table INT8_TBL;