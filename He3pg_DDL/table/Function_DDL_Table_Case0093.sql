
-- @testpoint: 列存表的表级外键约束，不支持合理报错
-- @owner: jikang
DROP TABLE IF EXISTS t1 ;
DROP TABLE IF EXISTS example;
CREATE TABLE example (
        a integer,
        b integer,
        c integer,
        PRIMARY KEY (b, c)
    );


CREATE TABLE t1 (
        a integer PRIMARY KEY,
        b integer,
        c integer,
        FOREIGN KEY (b, c) REFERENCES example (b, c)
    );
DROP TABLE IF EXISTS t1 ;
DROP TABLE IF EXISTS example;
