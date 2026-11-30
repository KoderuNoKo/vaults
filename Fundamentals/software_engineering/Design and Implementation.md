


## Object-oriented Design using the UML


- An object-oriented system is made up of interacting objects that maintain their own local state and provide operations on that state.
	- Private state representation
	- OOP design = designing object classes and relationships between classes 
	- Objects are created dynamically from these class definitions.

- Object = data + methods for manipulating that data
	- **Standalone:** Changing the implementation of an object or adding services should not affect other system objects.

To develop a system design from concept to detailed, object-oriented design, you need to: 
1. Understand and define the context and the external interactions with the system.
2. Design the system architecture.
3. Identify the principal objects in the system. 
4. Develop design models. 
5. Specify interfaces.


#### System context and interactions

- Setting **system boundaries**: what is implemented inside/outside of the system
	1. A system **context model** is a structural model that demonstrates the other systems in the environment of the system being developed. 
	2. An **interaction model** is a dynamic model that shows how the system interacts with its environment as it is used.
		- It is recommended to use an abstract approach that does not include too much detail. E.g. use case model


#### Architectural design

1. Identify the major components that make up the system and their interactions. 
2. Then design the system organization using an architectural pattern such as a layered or client–server model.


#### Object class identification

- Should focus more on the object, less on implementation
- Refine the object design later
	- Look for common features and then design the inheritance hierarchy


#### Design models

- Shows associations and relationships between entities.
- The bridge between the system requirements and the implementation of a system.

- **Structural model** describes the static structure using object classes and relationships
- **Dynamic model** describes the dynamic structure of the system and show the expected runtime interactions between the system objects.

- Three UML model types are particularly useful for adding detail to use case and architectural models:
	
	- **Subsystem models** 
		- Are *structural models*
		- Show logical groupings of objects into coherent subsystems.
		- Using a form of class diagram with each subsystem shown as a package with enclosed objects.
	  
	- **Sequence models**
		- Are *dynamic models*
		- Show the sequence of object interactions.
		- Using a UML sequence or a collaboration diagram.
	
	- **State-machine models**
		- Are *dynamic models*
		- Show how objects change their state in response to events.
		- Represented in the UML state diagrams.


#### Interface specification

- Design the interfaces between the components in the design.
- For parallel implementation. Once an interface is specified, one may assume that the interface will be implemented.
- Should *not include data representation* 



---
## Design Patterns


### 1. Observer

- *"Tell several objects that the state of some other object has changed"*
- **Purpose:** Establish a one-to-many relationship between objects so that when one object (the subject) changes state, all its dependents (observers) are notified and updated automatically.
- **Type:** Behavioral Pattern.

##### Key Concepts:
- **Subject:** Maintains a list of observers and notifies them of changes.
- **Observers:** Subscribe to and receive updates from the subject.

##### When to Use:
- When an object’s state changes, and you want others to be notified without tightly coupling them.
- Example: A weather station broadcasting updates to multiple display units.


### 2. Facade

- *"Tidy up the interfaces to a number of related objects that have often been developed incrementally"*
- **Purpose:** Provide a unified and simplified interface to a set of interfaces in a subsystem, making it easier to use and reducing complexity.
- **Type:** Structural Pattern.

##### Key Concepts:
- Encapsulates complex subsystems behind a single, simple interface.
- Reduces the dependency of client code on the implementation of subsystems.

##### When to Use:
- When you want to simplify interactions with a complex system.
- Example: A home automation system providing a single interface to control lights, fans, and alarms.


### 3. Iterator 

- *"Provide a standard way of accessing the elements in a collection, irrespective of how that collection is implemented"*
- **Purpose:** Provide a way to access elements of an aggregate object (like a collection) sequentially without exposing its internal representation.
- **Type:** Behavioral Pattern.

##### Key Concepts:
- Separates the iteration logic from the collection.
- Provides a standard way to traverse collections.

##### When to Use:
- When you need a standard way to traverse a collection without knowing its underlying structure.
- Example: Iterating through a list, tree, or graph.


### 4. Decorator 

- *"Allow for the possibility of extending the functionality of an existing class at runtime"*
- **Purpose:** Dynamically add behavior or responsibilities to an object without modifying its structure.
- **Type:** Structural Pattern.

##### Key Concepts:
- Decorators wrap objects and add new behavior.
- Allows for extending functionality in a flexible way.

##### When to Use:
- When you want to add functionality to objects without modifying their code.
- Example: Adding scrollbars to a window in a GUI.



---
## Implementation Issues

Good programming practice (language independent)

- **Reuse:** make as much use as possible of existing code. With levels
	- **System** - Application systems (COTS): reuse entire application systems, with some config by adding and modifying some code.
	- **Component** - Component frameworks: frameworks provide related functions and services. May adapt and extend the components by adding some code.
	- **Object** - Programming language libraries
	- **Abstraction** - Architectural and design patterns: use knowledge of successful abstraction in the design rather than the software

- **Configuration management:** keep track the versions of each software components created in a configuration management system.
	- **Version management** keep track of the different versions of software components.
	- **System integration** define what versions of components are used to create each version of a system.
	- **Problem tracking** report bugs and other problems allow all developers to see who is working on these problems and when they are fixed.
	- **Release management** planning the functionality of new releases and organizing the software for distribution.

- **Host-target development:** Ensure portability between develop(host) and executing(target) system.
	- **Hardware and software requirements of a component** should be provided on the target system
	- **The availability requirements of system** require an alternative implementation of the component in more than one platform in case of platform failure.
	- **Component communications:** deploy component with lots of intercomponent communication on the same platforms or platforms that are physically close.



---
## Open-source Development

- Source code of a software system is published and volunteers are invited to participate in the development process.


### Open-source licensing

- **The GNU General Public License (GPL)**. 
	- If you use open-source software that is licensed under the GPL license, then you must make that software open source


- **The GNU Lesser General Public License (LGPL)**.  
	- You can write components that link to open-source code without having to publish the source of these components.
	- If you change the licensed component, then you must publish this as open source.

- **The Berkley Standard Distribution (BSD) License**. 
	- Nonreciprocal license: not obliged to re-publish any changes or modifications made to open-source code. 
	- Must acknowledge the original creator