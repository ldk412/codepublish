
--  @testpoint: --验证group by 中字段的大小写
-- @owner: yuchen

drop table if EXISTS false_1 CASCADE;
create table false_1(A int,b CHAR(10));

--expect:成功
select * from false_1;
select sum(a),b from false_1 group by b order by 1,2;
select sum(a),b from false_1 group by B;

drop table if EXISTS false_1 CASCADE;
