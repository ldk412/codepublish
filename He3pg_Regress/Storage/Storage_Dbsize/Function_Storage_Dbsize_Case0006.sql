-- @testpoint: Regress, Function, Storage_Dbsize
-- @owner: huangwei
-- 小数点和负数的特殊情况，预期成功
SELECT size, pg_size_bytes(size) FROM
     (VALUES ('-1.'), ('-1.kb'), ('-1. kb'), ('-0. gb'),
             ('-.1'), ('-.1kb'), ('-.1 kb'), ('-.0 gb')) x(size);