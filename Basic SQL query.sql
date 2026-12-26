SELECT * FROM admin.hrdataset_v14;
select * from hrdataset_v14
where sex = "M";
select count(EmpID) from hrdataset_v14;
Select GenderID, count(GenderID) from	hrdataset_v14
group by 1;

Select Sex, count(Sex) from	hrdataset_v14
group by 1;

select count(genderID), genderID from hrdataset_v14
group by GenderID;

select * from hrdataset_v14;
Update hrdataset_v14
Set genderID = "Male"
where genderID = 1
;

SET SQL_SAFE_UPDATES = 1;

ALTER TABLE hrdataset_v14 MODIFY COLUMN genderID VARCHAR(10);

SET SQL_SAFE_UPDATES = 0;

UPDATE hrdataset_v14
SET genderID = 'Male'
WHERE genderID = '1';

UPDATE hrdataset_v14
SET genderID = 'Female'
WHERE genderID = '0';

SET SQL_SAFE_UPDATES = 1;

select * from hrdataset_v14;

select Sex, count(Sex) from hrdataset_v14
Group by 1;

select * from hrdataset_v14
Where genderID = "Female" and MaritalStatusID >2;

select distinct(sex), count(Sex) from hrdataset_v14
group by Sex;

select * from hrdataset_v14
Where DateofTermination = "";

select PositionID, count(PositionID) from hrdataset_v14
group by PositionID;

select * from hrdataset_v14
where PositionID != 19;

select distinct DeptID, genderID
from hrdataset_v14
order by DeptID;
