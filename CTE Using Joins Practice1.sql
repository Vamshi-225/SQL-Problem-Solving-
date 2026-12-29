CREATE DATABASE Hospital_CTE_Practice;
USE Hospital_CTE_Practice;

-- 1. Patients
CREATE TABLE Patients
(
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(50),
    gender VARCHAR(10),
    city VARCHAR(50),
    registration_date DATE
);

INSERT INTO Patients VALUES
(1,'Rahul','Male','Hyderabad','2025-01-10'),
(2,'Priya','Female','Bangalore','2025-02-15'),
(3,'Kiran','Male','Hyderabad','2025-03-20'),
(4,'Sneha','Female','Chennai','2025-04-12'),
(5,'Arjun','Male','Mumbai','2025-05-05'),
(6,'Divya','Female','Bangalore','2025-06-18'),
(7,'Vijay','Male','Hyderabad','2025-07-22'),
(8,'Ananya','Female','Chennai','2025-08-10');

-- 2. Departments
CREATE TABLE Departments
(
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50)
);

INSERT INTO Departments VALUES
(1,'Cardiology'),
(2,'Neurology'),
(3,'Orthopedics'),
(4,'Dermatology');

-- 3. Doctors
CREATE TABLE Doctors
(
    doctor_id INT PRIMARY KEY,
    doctor_name VARCHAR(50),
    department_id INT,
    consultation_fee DECIMAL(10,2),

    FOREIGN KEY (department_id)
    REFERENCES Departments(department_id)
);

INSERT INTO Doctors VALUES
(101,'Dr. Sharma',1,1000),
(102,'Dr. Reddy',1,1200),
(103,'Dr. Kumar',2,1500),
(104,'Dr. Priya',2,1800),
(105,'Dr. Raj',3,800),
(106,'Dr. Sneha',4,700);

-- 4. Appointments
CREATE TABLE Appointments
(
    appointment_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE,
    appointment_status VARCHAR(30),

    FOREIGN KEY (patient_id)
    REFERENCES Patients(patient_id),

    FOREIGN KEY (doctor_id)
    REFERENCES Doctors(doctor_id)
);

INSERT INTO Appointments VALUES
(1001,1,101,'2025-09-01','Completed'),
(1002,2,103,'2025-09-03','Completed'),
(1003,3,102,'2025-09-05','Cancelled'),
(1004,1,104,'2025-09-10','Completed'),
(1005,4,105,'2025-09-12','Pending'),
(1006,5,101,'2025-09-15','Completed'),
(1007,6,106,'2025-09-18','Completed'),
(1008,7,103,'2025-09-20','Cancelled'),
(1009,8,105,'2025-09-22','Completed'),
(1010,2,104,'2025-10-05','Completed'),
(1011,3,101,'2025-10-10','Completed'),
(1012,5,103,'2025-10-15','Completed');

-- 5. Payments
CREATE TABLE Payments
(
    payment_id INT PRIMARY KEY,
    appointment_id INT,
    payment_date DATE,
    payment_method VARCHAR(30),
    payment_status VARCHAR(30),
    amount DECIMAL(10,2),

    FOREIGN KEY (appointment_id)
    REFERENCES Appointments(appointment_id)
);

INSERT INTO Payments VALUES
(1,1001,'2025-09-01','UPI','Successful',1000),
(2,1002,'2025-09-03','Card','Successful',1500),
(3,1003,'2025-09-05','UPI','Failed',1200),
(4,1004,'2025-09-10','Cash','Successful',1800),
(5,1005,'2025-09-12','Card','Pending',800),
(6,1006,'2025-09-15','UPI','Successful',1000),
(7,1007,'2025-09-18','Card','Successful',700),
(8,1008,'2025-09-20','UPI','Failed',1500),
(9,1009,'2025-09-22','Cash','Successful',800),
(10,1010,'2025-10-05','UPI','Successful',1800),
(11,1011,'2025-10-10','Card','Successful',1000),
(12,1012,'2025-10-15','UPI','Successful',1500);

