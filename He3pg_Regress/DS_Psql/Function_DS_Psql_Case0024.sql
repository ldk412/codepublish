-- @testpoint: Regress, Function, DS_Psql
-- @owner: zhongshikang 
-- \gdesc 命令
SELECT
    NULL AS zero,
    1 AS one,
    2.0 AS two,
    'three' AS three,
    $1 AS four,
    sin($2) as five,
    'foo'::varchar(4) as six,
    CURRENT_DATE AS now
\gdesc
-- 预期结果：成功，输出表结构
--     Column |         Type
-- --------+----------------------
--  zero   | text
--  one    | integer
--  two    | numeric
--  three  | text
--  four   | text
--  five   | double precision
--  six    | character varying(4)
--  now    | date
-- (8 rows)