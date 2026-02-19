-- Active: 1771231847464@@127.0.0.1@3306@olist
# 常見數據類型

# 原則：所選擇的類型，越簡單越好，能保存數值的類型越小越好，因為簡單的類型占用的存儲空間更小，性能更好

/*
數值型：
    整數型
    小數型
        定點數
        浮點數

字符型：
    較短的文本： char, varchar
    較長的文本： text, blob (較長的二進制數據)

日期和時間型：
    date, datetime, timestamp, time, year

*/

# 一、整數型
/*
分類：
    TINYINT：1字節，範圍 -128 到 127（有符號）或 0 到 255（無符號）
    SMALLINT：2字節，範圍 -32,768 到 32,767（有符號）或 0 到 65,535（無符號）
    MEDIUMINT：3字節，範圍 -8,388,608 到 8,388,607（有符號）或 0 到 16,777,215（無符號）
    INT 或 INTEGER：4字節，範圍 -2,147,483,648 到 2,147,483,647（有符號）或 0 到 4,294,967,295（無符號）
    BIGINT：8字節，範圍 -9,223,372,036,854,775,808 到 9,223,372,036,854,775,807（有符號）或 0 到 18,446,744,073,709,551,615（無符號）

特點：
    1. 如果不設置無符號或有符號，默認有符號，如果要設置無符號，則需要在數據類型後面加上 unsigned 關鍵字
    2. 如果插入的數值超出該類型的範圍，MySQL會將其截斷到該類型的最大或最小值，并且會產生一個警告
    3. 如果不設置長度，會有默認的長度
    4. 長度只是顯示寬度，如果不夠會用 0 在左邊填充，對存儲空間沒有影響，要搭配使用 zerofill 關鍵字，且不支持負數

*/

# 1. 如何設置無符號與有符號
drop table if exists tab_int;
create table tab_int(
    t1 int,
    t2 int unsigned
);
select * from tab_int;
insert into tab_int values(-123456, 123456);  -- 因為是嚴格模式，所以報錯且未寫入
--
create table tab_int(
    t1 int(7) zerofill,  -- 這裡的7是顯示寬度，zerofill表示如果數值不足7位，則在前面補0，不支持負數
    t2 int(7) zerofill
);
insert into tab_int values(123, 123);
select * from tab_int;


# 二、小數型
/*
分類：
    1. 浮點型
        float：4字節，精度約為7位十進制數
        double：8字節，精度約為15位十進制數
    2. 定點型
        DEC(M,D)
        decimal(M,D)：M表示總位數，D表示小數位數，M的最大值為65，D的最大值為30，默認值為0

特點：
    1.
        M：整數部位 + 小數部位
        D：小數部位
        如果超過範圍，會插入臨界點的值，并且會產生一個警告
    2. M 和 D 都可以省略
        如果是decimal，則 M 默認為 10，D 默認為 0 (即小數點後不能有值)
        如果是 float 或 double，則會根據插入的數值精度來決定精度
    3. 定點型的精確度較高，如果要求插入數值的精度較高 ex.貨幣運算 等則考慮使用定點型，否則可以使用浮點型

*/
DROP TABLE IF EXISTS tab_float;
CREATE TABLE tab_float(
    f1 float(5,2),
    f2 double(5,2),
    f3 decimal(5,2)
);

insert into tab_float values(123.456, 123.456, 123.456);
insert into tab_float values(123.45, 123.45, 123.45);
insert into tab_float values(123.4, 123.4, 123.4);
insert into tab_float values(1523.45, 1523.45, 1523.45); -- 因為超出範圍，所以會被截斷到最大值 999.99

select * from tab_float;


