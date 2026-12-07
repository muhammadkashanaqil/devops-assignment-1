# Devops Assignment 1

Muhammad kashan | Id  : 65563

## Part 1, DevOps concepts

### Task 1: Problems between developers and operations

Question: Developers finish a feature in two weeks, but operations releases it every three months and blames developers when something breaks.
Problem :
Slow deployment
DevOps solution :
Automate testing and deployment so small changes can be released frequently.
Problem :
Lack of collaboration and blaming
DevOps solution :
Build shared responsibility and a blameless culture between developers and operations.

### Task 2: Eight stages of the DevOps lifecycle


| Stage   | Tool           |
| ------- | -------------- |
| Plan    | GitHub Issues  |
| Code    | Git            |
| Build   | GitHub Actions |
| Test    | pytest         |
| Release | Docker         |
| Deploy  | Kubernetes     |
| Operate | Ansible        |
| Monitor | Grafana        |

### Task 3: CALMS pillars with examples


| Pillar      | Student team example                                    |
| ----------- | ------------------------------------------------------- |
| Culture     | Team members work together to fix bugs.                 |
| Automation  | Automatically run tests when code changes.              |
| Lean        | Complete small features instead of many tasks together. |
| Measurement | Measure deployment time and failure rate.               |
| Sharing     | Share documentation and knowledge on GitHub.            |

### Task 4: DORA metrics and Three Ways

Speed metrics: Deployment frequency and lead time for changes.

Stability metrics: Change failure rate and time to restore service.

| Scenario                             | DevOps Way         |
| ------------------------------------ | ------------------ |
| Automated test detects a failed push | Feedback           |
| Blameless review after an outage     | Continual learning |
| Release small changes every day      | Flow               |


## Part 2, Linux command line
### Task1 :
### Commands :

```bash
kashan@DESKTOP-N1A6CKN:~/devops-assignment-1$ mkdir -p ~/assignment/linux/data/reports                                  kashan@DESKTOP-N1A6CKN:~/devops-assignment-1$ mkdir -p ~/assignment/linux/data/archive                                  kashan@DESKTOP-N1A6CKN:~/devops-assignment-1$ ls -R ~/assignment/linux 

```

### Output:

```bash
kashan@DESKTOP-N1A6CKN:~/devops-assignment-1$ ls -R ~/assignment/linux                                                  /home/kashan/assignment/linux:                                                                                          data                                                                                                                                                                                                                                            /home/kashan/assignment/linux/data:                                                                                     archive  reports                                                                                                                                                                                                                                /home/kashan/assignment/linux/data/archive:                                                                                                                                                                                                     /home/kashan/assignment/linux/data/reports:  

```
### Explanation:
mkdir -p creates directories along with any missing parent directories. ls -R displays all directories recursively.



## Part 1 , Task 2
### Commands :

```bash
kashan@DESKTOP-N1A6CKN:~/devops-assignment-1$ cd ~/assignment/linux                                                     kashan@DESKTOP-N1A6CKN:~/assignment/linux$ touch report.txt                                                             kashan@DESKTOP-N1A6CKN:~/assignment/linux$ touch run.sh                                                                 kashan@DESKTOP-N1A6CKN:~/assignment/linux$ chmod 640 report.txt                                                         kashan@DESKTOP-N1A6CKN:~/assignment/linux$ chmod 754 run.sh                                                             kashan@DESKTOP-N1A6CKN:~/assignment/linux$ ls -l  
```

### Output:
```bash
kashan@DESKTOP-N1A6CKN:~/assignment/linux$ ls -l
total 4
drwxr-xr-x 4 kashan kashan 4096 Dec  7 20:48 data
-rw-r----- 1 kashan kashan    0 Dec  7 20:55 report.txt
-rwxr-xr-- 1 kashan kashan    0 Dec  7 20:55 run.sh
```
![Part 2 Task 2](screenshots/p2t2.png)
### Explanation:


## Part 2 , Task 3

### Commands :
```bash
kashan@DESKTOP-N1A6CKN:~/assignment/linux$ printf 'INFO start\nERROR disk full\nINFO user login\nWARN slow response\nERROR timeout\nINFO user logout\nERROR disk full\nINFO backup done\nWARN memory high\nERROR timeout\nINFO restart\nERROR disk full\n' > server.log
kashan@DESKTOP-N1A6CKN:~/assignment/linux$ cat server.log
INFO start
ERROR disk full
INFO user login
WARN slow response
ERROR timeout
INFO user logout
ERROR disk full
INFO backup done
WARN memory high
ERROR timeout
INFO restart
ERROR disk full
kashan@DESKTOP-N1A6CKN:~/assignment/linux$
```
### Output:

