-- @owner chenyingrui
-- @testpoint: 输入时间相加，合理报错ERROR: operator is not unique: time without time zone + time without time zone

DROP TABLE IF EXISTS test_time06;
CREATE TABLE test_time06 (name time);
insert into  test_time06 values (time '11:21:17' + time '09:21:17');
DROP TABLE test_time06;