-- Level 1 – Basic CTEs
show Tables;
-- 1. Create a CTE to display all patients who belong to Hyderabad.
select * from Patients;
with Hyd_Patients as 
(
select Patient_name,city
from Patients
)
select * from Hyd_Patients
where city="Hyderabad";
-- 2. Create a CTE to find doctors whose consultation fee is greater than ₹1,000.
select * from doctors;
with consultation_feeG1000 as 
(
select doctor_name,consultation_fee
from doctors
)
select * from consultation_feeG1000
where  consultation_fee>1000;
-- 3. Create a CTE to display only completed appointments.
select * from appointments;
with completed_appointments as 
(
select appointment_id,appointment_status 
from appointments 
)
select * from completed_appointments
where appointment_status='completed';
-- 4. Create a CTE to find patients who registered after March 2025.
select * from patients;
with Registered_after_March2025 as 
(
select patient_name,month(registration_date)as Month,Year(registration_date) as Year
from patients
)
select * from Registered_after_March2025
where month>3 and year>=2025;
-- 5. Create a CTE to calculate the total successful payment amount for each appointment.
select * from Payments;
with payment_for_each_appointment as 
(
select appointment_id,payment_status,amount 
from payments
)
select * from payment_for_each_appointment
where payment_status='Successful';
-- 6. Create a CTE to display all doctors working in the Cardiology department.
select * from doctors;
select * from departments;

with Doctors_in_Cardiology_department as
(
select d.doctor_name,de.department_name
from doctors as d
join departments as de
on d.department_id = de.department_id
group by de.department_name,d.doctor_name
)
select * from 
Doctors_in_Cardiology_department
where department_name = 'cardiology';
-- Level 2 – Intermediate CTEs
-- 7. Find the total amount spent by each patient.
show Tables;
select * from patients;
select * from appointments;
select * from payments;
with Total_amount_spend_by_Patient as
(
select p.Patient_name,sum(pay.amount) as Amount_Spend
from patients as p
join appointments as a
on p.patient_id = a.patient_id
join payments as pay
on a.appointment_id = pay.appointment_id
group by p.Patient_name
)
select * from Total_amount_spend_by_Patient
order by Amount_Spend Desc;
-- 8. Find the total revenue generated by each department.
select * from Doctors;
select * from appointments;
select * from Payments;
select * from departments;

with total_revenue_generated_by_each_department as 
(
select de.department_name,sum(p.amount) as Amount
from Doctors as d
join appointments as a
on d.doctor_id = a.doctor_id
join payments as p
on a.appointment_id = p.appointment_id
join departments as de
on d.department_id=de.department_id
group by de.department_name
)
select * from total_revenue_generated_by_each_department
order By Amount Desc;
-- 9. Find doctors who have completed more than one appointment.
select * from appointments;
select * from doctors;
with Doctors_MoreThan1_appointment as
(
select d.doctor_name,count(appointment_id) as Appointment_Count
from doctors as d
join appointments as a
on d.doctor_id = a.doctor_id
group by d.doctor_name
)
select * from Doctors_MoreThan1_appointment
having Appointment_Count>1;
-- 10. Find the city generating the highest hospital revenue.
show tables;
select * from patients;
select * from appointments;
select * from payments;
with highest_hospital_revenue_by_City as 
(
select p.city,sum(pay.amount) as Amount
from patients as p
join appointments as a
on p.patient_id = a.patient_id
join payments as pay
on a.appointment_id = pay.appointment_id
group by p.city 
)
select * from highest_hospital_revenue_by_City
order by Amount Desc
limit 1;

-- 11. Find the top three highest-paid doctors based on successful payment revenue.
select * from doctors;
select * from appointments;
select * from payments;
with highest_paid_Doctor_by_successfulPayments as
(
select d.doctor_name,pay.payment_Status,sum(pay.amount)as Highest_Paid,
dense_rank()over (order by sum(pay.amount) desc) as Highest_Paid_Rank
from doctors as d
join appointments as a
on d.doctor_id = a.doctor_id
join payments as pay
on a.appointment_id = pay.appointment_id
where payment_status='Successful'
group by d.doctor_name,pay.payment_Status
)
select * from highest_paid_Doctor_by_successfulPayments;