```bash
kashan@DESKTOP-N1A6CKN:~/assignment/linux$ grep ERROR server.log | wc -l
5
kashan@DESKTOP-N1A6CKN:~/assignment/linux$ grep ERROR server.log | grep disk
ERROR disk full
ERROR disk full
ERROR disk full
kashan@DESKTOP-N1A6CKN:~/assignment/linux$
```
### Explanation:
grep finds matching lines, the pipe transfers output to another command, and wc -l counts the lines.



## Part 2 , Task 4: Background processes
### Commands :

```bash
kashan@DESKTOP-N1A6CKN:~/assignment/linux$ sleep 600 &
[1] 3301
kashan@DESKTOP-N1A6CKN:~/assignment/linux$ ps
    PID TTY          TIME CMD
   1156 pts/0    00:00:00 bash
   3301 pts/0    00:00:00 sleep
   3311 pts/0    00:00:00 ps
kashan@DESKTOP-N1A6CKN:~/assignment/linux$
```

### Output:

```bash
kashan@DESKTOP-N1A6CKN:~/assignment/linux$ kill -9 3301
[1]+  Killed                     sleep 600
kashan@DESKTOP-N1A6CKN:~/assignment/linux$
```
![alt text](p2t4.png)
### Explanation:
kill sends SIGTERM, which allows the process to clean up before stopping. kill -9 sends SIGKILL, which forces termination without cleanup and should only be used when normal termination fails.


## Part 2 , Task 5: Users, groups and sudo
### Commands :

```bash
kashan@DESKTOP-N1A6CKN:~/assignment/linux$ whoami
kashan@DESKTOP-N1A6CKN:~/assignment/linux$ groups
kashan@DESKTOP-N1A6CKN:~/assignment/linux$ sudo apt update
```

### Output:

```bash
kashan
kashan adm cdrom sudo dip plugdev users
kashan@DESKTOP-N1A6CKN:~/assignment/linux$ sudo apt update
[sudo: authenticate] Password:
Hit:1 http://archive.ubuntu.com/ubuntu resolute InRelease
Get:2 http://security.ubuntu.com/ubuntu resolute-security InRelease [137 kB]
Hit:3 http://archive.ubuntu.com/ubuntu resolute-updates InRelease
Hit:4 http://archive.ubuntu.com/ubuntu resolute-backports InRelease
Get:5 http://security.ubuntu.com/ubuntu resolute-security/main amd64 Packages [791 kB]
Get:6 http://security.ubuntu.com/ubuntu resolute-security/main Translation-en [174 kB]
Get:7 http://security.ubuntu.com/ubuntu resolute-security/universe amd64 Packages [255 kB]
Get:8 http://security.ubuntu.com/ubuntu resolute-security/universe Translation-en [85.5 kB]
Fetched 1443 kB in 2s (586 kB/s)
177 packages can be upgraded. Run 'apt list --upgradable' to see them.
kashan@DESKTOP-N1A6CKN:~/assignment/linux$
```

### Explanation:
Using sudo for individual commands is safer than remaining logged in as root because it limits elevated privileges to commands that require them and reduces accidental system damage.

## Part 3 , Task 1

### Commands :

```bash
mkdir devops-assignment-1
cd devops-assignment-1
git config user.name "kashan"
git config user.email "mohammadkashan001@gmail.com"
touch README.md
touch answers.md
touch .gitignore
mkdir -p scripts screenshots tips
git init -b main

```

### Output:

```bash
Initialized empty Git repository in /home/kashan/devops-assignment-1/.git/
```

## Part 3 , Task 2

### Commands :

```bash
touch README.md
touch answers.md
touch .gitignoremkdir -p scripts screenshots tips

printf '*.log\ntmp/\n.env\n' > .gitignore
```

### Output:

```bash
kashan@DESKTOP-N1A6CKN:~/devops-assignment-1$ ls -l
total 24
-rw-r--r-- 1 kashan kashan   67 Dec  7 16:29 README.md
-rw-r--r-- 1 kashan kashan  675 Dec  7 20:13 answers.md
drwxr-xr-x 2 kashan kashan 4096 Dec  7 15:43 screenshots
drwxr-xr-x 2 kashan kashan 4096 Dec  7 15:43 scripts
-rw-r--r-- 1 kashan kashan    0 Dec  7 16:33 server.log
drwxr-xr-x 2 kashan kashan 4096 Dec  7 15:43 tips
drwxr-xr-x 2 kashan kashan 4096 Dec  7 16:33 tmp



kashan@DESKTOP-N1A6CKN:~/devops-assignment-1$ git status
On branch main

No commits yet

Untracked files:
  (use "git add <file>..." to include in what will be committed)
        .gitignore
        README.md
        answers.md

nothing added to commit but untracked files present (use "git add" to track)
```

