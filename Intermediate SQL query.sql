select * from hrdataset_v14
Where sex = "M" and MaritalDesc = "Single"
order by EmpID;

select MaritalDesc, sum(salary) as Salary from hrdataset_v14
group by MaritalDesc;

Select * from hrdataset_v14;

select MaritalDesc, sum(salary) as Salary 
from hrdataset_v14
where sex = "M"
group by MaritalDesc
having salary  <= 600000;

Select Sex, avg(salary)
from hrdataset_v14
where MaritalDesc = "Single"
group by sex
having sex = "M";

select distinct Department from hrdataset_v14;

select ï»¿Employee_Name, `Position`, Salary
from hrdataset_v14
where Department = "IT/IS" and EmploymentStatus = "Active"
order by Salary desc;

ALTER TABLE hrdataset_v14 CHANGE ï»¿Employee_Name Employee_Name VARCHAR(100);

select Employee_Name, Department, PerformanceScore, Absences
from hrdataset_v14
where Department = "Software Engineering" ;

select distinct Department from hrdataset_v14;

select Employee_Name, Department, PerformanceScore, Absences
from hrdataset_v14
where (Department = "Sales" or Department = "Software Engineering" ) And Absences > 15
order by Absences Desc, Employee_Name asc;

select 
	Department, 
	count(employee_Name) as Toatal_Employee, 
    round(Avg(Salary), 2) as Avg_Salary, 
    max(Salary) as Max_Salary
from hrdataset_v14
where EmploymentStatus = "Active"
group by Department
order by 3 desc;

select distinct Department, count(Department) from hrdataset_v14
group by Department;

select * from hrdataset_v14;

select 
	distinct(RecruitmentSource), 
	count(RecruitmentSource) as Total_hired, 
    round(avg(EngagementSurvey), 2) as Avg_Engagement
from hrdataset_v14
group by RecruitmentSource
having Total_hired > 10
order by Avg_Engagement desc;

select
	distinct(ManagerName),
    count(ManagerName) as Total_Team_Size,
    sum(Termd) as Terminated_Count,
    round(Avg(EmpSatisfaction), 2) as Avg_Satisfaction
from hrdataset_v14
group by ManagerName
having Total_Team_Size >= 10 and Terminated_count > 5
order by Terminated_count desc, Avg_Satisfaction asc ; 
 
select
	Department,
    `Position`,
    count( Department) as Total_staff,
	Sum( case 
			when PerformanceScore = 'Exceeds' then 1 
			else 0 
            end) as High_Performers,
	round( Avg(Salary), 2) as Avg_salary
from hrdataset_v14
Group by Department, `Position`
having Total_staff > 5 and Avg_Salary > 60000
order by High_Performers desc, Avg_Salary desc;

select
	Department,
    Sex,
	count( Department) as Total_staff,
    round( Avg(Salary), 2) as Avg_salary,
    Sum( case	
			When TermReason = 'Another Position'then 1
            Else 0 
            end) as Left_For_Another_Position,
	sum( Termd) as Total_Terminated,
    round(avg( absences), 2 ) as Avg_Absences
from hrdataset_v14
where Department != 'Executive Office'
group by Department, Sex
having Total_staff >= 10
		And Total_Terminated >= 5
order by Avg_salary Desc, Total_Terminated Desc;

select
	RecruitmentSource,
    MaritalDesc,
    count(RecruitmentSource) as Total_Hires,
    Sum(case when EmploymentStatus = "Active" then 1 else 0 end) as Active_Count,
    sum(case when PerformanceScore = "PIP" or PerformanceScore = "Needs Improvement" then 1 else 0 end) as Low_performers,
    round(avg(EngagementSurvey), 2) as Avg_Engagement,
    max(Salary) as Max_salary
from hrdataset_v14
Where FromDiversityJobFairID = 0
group by RecruitmentSource, MaritalDesc
having Total_hires >= 8 and Avg_Engagement  > 4.0
order by Active_Count desc, Avg_Engagement Desc;
        