-- 12. Find patients who have visited the hospital more than once.
select * from patients;
select * from appointments;
with visited_hospital_morethan1 as
(
select p.patient_name,count(appointment_id)as appointmentCount
from patients as p
join appointments as a
on p.patient_id = a.patient_id
group by p.patient_name
)
select * from visited_hospital_morethan1
where appointmentCount>1;
-- 13. Find the average consultation fee for each department.
select * from doctors;
select * from departments;
with avg_consultation_fee_for_each_department as
(
select de.department_name,avg(d.consultation_fee) as avg_consultation_fee
from doctors as d
join departments as de
on d.department_id = de.department_id
group by de.department_name
),
Fees_Ranking as
(
select department_name,avg_consultation_fee,dense_rank()over(order by avg_consultation_fee desc) as Fees_Rank
from avg_consultation_fee_for_each_department
)
select * from Fees_Ranking;
-- 14. Find the second-highest spending patient.
select * from patients;
select * from appointments;
select * from payments;
with second_highest_spending_patient as 
(
select p.patient_name,sum(pay.amount) as patient_spending
from patients as p
join appointments as a
on p.patient_id = a.patient_id
join payments as pay
on a.appointment_id = pay.appointment_id
group by p.patient_name
),
Sending_Rank as
(
select patient_name,patient_spending,
dense_rank() over(order by patient_spending desc) as Spent_Rank
from second_highest_spending_patient
)
select * 
from Sending_Rank
where Spent_Rank=2;
-- 15. Find the percentage contribution of each department to total hospital revenue.
show tables;
select * from patients;
select * from appointments;
select * from payments;
select * from doctors;
select * from departments;
with hospital_revenue as
(
select de.department_name,sum(pay.amount) as Hospital_revenue
from doctors as d
join departments as de
on d.department_id = de.department_id
join appointments as a
on a.doctor_id = d.doctor_id 
join payments as pay
on a.appointment_id = pay.appointment_id
group by de.department_name
),
Total_Revenue as
(
select sum(Hospital_revenue) as Revenue
from hospital_revenue
)
select hr.department_name,hr.Hospital_revenue,tr.Revenue,round((hr.Hospital_revenue/tr.Revenue)*100,2) as Percentage
from hospital_revenue as hr
cross join Total_Revenue as tr
order by hospital_revenue desc;

-- Level 3 – Advanced CTEs
--  16. Find patients who have never booked an appointment.
select * from patients;
select * from appointments;
with neverbooked_appointment as 
(
select p.patient_name,a.appointment_id
from patients as p
left join appointments as a
on p.patient_id=a.patient_id
)
select * from neverbooked_appointment
where appointment_id is null;

-- 17. Find the monthly revenue and month-over-month growth.
select * from payments;
with Monthly_Revenue as
(
select MONTH(payment_date) AS Month_Number, Monthname(payment_date) as Month_Name,sum(amount) as Revenue
from payments
group by Month_Number, Month_Name
),
previous_Month_Revenue as 
(
select Month_Name,Revenue,lag(Revenue) over(order by Month_Number) as previous_Sales
from Monthly_Revenue
)
select Month_Name,Revenue,previous_Sales,(revenue-previous_Sales)/previous_Sales*100 as MOM_Growth
from previous_Month_Revenue;
-- 18. Find the top-performing doctor in each department based on successful payment revenue.
select * from doctors;
select * from departments;
select * from Payments;

with top_Doctor as 
(
select d.doctor_name,de.department_name,pay.payment_status,sum(pay.amount) as Revenue,
dense_rank()over(partition by department_name order by sum(pay.amount) desc) as Doctor_Rank
from doctors as d
join departments as de
on d.department_id = de.department_id
join appointments as a
on d.doctor_id = a.doctor_id
join payments as pay
on a.appointment_id = pay.appointment_id
where payment_status='Successful'
group by d.doctor_name,de.department_name,pay.payment_status
)
select * from top_Doctor
where Doctor_Rank=1
order by revenue Desc;

