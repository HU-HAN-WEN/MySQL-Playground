-- Active: 1771231847464@@127.0.0.1@3306@olist
-- Active: 1771231847464@@127.0.0.1@3306@test
# DDL 語言 (對庫和表的操作)
/*
 數據定義語言：
 庫和表的管理
 一、庫的管理
 創建、修改、刪除
 二、表的管理
 創建、修改、刪除
 
 創建： create
 修改： alter
 刪除： drop
 */

USE olist;

# 一、庫的管理
# 1. 創建庫
/*
 語法：
 create database [ IF NOT EXISTS ] 庫名;
 */
CREATE DATABASE IF NOT EXISTS test;

# 2. 修改庫

# 更改庫的字符集
# 字符集：用來規定「文字要怎麼編碼儲存」的規則
/*
常見且合法的字符集有：
utf8mb4 (最推薦！支援多國語言和 Emoji 表情符號 🌍)
utf8 (舊版萬國碼，不支援 Emoji)
latin1 (西歐語言，不支援中文)
big5 (繁體中文)
gbk (簡體中文)
*/

alter database test character set utf8mb4;

# 3. 刪除庫
drop database IF EXISTS test;


# 二、表的管理
# 1. 創建表
/*
語法：
create table 表名 (
    列名 列的類型 ［ (長度) 約束 ］,
    列名 列的類型 ［ (長度) 約束 ］,
    列名 列的類型 ［ (長度) 約束 ］,
    ...
    列名 列的類型 ［ (長度) 約束 ］

)
*/
use test;

# 案例：創建表 test 
create table test1 (
    id INT,
    bName varchar(20),
    price Double, 
    author varchar(20),
    authorId INT,
    publishDate DATETIME
) ;

# 案例：創建表 author
create table author (
    id INT,
    au_name varchar(20),
    nation varchar(10)
) ;

# 2. 修改表
/*
語法：
    alter table 表名 add|drop|modify|change column 列名 [ 列類型 約束 ];
*/

# (1) 修改列名
    alter table test1 change column publishDate pub_date DATETIME;
# (2) 修改列的類型或約束
    alter table test1 modify column pub_date timestamp;
# (3) 添加新列
    alter table test1 add column annual double;
# (4) 刪除列
    alter table test1 drop column annual;
# (5) 修改表名
    alter table test1 rename to test_1;

# 3. 刪除表
drop table IF EXISTS test_1;
drop table IF EXISTS author;

# 通用的寫法
# Drop database if exists 舊庫名;
# create database 新庫名;
# Drop database if exists 舊表名;
# create database 新表名() ;


# 4. 表的複製
insert into test1 values (1, 'JavaScript', 59.9, 'David Flanagan', 1, '2020-01-01 00:00:00');
insert into test1 values (2, 'Python', 69.9, 'Mark Lutz', 2, '2020-02-01 00:00:00');
insert into test1 values (3, 'Java', 79.9, 'Herbert Schildt', 3, '2020-03-01 00:00:00');

# (1) 僅僅複製表的結構
create table test2 like test1;
select * from test1; 
select * from test2; # test2 是空的

# (2) 複製表的結構 + 數據
create table test3 
select * from test1;
select * from test3; # test3 有數據

# (3) 只複製部分數據
create table test4 
select id, bName, price from test1 where price > 60;

# (4) 只複製部分結構
create table test5
select * from test1 where 0 ;

