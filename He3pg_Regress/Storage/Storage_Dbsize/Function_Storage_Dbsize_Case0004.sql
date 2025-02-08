-- @testpoint: Regress, Function, Storage_Dbsize
-- @owner: huangwei
-- 大小写不敏感的单位，预期成功
SELECT size, pg_size_bytes(size) FROM
    (VALUES ('1'), ('123bYteS'), ('1kb'), ('1mb'), (' 1 Gb'), ('1.5 gB '),
            ('1tb'), ('3000 tb'), ('1e6 mb')) x(size);