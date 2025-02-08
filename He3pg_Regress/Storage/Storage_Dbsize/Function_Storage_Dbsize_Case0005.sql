-- @testpoint: Regress, Function, Storage_Dbsize
-- @owner: huangwei
-- 负数大小转换，预期成功
SELECT size, pg_size_bytes(size) FROM
    (VALUES ('-1'), ('-123bytes'), ('-1kb'), ('-1mb'), (' -1 Gb'), ('-1.5 gB '),
            ('-1tb'), ('-3000 TB'), ('-10e-1 MB')) x(size);