


# Requirement collection + analysis

- All stakeholder information are stored and managed by the system
- Customer form their shopping list, receive information on their location, gets recommended shopping route and prioritized shopping list
- Stock information are stored and manage
- Manager can adjust the product price, changes are visible to all customer promptly
- Clerk can update product stock information, changes are visible to all customer promptly



# Conceptual database design



- Data requirement
	
	- CUSTOMER information
		- Identity information (name, customer id,
		- Bill(products name, priority(calculated), preferred payment method
	  
	- PRODUCT information
		- Product name, price, stock status, shelve location, discounts available
		  
	- EMPLOYEE
		- Identity information (name, SSN, 
			- Position {manager, clerk}


- Functional requirement
	
	- Customer
		- Query for product and their related information
		  
	- Manager
		- Change product price
		  
	- Clerk
		- Update stock information



# Choice of DBMS



___PostgreSQL___ is one recommended options for some reasons

- __Storing stakeholders information:__ information of customers, employees are structured data and can effectively managed by PostgreSQL
- __Complex query:__ features like recommending shopping route, prioritized list, requires complex querying, which can be supported by PostgreSQL
- __Notification:__ Real-time updates can be pushed when stock or price changes occur



# Logical Design



![[Pasted image 20240925112717.png]]

