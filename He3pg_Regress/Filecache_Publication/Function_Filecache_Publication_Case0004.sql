-- @testpoint: Regress, Function, Filecache_Publication
-- @owner: wuxiaofeng 
-- 用例描述 4：验证发布参数错误
-- 预期失败：无效的发布参数
CREATE PUBLICATION testpub_xxx WITH (foo);
-- 预期失败：无效的发布值
CREATE PUBLICATION testpub_xxx WITH (publish = 'cluster, vacuum');