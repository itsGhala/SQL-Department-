create database if not exists department;
use department;
drop table if exists employee;
create table employee (
employee_id int primary key auto_increment,
employee_name varchar(50),
employee_salary numeric (10,2), -- يستخدم غالبا مع الرواتب لانه الراتب يجي بكسور و١٠ يعني الرقم قبل الفاصله و٢ الهللات
jobtitle varchar(100)
);
insert into employee (employee_name,employee_salary, jobtitle) value 
('Ahmed Al_Harbi', 8500.00 ,'Systems Analyst'),
('Sara Al_Qahtani', 12500.50 , 'HR Specialist'),
('Khalid Al_Mutairi' ,10500.50 , 'Database Administrator'),
('Lina Al_Fahad', 8500 , 'Marketing');
select * from employee
where employee_name like 'A%'; -- All name it begins with the letter A 
select distinct jobtitle -- وظيفتها تعرض لي البيانات الي حددتها بدون تكرار
from employee; 
select employee_name as first_name -- تغير لي اسم العامود الي حددته مؤقت ولاكن الجدول فعليا اسمه ماتغير
from employee; 
select employee_salary*12 as 'total salary' -- ضربت عامود الراتب في ١٢ عشان اشوف الاجمالي السنوي وغيرت اسم العامود حاليا حطيته بين علامات تنصيص لانه اسمين بينهم مسافه  
from employee; 
select * from employee;  
drop table mangere;
create table mangere as 
select * from employee where employee_salary >= 7500; -- هنا سويت جدول جديد ونسخت فقط هاذا العامو وكان له شرط عامود الراتب وشرط الراتب يكون اكبر من سبعه الاف
select * from mangere;
select employee_salary from employee GROUP BY employee_salary ; -- يسوي مجموعات لكل فئه مع بعض وهنا انا حددت عامود الراتب 



