--@owner:huangwei
--  @testpoint:使用insert...update插入两条数据,添加关键字EXCLUDED，第一条数据主数据主键列数据已存在，其他列数据不存在;第二条数据主键列数据不存在，其他列数据不存在

--预置条件enable_upsert_to_merge为off
-- 删除表（如果存在）
DROP TABLE IF EXISTS upsert_a2;

-- 建表，指定一列是主键
CREATE TABLE upsert_a2 (
                           id INT PRIMARY KEY,
                           age INT,
                           count INT
);

-- 常规插入一条数据
INSERT INTO upsert_a2 VALUES (1, 1, 1), (4, 4, 4);
SELECT * FROM upsert_a2;

-- 尝试更新主键列 id 为 EXCLUDED.id
INSERT INTO upsert_a2 VALUES (1, 2, 3), (2, 3, 4)
ON CONFLICT (id) DO UPDATE SET id = EXCLUDED.id;

-- 更新 age 为 EXCLUDED.age，修改 (1,1,1) 为 (1,2,1) 并且插入一条新数据 (2,3,4)
INSERT INTO upsert_a2 VALUES (1, 2, 3), (2, 3, 4)
ON CONFLICT (id) DO UPDATE SET age = EXCLUDED.age;
SELECT * FROM upsert_a2;

-- 清空表
DELETE FROM upsert_a2;

-- 重新插入初始数据
INSERT INTO upsert_a2 VALUES (1, 1, 1), (4, 4, 4);

-- 更新 age 为 EXCLUDED.age，count 为 EXCLUDED.count，修改 (1,1,1) 为 (1,2,3) 并且插入一条新数据 (2,3,4)
INSERT INTO upsert_a2 VALUES (1, 2, 3), (2, 3, 4)
ON CONFLICT (id) DO UPDATE SET age = EXCLUDED.age, count = EXCLUDED.count;
SELECT * FROM upsert_a2;

-- 清理环境
DROP TABLE upsert_a2;
