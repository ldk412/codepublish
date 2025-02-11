-- @testpoint: Regress, Function, DDL_Create_Type
-- @owner: lidiankun

--测试用例20: 测试自定义类型的元数据。预期结果：成功
--Step1: 创建自定义类型
DROP TYPE IF EXISTS custom_type CASCADE;
CREATE TYPE custom_type AS (value INT);

--Step2: 查询元数据
SELECT typname, typnamespace, typowner, typrelid, typelem, typinput, typoutput, typreceive, typsend, typmodin, typmodout, typalign, typstorage, typnotnull, typbasetype, typtypmod, typndims, typdefault, typdefaultbin, typdelim, typrelid, typcollation FROM pg_type WHERE typname = 'custom_type';



