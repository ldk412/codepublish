--  @owner: liangxiaohai
--  @testpoint:cursor声明游标，使用value子句，子句类型为日期/时间类型；


START TRANSACTION;
DECLARE cursor23 CURSOR FOR VALUES 
    (DATE '2020-08-12',  -- 日期
     TIME WITHOUT TIME ZONE '16:38:22',  -- 时间（无时区）
     TIME WITH TIME ZONE '16:40:40-08:00',  -- 时间（有时区）
     TIMESTAMP WITHOUT TIME ZONE '2020-08-12 16:38:22',  -- 时间戳（无时区）
     TIMESTAMP WITH TIME ZONE '2020-08-12 16:40:40-08:00',  -- 时间戳（有时区）
     TIMESTAMP '2020-08-12 16:40:06');  -- 时间戳（默认无时区）

FETCH FORWARD 6 FROM cursor23;
CLOSE cursor23;
COMMIT;
