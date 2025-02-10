-- @owner chenyingrui
-- @testpoint: 输入时间相减

DROP TABLE IF EXISTS test_time07;
CREATE TABLE test_time07 (name time);
insert into test_time07 values (time '21:21:17' - time '09:21:17');
select * from test_time07;
DROP TABLE test_time07;
