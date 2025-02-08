-- @testpoint: Regress, Function, SQL_functional_deps, 测试基于节点表和用户表的分组（省略字段）
-- @owner: sunhuiying 
-- step1: 创建临时表 node 和 users
CREATE TEMP TABLE node (
    nid SERIAL,
    vid integer NOT NULL default '0',
    type varchar(32) NOT NULL default '',
    title varchar(128) NOT NULL default '',
    uid integer NOT NULL default '0',
    status integer NOT NULL default '1',
    created integer NOT NULL default '0',
    PRIMARY KEY (nid, vid)
);
CREATE TEMP TABLE users (
    uid integer NOT NULL default '0',
    name varchar(60) NOT NULL default '',
    pass varchar(32) NOT NULL default '',
    PRIMARY KEY (uid),
    UNIQUE (name)
);
-- expect: 表创建成功

-- step2: 测试基于节点表和用户表的分组（省略字段）
SELECT u.uid, u.name FROM node n
INNER JOIN users u ON u.uid = n.uid
WHERE n.type = 'blog' AND n.status = 1
GROUP BY u.uid;
-- expect: 查询成功，返回结果为空

-- step3: 清理临时表
DROP TABLE IF EXISTS node;
DROP TABLE IF EXISTS users;
-- expect: 表删除成功