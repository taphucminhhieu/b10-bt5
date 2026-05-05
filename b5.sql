create database b5;
use b5;

drop database b5;

-- Chi nhánh miền Bắc
CREATE TABLE Records_North (
    Record_ID INT PRIMARY KEY,
    Patient_Name VARCHAR(100),
    Diagnosis TEXT,
    Record_Date DATE
);

-- Chi nhánh miền Nam
CREATE TABLE Records_South (
    Record_ID INT PRIMARY KEY,
    Patient_Name VARCHAR(100),
    Diagnosis TEXT,
    Record_Date DATE
);

-- Chèn dữ liệu mẫu (Gồm cả trường hợp trùng ID để kiểm thử)
INSERT INTO Records_North VALUES (1, 'Nguyen Van A', 'Flu', '2026-04-28');
INSERT INTO Records_South VALUES (1, 'Le Thi B', 'Cold', '2026-04-28');



create view national_record_view as
select record_id, patient_name, diagnosis, record_date, 'north' as branch_name
from records_north
union all
select record_id, patient_name, diagnosis, record_date, 'south' as branch_name
from records_south;

select * from National_Record_View;