-- @testpoint: Regress, Function, Filecache_Publication
-- @owner: wuxiaofeng 
-- 用例描述 20：验证发布表（权限）
-- 预期失败：权限不足
SET ROLE regress_publication_user2;
CREATE PUBLICATION testpub2;
ALTER PUBLICATION testpub2 ADD TABLE testpub_tbl1;
DROP PUBLICATION testpub2;
SET ROLE regress_publication_user;
GRANT CREATE ON DATABASE regression TO regress_publication_user2;
SET ROLE regress_publication_user2;
CREATE PUBLICATION testpub2;
ALTER PUBLICATION testpub2 ADD TABLE testpub_tbl1;
DROP PUBLICATION testpub2;
SET ROLE regress_publication_user;
REVOKE CREATE ON DATABASE regression FROM regress_publication_user2;
DROP TABLE testpub_parted;
DROP VIEW testpub_view;
DROP TABLE testpub_tbl1;
\dRp+ testpub_default