-- 19. Find doctors whose revenue is greater than the average revenue of all doctors.
select * from doctors;
select * from payments;
select * from appointments;

with doctor_name as 
(
select d.doctor_name,sum(pay.amount) as Amount
from doctors as d
join appointments as a
on d.doctor_id = a.doctor_id
join payments as pay
on pay.appointment_id = a.appointment_id
group by d.doctor_name
),
avg_Amount as(
select round(avg(Amount),2) as Average_amount
from doctor_name
)
select dn.doctor_name,aa.Average_amount,dn.amount
from doctor_name as dn
cross join avg_Amount as aa
where dn.amount>aa.Average_amount
order by dn.amount desc;

-- 20. Find the most frequently visited patient in each city.
select * from Patients;
select * from appointments;
with visited_patient_by_City as
(
select p.patient_id,p.patient_name,p.city,count(a.appointment_id) as appointment_count
from patients as p
join appointments as a
on p.patient_id=a.patient_id
group by p.patient_id,p.patient_name,p.city
),
Appointment_Rank as 
(
select *,
dense_Rank()over(partition by city order by appointment_count desc) as Visited_Rank
from visited_patient_by_City
)
select * from Appointment_Rank
where Visited_Rank=1;

-- 21. Find each doctor's revenue ranking within their department.
select * from doctors;
select * from departments;
select * from appointments;
select * from payments;
with doctors_revenue as
(
select d.doctor_name,de.department_name,sum(pay.amount)as Revenue
from doctors as d
join departments as de
on d.department_id=de.department_id
join appointments as a
on d.doctor_id=a.doctor_id
join payments as pay
on a.appointment_id=pay.appointment_id
group by de.department_name, d.doctor_name
),
Revenue_Ranking as 
(
select *,
dense_rank()over(partition by department_name order by Revenue desc)as Amount_rank
from doctors_revenue
)
select * from Revenue_Ranking;

-- 22. Find patients who have appointments with doctors from more than one department.
select * from patients;
select * from appointments;
select * from Departments;
select * from doctors;

with appointments_with_doctors as
(
select a.appointment_id,p.patient_name,de.department_name
from patients as p
join appointments as a
on p.patient_id = a.patient_id
join doctors as d
on d.doctor_id = a.doctor_id
join departments as de
on d.department_id = de.department_id
) 
select patient_name,count(distinct(department_name)) as dept_count
from appointments_with_doctors
group by patient_name
having count(distinct(department_name))>1;

-- 23. Find the month with the highest number of completed appointments.
select * from appointments;
with Month_wise_highest_Appointments as
(
select monthname(appointment_date)as Month_Name,count(appointment_id) as Appointment_Count
from appointments
group by Month_Name
)
select * from Month_wise_highest_Appointments
order by Appointment_Count desc;
-- 24. Find doctors whose successful payment revenue is above ₹2,000.
select * from doctors;
select * from appointments;
select * from payments;
with Doctor_RevenueA2000 as 
(
select d.doctor_name,pay.payment_status,sum(pay.amount) as Revenue
from doctors as d
join appointments as a
on d.doctor_id=a.doctor_id
join payments as pay
on a.appointment_id = pay.appointment_id
WHERE pay.payment_status = 'Successful'
group by d.doctor_name
)
select * from Doctor_RevenueA2000
where Revenue>2000
order by revenue desc;
-- 25. Find the running total of monthly hospital revenue.
select * from payments;

with Running_Total as 
(
select monthname(payment_date) as Month_Name,sum(amount) as Revenue
from payments
group by Month_Name
),
Running as 
(
select *,sum(Revenue)over(order by Month_Name desc) as Running_Sum_Total
from Running_Total
)
select * from Running;
