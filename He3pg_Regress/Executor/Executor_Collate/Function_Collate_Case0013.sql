-- @testpoint: Regress, Function, Collate：递归查询
-- @owner: zhangwenlin
-- 递归查询，成功
WITH RECURSIVE foo(x) AS
                   (SELECT x COLLATE "POSIX" FROM (VALUES('a' COLLATE "POSIX"),('b' COLLATE "POSIX")) t(x)
                    UNION ALL
                    SELECT (x || 'c') COLLATE "POSIX" FROM foo WHERE length(x) < 10)
SELECT * FROM foo;

-- 查询排序和比较，成功
SELECT a, b, a < b AS lt FROM
    (VALUES ('a', 'B'), ('A', 'b' COLLATE "C")) v(a,b);