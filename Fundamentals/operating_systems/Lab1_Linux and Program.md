
***LINUX SHELLS***


1. **Bash (Bourne-Again Shell)**:

	- **Popularity**: Bash is the most widely used shell among Linux users.
	- **Origins**: It evolved from the original Unix shell, The Bourne Shell (Sh).
	- **Advantages**:
	    - **Command Completion**: Bash provides tab completion, making it easier to navigate commands and filenames.
	    - **Command History**: You can recall previous commands using the arrow keys or by searching through history.
	    - **Widespread Usage**: Many online resources assume you’re using bash, so it’s well-documented.
	    - **Script Portability**: Sh scripts can be directly ported to bash without modification.
	- **Drawbacks**: While powerful, bash scripts can sometimes be less elegant to read and write.

2. **KornShell (ksh)**:
    
    - **Origins**: KornShell originated from Bell Labs in the 1980s.
    - **Similarities to Bash**: There aren’t significant differences between bash and ksh.
    - **Minor Advantages**:
        - **Script Compatibility**: Like bash, ksh allows easy porting of sh scripts.
        - **Interactive Features**: KornShell offers features like command history and tab completion.
        - **Robustness**: It’s a reliable choice for scripting and interactive use.

3. **Z Shell (zsh)**:
    
    - **Features**:
        - **Powerful Autocompletion**: Zsh’s autocompletion is highly customizable and context-aware.
        - **Syntax Highlighting**: It colorizes commands and code as you type.
        - **Plugin Support**: Zsh has an extensive plugin ecosystem.
        - **Interactive Use**: It’s user-friendly and great for interactive sessions.
    - **Customization**: Zsh allows you to tailor your shell experience extensively.

4. **Fish (Friendly Interactive Shell)**:
    
    - **User-Friendly**: Fish aims to be intuitive for beginners.
    - **Features**:
        - **Autosuggestions**: It suggests commands based on your history.
        - **Syntax Highlighting**: Fish colorizes commands and arguments.
        - **Easy Configuration**: The configuration is straightforward.
        - **Interactive and Scripting**: While great for interactive use, it’s less common for scripting.


---
	***LINUX COMMANDLINE INTERFACE***


Redirection (`>> / >`) & Piping (`|`)

- >> / > (`stdout`) and < (`stdin`) used to redirect inputs or output of command into file 
	- e.g. `ls /etc > list.txt`
	- `tr ’a−z’ ’A−Z’ < mycal`: capitalize text in `mycal`
- Piping used to push the result of a command into another command 
	- e.g. `ls /etc |more` : result from `ls /etc` is passed into `more`

`grep`: Global Regular Expression Print, search for a string of character in a specific file

Substitute user do `sudo` 

- Purpose:  allows users to run specific commands with elevated privileges without permanently switching to the root user.
- E.g. 
	- `$ sudo install nginx`: install a package
	- `$ sudo -i`: switch to interactive session root
- Pros:
	- safer practice - every action require password
	- Allows fine-grained control over who can execute privileged commands.

Switch user `su`

- Purpose: switch to a specific user (password for that user is required)
- E.g.
	- `$ su -`: switch to root
- Pros:
	- Provide direct access to root account for tasks require full administrative privilege
	- account switching between other account beside root


---
	***QUICK USAGE OF THE LINUX COMMANDLINE ENVIRONMENT***


