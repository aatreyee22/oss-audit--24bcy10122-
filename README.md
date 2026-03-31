# oss-audit--24bcy10122-
# OSS Audit Project – Git Analysis

## Student Details

* **Name:** Aatreyee Sen
* **Roll Number:** [24BCY10122]

---

##  Chosen Software

* **Software:** Git
* **Type:** Open Source Version Control System
* **License:** GNU General Public License (GPL v2)

---

##  Project Overview

This project analyzes Git as an open-source software tool. It includes:

* Linux footprint analysis
* Shell scripting tasks
* Ecosystem and comparison study

---

##  Shell Scripts Description

###  Script 1 – System Identity

Displays system information such as:

* Username
* OS details
* Uptime
* Date and time

---

###  Script 2 – Package Inspector

Checks if Git is installed and displays:

* Version
* Package details

---

###  Script 3 – Disk & Permissions Auditor

Analyzes:

* Disk usage of directories
* Permissions of configuration files

---

###  Script 4 – Log Analyzer

* Takes a log file and keyword as input
* Counts occurrences of the keyword
* Displays last few matching lines

---

###  Script 5 – Manifesto Generator

* Takes user input
* Generates a personalized open-source manifesto
* Saves output to a `.txt` file

---

##  How to Run the Scripts (Step-by-Step)

### 1. Open Linux Terminal (Ubuntu in WSL)

### 2. Navigate to project folder

```bash
cd ~/oss-audit/scripts
```

### 3. Give execution permission

```bash
chmod +x script1.sh script2.sh script3.sh script4.sh script5.sh
```

---

### ▶️ Run Scripts

#### Script 1

```bash
./script1.sh
```

#### Script 2

```bash
./script2.sh
```

#### Script 3

```bash
./script3.sh
```

#### Script 4

```bash
sudo ./script4.sh /var/log/dpkg.log install
```

#### Script 5

```bash
./script5.sh
```

---

##  Dependencies

Make sure the following are installed:

```bash
sudo apt update
sudo apt install git
```

Additional tools used:

* Bash shell
* Core Linux utilities (grep, ls, du, etc.)

---

##  Notes

* Script 4) require **sudo access** to read system logs
* Ensure scripts are in the correct directory before running

---

## Conclusion

This project demonstrates practical understanding of:

* Open-source software (Git)
* Linux system structure
* Shell scripting and automation