### Explanation:

The .env, server.log and tmp/ files should not appear as untracked files because .gitignore excludes them.




## Part 3 , Task 3: Users, groups and sudo
### Commands :

```bash
kashan@DESKTOP-N1A6CKN:~/devops-assignment-1$ cd ~/devops-assignment-1
kashan@DESKTOP-N1A6CKN:~/devops-assignment-1$
kashan@DESKTOP-N1A6CKN:~/devops-assignment-1$ echo "Learning Linux, Git and Bash scripting." >> README.md
kashan@DESKTOP-N1A6CKN:~/devops-assignment-1$
kashan@DESKTOP-N1A6CKN:~/devops-assignment-1$ git status
```

### Output:

```bash
On branch main

No commits yet

Changes to be committed:
  (use "git rm --cached <file>..." to unstage)
        new file:   .gitignore
        new file:   README.md
        new file:   answers.md
        new file:   image.png
        new file:   p2t4.png
        new file:   screenshots/p2t2.png

Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working directory)
        modified:   README.md
        modified:   answers.md

kashan@DESKTOP-N1A6CKN:~/devops-assignment-1$



kashan@DESKTOP-N1A6CKN:~/devops-assignment-1$ git status
On branch main

No commits yet

Changes to be committed:
  (use "git rm --cached <file>..." to unstage)
        new file:   .gitignore
        new file:   README.md
        new file:   answers.md
        new file:   image.png
        new file:   p2t4.png
        new file:   screenshots/p2t2.png

Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working directory)
        modified:   answers.md

kashan@DESKTOP-N1A6CKN:~/devops-assignment-1$


```

### Explanation:



## Part 3 , Task 4 — Push to GitHub
### Commands :

```bash
kashan@DESKTOP-N1A6CKN:~/devops-assignment-1$ ssh-keygen -t ed25519 -C "mohammadkashan001@gmail.com"
Generating public/private ed25519 key pair.
Enter file in which to save the key (/home/kashan/.ssh/id_ed25519):
Created directory '/home/kashan/.ssh'.
Enter passphrase for "/home/kashan/.ssh/id_ed25519" (empty for no passphrase):
Enter same passphrase again:
Your identification has been saved in /home/kashan/.ssh/id_ed25519
Your public key has been saved in /home/kashan/.ssh/id_ed25519.pub
The key fingerprint is:
SHA256:1CCJYWRrgygZlcbCqqPBZ4mhsQ8L99IzDWnUq3gvQLQ mohammadkashan001@gmail.com
The key's randomart image is:
+--[ED25519 256]--+
|oo.o=o...        |
|.==+.... o       |
|=+..+.  . .      |
|+.E.....         |
|++o... .S        |
|Ooo++ .          |
|oBo* +           |
|o + O .          |
|   o =.          |
+----[SHA256]-----+
kashan@DESKTOP-N1A6CKN:~/devops-assignment-1$ cat ~/.ssh/id_ed25519.pub
ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIEATN02sRXurC0v26Ajkj7uncCm98AGFY7q5FyAe6gPA mohammadkashan001@gmail.com
kashan@DESKTOP-N1A6CKN:~/devops-assignment-1$ ssh -T git@github.com
The authenticity of host 'github.com (4.186.157.192)' can't be established.
ED25519 key fingerprint is: SHA256:+DiY3wvvV6TuJJhbpZisF/zLDA0zPMSvHdkr4UvCOqU
This key is not known by any other names.
Are you sure you want to continue connecting (yes/no/[fingerprint])? yes
Warning: Permanently added 'github.com' (ED25519) to the list of known hosts.
Hi muhammadkashanaqil! You've successfully authenticated, but GitHub does not provide shell access.
kashan@DESKTOP-N1A6CKN:~/devops-assignment-1$ git remote add origin https://github.com/muhammadkashanaqil/devops-assignment-1.git
```

### Output:

```bash
Enumerating objects: 8, done.
Counting objects: 100% (8/8), done.
Delta compression using up to 4 threads
Compressing objects: 100% (6/6), done.
Writing objects: 100% (8/8), 59.20 KiB | 2.11 MiB/s, done.
Total 8 (delta 0), reused 0 (delta 0), pack-reused 0 (from 0)
To github.com:muhammadkashanaqil/devops-assignment-1.git
 * [new branch]      main -> main
branch 'main' set up to track 'origin/main'.
kashan@DESKTOP-N1A6CKN:~/devops-assignment-1$
```

### Explanation:




## Part 3 , Task 2

### Commands :

```bash

```

### Output:

```bash

```

### Explanation:
