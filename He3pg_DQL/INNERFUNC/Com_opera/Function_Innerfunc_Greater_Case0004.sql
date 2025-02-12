-- @owner: yuchen
-- @testpoint: 比较操作符>,比较类型:INTEGER&bigint
drop table if exists ts_zhparser;
CREATE TABLE ts_zhparser(id INTEGER, index bigint);
INSERT INTO ts_zhparser VALUES(767188, 188);
select * from ts_zhparser where id > index;
drop table if exists ts_zhparser;