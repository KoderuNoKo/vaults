


# __Requirement elicitation__
---



## ***Domain context***

Q.Thăng:
Student Smart Printing Service (HCMUT_SSPS) is a web-based app or a mobile app for providing students, who have HCMUT_SSO authentication, service to print their documents under the management of Student Printing Service Officer (SPSO) in its campuses. Each printer has ID, brand/manufacturer name, printer model, short description, location (campus name, building name, room number).


- Context: A smart printing service for students at HCMUT
- Platform: web-based app and a mobile app

- Domain
	
	- A smart printing service: 
		- The application should be able to support printing using printers in campuses of HCMUT
		- The application should be made smart, it should provides 
			- The core features: Uploading files, selecting paper size, printing with or without color, specifying printing range, etc...
			- User support features to enhance the printing experience: print on one/both sides, count printed page, check remaining paper, etc...
	
	- Used by students at HCMUT
		- The application should be specialized to be used by students of HCMUT



## ***Relevant stakeholders & their needs***


- End-users: Students of HCMUT: The SSPS should
	- Provide services for printing documents
	- Log in and view history as needed
	- Be easy and convenient to use

- Manager: Student Printing Service Officer (SPSO) The SSPS should
	- Provide features to manage students using the service
	- As well as features to manage the printers in the system
	- Generate reports of the using of the printing system
	- 

- Developer: Group 03 - CC02
	- A clear specification
	- Receive help from SSO and BKPay managers


- BKPay system


- HCMUT_SSO authentication service




## ***Requirements***


- __Functional requirements__
	
	- System
		- Each printer is specified by ID, brand/manufacturer name, printer model, short description, and the location (campus name, building name, and room number).
		- Keep log of the printing actions for all students, including: 
			- student ID, printer ID, file name, printing start and end time, number of pages for each page size. 
		- Generates reports of the using of the printing system automatically at the end of each month and each year
		- Store generated reports in storage
	  
	- Students can
		- Log in to the system
		- Receive an error message if login fail
		  
		- Upload a document file onto the system
		- Choose a printer
		- Specify the printing properties:  paper size, pages (of the file) to be printed, one-/double-sided, number of copies, etc.
		- Print documents (if sufficient page balance)
		  
		- View their printing log for a time period
		- View a summary of number of printed pages for each page size
		- View page balance
		- Buy more pages via BKPay system
		- Receive a warning when their accounts run out of paper 
	  
	- SPSO can
		- Configure the permitted file types
		- View printing history for specified time periods and printers 
		- Manage printers (add/enable/disable) a printer
		- Manage other system config: 
			- default number of pages
			- dates that the system will give the default number of pages to all students
			- permitted file types accepted by the system.
		- View monthly and yearly reports


- __Non-functional requirements__
	
	- System
		- Can at least handle the number of concurrent requests equal to the number of available printers
		- 
	
	  
	- Students
		- Authenticated students only
		- Student information are protected and are visible to authorized personnel (SPSO) only
		  
		  
	- SPSO



# USE CASE DIAGRAM



___Student printing___

- 