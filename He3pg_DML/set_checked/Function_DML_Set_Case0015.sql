
--  @testpoint:查询内存分配相关参数
-- @owner: yuchen

--查询每个查询操作的内存上限
SHOW work_mem;
--查询缓存数据的内存大小
SHOW shared_buffers;
--查询维护操作（如索引构建、VACUUM 等）的内存大小
SHOW maintenance_work_mem;
--查询优化器可用的操作系统文件缓存大小
SHOW effective_cache_size;
--查询数据库会话的临时表缓冲区大小
SHOW temp_buffers;
