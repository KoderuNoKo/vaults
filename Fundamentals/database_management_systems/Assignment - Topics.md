

***Expanding data requirements***

- Data requirement are specification of data provided for the design of database, including the entity types, attributes, relationships. Expanding data requirements typically means to adding more of these according to changes in requirements



# Topics



***Learning/teaching***


- Concept: A platform for managing student and courses


- Data requirements
	
	- STUDENT(_Student_Id_, Name, Faculty_Id, Class, Year, Program, Status, 
	- STUDENT_RESULT(__Student_Id__, Name, Semester, __Course_Id__, Passed, 
	  
	- FACULTY(Name, _Faculty_Id_
	  
	- COURSE(Name, _Course_Id_, Credits, Lecturer
	- LECTURER(Name, Faculty_ID, 


- Functional requirements
	
	- Summary student academic performance
		- Calculate GPA; Total credits earned
		- Examine GPA of students in a certain semester for scholarship 
		- Check for conditions to graduate
		  
	- Feature for student managing
		- Add new students
		- Update student result 



***MCQ and Exams***



- Concept: A platform to manage information regarding exams and takers


- Data requirements
	
	- TAKER(_ID_, Name, Subject, personal_information, period
	- RESULT(_ID_, Subject, Score, Period
	  
	- EXAM_PAPER(__Taker_Id__, Answer[50], __Subject__, Date,
	  
	- SUBJECT(Subject_name, Date, Minimum_Pass_Score, 
	- ANSWER_KEY(Subject, Answer[50]


- Functional requirements
	
	- Calculate results for a taker
	- Summarize exam results: Point Spectrum, Number of passed/failed taker,



***Hospital***


- Concept: A platform for managing and watching patient


- Data requirements
	
	- PATIENT(Patient_ID, Name, Gender, DoB, Register_Date, SSN, Date, Current_Status, Medical_History)
	- DOCTOR(SSN, Name, Department, Degree
	- NURSE(SSN, Name, Department, )
	  
	- CASE_RECORD(Case_Record_ID, Date, Check_In_Date, Check_out_Date, Patient_ID, Department, Treatment, Notes, Designated_Doctor, Checkout_Condition)
	- DEATH_CASE(Patient_ID, Name, ToD, Cause, Note


- Functional requirements
	
	- Query information



***E-bookstore***


- Concept: Datebase system for managing sales


- Data requirements
	
	- BOOK(_Book_ID_, Title, Author_ID[], Publish_Year, Genre, Copyright, Cost, Certification, Rating, Language, Stock?)
	- AUTHOR(Author_ID, Name, Nationality, DoB, DoD, )
	  
	- USER(Account_ID, Username, Account_Balance, Password)
	- SALES(Account_ID, Date, Book_ID, (có thể ko quá phù hợp vs concept managing sale)
	  
	- EMPLOYEE(SSN, Name, Work_Date, Salary, Position)


- Functional requirements
	
	- Book recommendation system based on
		- Rating
		- Genre
		- Tag
		- Author
	
	- Search for books using 
		- Title
		- Author
		- Genre
	
	- Sell report
		- Base on time of the year
		- Base on genre
		- ...
