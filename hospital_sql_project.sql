CREATE  TABLE Hospital( 
Hospital_Name VARCHAR (50), 
Location VARCHAR (30), 
Department 
VARCHAR (30), 
Doctors_Count INT, 
Patients_Count INT, 
Admission_Date DATE, 
Discharge_Date DATE, 
Medical_Expenses NUMERIC(10,2) 
); 

SELECT * FROM Hospital; 

--1.) Write an SQL query to find the total number of patients across all hospitals. 

SELECT SUM(Patients_Count) AS all_patients 
FROM Hospital;

 --2.)  Retrieve the average count of doctors available in each hospital. 
 
SELECT AVG(doctors_count)AS average_doc, hospital_name 
FROM Hospital 
GROUP BY hospital_name;

 --3.)Find the top 3 hospital departments that have the highest number of patients. 
 
SELECT hospital_name, department, patients_count 
FROM  Hospital 
ORDER BY (patients_count) DESC  
LIMIT 3;

 --4.)Identify the hospital that recorded the highest medical expenses. 
 
SELECT hospital_name, 
MAX(medical_expenses) AS medical_spend 
FROM Hospital 
GROUP BY (hospital_name) 
LIMIT 1;

 --5.)Calculate the average medical expenses per day for each hospital. 
 
SELECT hospital_name, 
AVG(medical_expenses / (Discharge_date - Admission_date)) AS average_expenses 
FROM Hospital 
GROUP BY (hospital_name);

 --6.)Find the patient with the longest stay by calculating the difference between -- Discharge Date and Admission Date. 
 
SELECT hospital_name, admission_date, discharge_date, 
(discharge_date - admission_date) AS stay_duration 
FROM Hospital 
ORDER BY stay_duration DESC 
LIMIT 1; 

--7.) Count the total number of patients treated in each city. 

SELECT location,  
SUM(patients_count) AS total_patient 
FROM Hospital 
GROUP BY (location);

 --8.)Calculate the average number of days patients spend in each department. 
 
SELECT department, 
AVG(discharge_date - admission_date) AS AVERAGE_days 
FROM Hospital 
GROUP BY (department);

 --9.) Find the department with the least number of patients. 
 
SELECT department,  
SUM(patients_count) AS least_num 
FROM Hospital 
GROUP BY (department) 
ORDER BY (least_num);

 --10.)Group the data by month and calculate the total medical expenses for each month. 
 
SELECT DATE_TRUNC('month',admission_date) AS month, 
SUM(medical_expenses) AS all_expenses 
FROM Hospital 
GROUP BY DATE_TRUNC('month',admission_date) 
ORDER BY month; 
