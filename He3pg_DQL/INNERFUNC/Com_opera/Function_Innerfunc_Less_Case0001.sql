-- @owner: yuchen
-- @testpoint: 比较操作符<,比较类型:int
drop table if exists ts_zhparser;
CREATE TABLE ts_zhparser(id int, index int);
INSERT INTO ts_zhparser VALUES(2, 100);
select * from ts_zhparser where id < index;
drop table if exists ts_zhparser;
