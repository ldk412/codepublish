-- @testpoint: Regress, Function, DML_create_view
-- @owner: xuhaixia 
-- 创建视图 tt1，成功
CREATE VIEW tt1 AS
  SELECT * FROM (
    VALUES
       ('abc'::varchar(3), '0123456789', 42, 'abcd'::varchar(4)),
       ('0123456789', 'abc'::varchar(3), 42.12, 'abc'::varchar(4))
  ) vv(a,b,c,d);

-- 查询视图定义，成功
\d+ tt1
-- 输出：
--                                View "testviewschm2.tt1"
--  Column |         Type         | Collation | Nullable | Default | Storage  | Description 
-- --------+----------------------+-----------+----------+---------+----------+-------------
--   a     | character varying    |           |          |         | extended | 
--   b     | character varying    |           |          |         | extended | 
--   c     | numeric              |           |          |         | main     | 
--   d     | character varying(4) |           |          |         | extended | 
-- View definition:
--  SELECT vv.a,
--     vv.b,
--     vv.c,
--     vv.d
--    FROM ( VALUES ('abc'::character varying(3),'0123456789'::character varying,42,'abcd'::character varying(4)), ('0123456789'::character varying,'abc'::character varying(3),42.12,'abc'::character varying(4))) vv(a, b, c, d);

-- 查询视图数据，成功
SELECT * FROM tt1;
-- 输出：
--      a      |     b      |   c   |  d   
-- ------------+------------+-------+------
--  abc        | 0123456789 |    42 | abcd
--  0123456789 | abc        | 42.12 | abc
-- (2 rows)

-- 查询视图的列类型，成功
SELECT a::varchar(3) FROM tt1;
-- 输出：
--   a  
-- -----
--  abc
--  012
-- (2 rows)

-- 删除视图 tt1，成功
DROP VIEW tt1;