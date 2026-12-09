# DevOps Assignment 1

* **Name:** Muhammad Kashan
* **Roll Number / ID:** 65563
* **GitHub Repository:** https://github.com/muhammadkashanaqil/devops-assignment-1
* **Partner Name:** skashan
* **My Pull Request to Partner's Repo:** [https://github.com/skashan067/devops-assignment-1/pull/1]
* **Partner's Pull Request to My Repo:** [https://github.com/muhammadkashanaqil/devops-assignment-1/pull/1]

---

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

---

## Part 2: Linux command line

### Part 2, Task 1

Commands:
```bash
mkdir -p ~/assignment/linux/data/reports ~/assignment/linux/data/archive
ls -R ~/assignment/linux
```

Output:
```text
/home/kashan/assignment/linux:
data

/home/kashan/assignment/linux/data:
archive  reports

/home/kashan/assignment/linux/data/archive:

/home/kashan/assignment/linux/data/reports:
```

Explanation:
The `-p` flag tells `mkdir` to create parent directories (`assignment`, `linux`, and `data`) automatically if they do not already exist without raising an error. `ls -R` lists the directory tree recursively to verify both folders were created.

### Part 2, Task 2

Commands:
```bash
cd ~/assignment/linux
touch report.txt run.sh
chmod 640 report.txt
chmod 754 run.sh
ls -l
```

Output:
```text
total 4
drwxr-xr-x 4 kashan kashan 4096 Dec  7 20:48 data
-rw-r----- 1 kashan kashan    0 Dec  7 20:55 report.txt
-rwxr-xr-- 1 kashan kashan    0 Dec  7 20:55 run.sh
```

![Part 2 Task 2](screenshots/p2t2.png)

Explanation:
* **`report.txt` (`640` / `rw-r-----`):** The owner (`6` = 4+2) can read and write the file, the group (`4` = 4) can only read it, and others (`0`) have no read, write, or execute permissions.
* **`run.sh` (`754` / `rwxr-xr--`):** The owner (`7` = 4+2+1) can read, write, and execute the script, the group (`5` = 4+1) can read and execute it, and others (`4` = 4) can only read it.

### Part 2, Task 3

Commands:
```bash
printf 'INFO start\nERROR disk full\nINFO user login\nWARN slow response\nERROR timeout\nINFO user logout\nERROR disk full\nINFO backup done\nWARN memory high\nERROR timeout\nINFO restart\nERROR disk full\n' > server.log
grep "ERROR" server.log | wc -l
grep "WARN" server.log | wc -l
grep "ERROR" server.log | grep "disk"
```

Output:
```text
5
2
ERROR disk full
ERROR disk full
ERROR disk full
```

Explanation:
`grep` filters lines matching the specified pattern, the pipe (`|`) passes that stdout directly into the next command, and `wc -l` counts the resulting lines (`5` lines contain `ERROR` and `2` lines contain `WARN`). Chaining two `grep` commands filters for lines containing both `ERROR` and `disk`.

### Part 2, Task 4

Commands:
```bash
sleep 600 &
ps
kill [PID_1]
ps
sleep 600 &
ps
kill -9 [PID_2]
ps
```

Output:
```text
[PASTE REAL TERMINAL OUTPUT FOR BOTH KILL AND KILL -9 HERE]
```

![Part 2 Task 4](screenshots/p2t4.png)

Explanation:
Plain `kill` sends `SIGTERM` (signal 15), which politely requests a process to stop so it can close open files and clean up resources gracefully. `kill -9` sends `SIGKILL` (signal 9), which forces the kernel to terminate the process immediately without cleanup and should only be used when a hung process ignores `SIGTERM`.

### Part 2, Task 5

Commands:
```bash
whoami
groups
sudo apt update
```

Output:
```text
kashan
kashan adm cdrom sudo dip plugdev users
Hit:1 http://archive.ubuntu.com/ubuntu resolute InRelease
Get:2 http://security.ubuntu.com/ubuntu resolute-security InRelease [137 kB]
Hit:3 http://archive.ubuntu.com/ubuntu resolute-updates InRelease
Hit:4 http://archive.ubuntu.com/ubuntu resolute-backports InRelease
Fetched 1443 kB in 2s (586 kB/s)
Reading package lists... Done
```

Explanation:
Using `sudo` for single commands follows the principle of least privilege by elevating permissions only when required and logging administrative actions. Staying logged in permanently as `root` risks accidental system-wide file deletion or misconfiguration from a single typo.

---

## Part 3: Git and GitHub

### Part 3, Task 1

Commands:
```bash
mkdir devops-assignment-1
cd devops-assignment-1
git init -b main
git config user.name "Muhammad Kashan"
git config user.email "mohammadkashan001@gmail.com"
git config user.name
git config user.email
```

Output:
```text
Initialized empty Git repository in /home/kashan/devops-assignment-1/.git/
Muhammad Kashan
mohammadkashan001@gmail.com
```

Explanation:
`git init -b main` initializes a new local Git repository with `main` as the default branch, and `git config` sets and verifies the author identity attached to future commits.

### Part 3, Task 2

Commands:
```bash
touch README.md answers.md
printf '*.log\ntmp/\n.env\n' > .gitignore
touch server.log .env
mkdir -p tmp && touch tmp/temp.txt
git status
git add .gitignore README.md answers.md
git commit -m "Initial commit with README, answers, and .gitignore"
```

Output:
```text
On branch main

No commits yet

Untracked files:
  (use "git add <file>..." to include in what will be committed)
        .gitignore
        README.md
        answers.md

nothing added to commit but untracked files present (use "git add" to track)
[main (root-commit) ...] Initial commit with README, answers, and .gitignore
```

Explanation:
Git checks `.gitignore` before reporting untracked files, so `server.log`, `tmp/`, and `.env` are excluded from `git status` and will not be accidentally committed.

### Part 3, Task 3

Commands:
```bash
echo "Learning Linux, Git and Bash scripting." >> README.md
git status
git add README.md
git status
git commit -m "Update README description"
git status
```



Explanation:
1. After editing `README.md` (first `git status`): The modification exists only in the **working directory** (unstaged).
2. After `git add README.md` (second `git status`): The change is copied into the **staging area** (index), ready to be included in the next commit.
3. After `git commit` (third `git status`): The snapshot is permanently saved in the **repository** (`.git` history), leaving the working directory clean.

### Part 3, Task 4

Commands:
```bash
git remote add origin git@github.com:muhammadkashanaqil/devops-assignment-1.git
git push -u origin main
git remote -v
git log --oneline
```
Output:
```bash
8d504b4 (HEAD -> main, origin/main) complete
8c8edd7 Resolve greeting merge conflict
f8711f8 (branch-b) Update greeting from B
53d7ddb (branch-a) Update greeting from A
54a1f54 Add original greeting
bbd70e7 Update DevOps notes
d98673d Add DevOps notes
4497ce3 Complete Part 3 Git and GitHub
3ff470d Update README description
```

Explanation:
Adding the SSH remote URL links the local repository to GitHub using SSH key authentication, and `git push -u origin main` uploads the local commits while setting `origin/main` as the upstream tracking branch.

---

## Part 4: Branching, merge conflicts and pull requests

### Part 4, Task 1

Commands:
```bash
git switch main
git switch -c add-notes
echo "DevOps combines development and operations." > notes.md
git add notes.md
git commit -m "Add DevOps notes"
echo "Git tracks changes in source code." >> notes.md
git add notes.md
git commit -m "Update DevOps notes"
git switch main
git merge add-notes
git branch -d add-notes
git log --oneline --graph
```

Output:
```text
Switched to a new branch 'add-notes'
[add-notes d98673d] Add DevOps notes
 1 file changed, 1 insertion(+)
 create mode 100644 notes.md
[add-notes bbd70e7] Update DevOps notes
 1 file changed, 1 insertion(+)
Switched to branch 'main'
Updating 4497ce3..bbd70e7
Fast-forward
 notes.md | 2 ++
 1 file changed, 2 insertions(+)
 create mode 100644 notes.md
Deleted branch add-notes (was bbd70e7).
* bbd70e7 (HEAD -> main) Update DevOps notes
* d98673d Add DevOps notes
* 4497ce3 (origin/main) Complete Part 3 Git and GitHub
* 3ff470d Update README description
```

Explanation:
Yes, this was a **fast-forward merge**. Because `main` received no new commits after `add-notes` was created, Git simply moved the `main` branch pointer forward to commit `bbd70e7` without creating a separate merge commit.

### Part 4, Task 2

Commands:
```bash
echo "Hello from main" > greeting.txt
git add greeting.txt
git commit -m "Add original greeting"
git switch -c branch-a
echo "Hello from A" > greeting.txt
git commit -am "Update greeting from A"
git switch main
git switch -c branch-b
echo "Hello from B" > greeting.txt
git commit -am "Update greeting from B"
git switch main
git merge branch-a
git merge branch-b
cat greeting.txt
printf "Hello from A\nHello from B\n" > greeting.txt
git add greeting.txt
git commit -m "Resolve greeting merge conflict"
git log --oneline --graph
```

Output:
```text
Auto-merging greeting.txt
CONFLICT (content): Merge conflict in greeting.txt
Automatic merge failed; fix conflicts and then commit the result.
<<<<<<< HEAD
Hello from A
=======
Hello from B
>>>>>>> branch-b
[main 8c8edd7] Resolve greeting merge conflict
*   8c8edd7 (HEAD -> main) Resolve greeting merge conflict
|\
| * f8711f8 (branch-b) Update greeting from B
* | 53d7ddb (branch-a) Update greeting from A
|/
* 54a1f54 Add original greeting
```

Explanation:
`<<<<<<< HEAD` marks the start of the changes on the current branch (`main`, after merging `branch-a`), `=======` separates the two conflicting versions, and `>>>>>>> branch-b` marks the end of the incoming changes from `branch-b`. Git could not resolve this automatically because both branches edited the exact same line in `greeting.txt` with different content relative to their common ancestor.

### Part 4, Task 3

Commands:
```bash
git clone git@github.com:[partner-username]/devops-assignment-1.git partner-repo
cd partner-repo
git switch -c add-kashan-tip
mkdir -p tips
printf "1. Always test scripts with set -e or explicit exit codes.\n2. Keep commits small and write clear commit messages.\n3. Never commit .env files or private SSH keys to Git.\n" > tips/kashan.md
git add tips/kashan.md
git commit -m "Add Kashan's DevOps tips"
git push -u origin add-kashan-tip
```



Pull Request & Review Links:
* **My Pull Request to Partner's Repository:** [PASTE URL]
* **Partner's Pull Request to My Repository:** [PASTE URL]

Explanation:
I forked my partner's repository, added a three-line tip file on a feature branch (`add-kashan-tip`), and opened a pull request. On my own repository, I reviewed my partner's pull request by leaving an inline comment on their tips file and a general summary comment before approving and merging it into `main`.

### Part 4, Task 4

Commands:
```bash
git switch main
git pull origin main
echo "Part 6 covers Bash scripts, backups, health checks and cron." >> notes.md
git add notes.md
git commit -m "Add Part 6 notes. Closes #1"
git push origin main
```



Closed GitHub Issue Link:
* https://github.com/muhammadkashanaqil/devops-assignment-1/issues/1

Explanation:
Including `Closes #1` in a commit message pushed to the default branch (`main`) triggers GitHub to automatically close Issue #1 and link the commit to the issue history.

---

## Part 5: Services, environment variables and SSH

### Part 5, Task 1
### 1a


Commands:
```bash
sudo apt update && sudo apt install -y apache2
systemctl status apache2 --no-pager
```

### 1b
```bash
sudo systemctl stop apache2
systemctl is-active apache2
sudo systemctl start apache2
sudo systemctl enable apache2
systemctl is-enabled apache2
sudo journalctl -u apache2 --since today --no-pager
```

Output:
```text
● apache2.service - The Apache HTTP Server
     Loaded: loaded (/usr/lib/systemd/system/apache2.service; enabled; preset: enabled)
     Active: active (running) since Mon 2026-12-07 23:30:44 PKT
inactive
Synchronizing state of apache2.service with SysV service script with /usr/lib/systemd/systemd-sysv-install.
Executing: /usr/lib/systemd/systemd-sysv-install enable apache2
enabled
Dec 07 23:30:43 DESKTOP-N1A6CKN systemd[1]: Starting apache2.service - The Apache HTTP Server...
Dec 07 23:30:44 DESKTOP-N1A6CKN systemd[1]: Started apache2.service - The Apache HTTP Server.
Dec 07 23:31:03 DESKTOP-N1A6CKN systemd[1]: Stopping apache2.service - The Apache HTTP Server...
Dec 07 23:31:03 DESKTOP-N1A6CKN systemd[1]: Stopped apache2.service - The Apache HTTP Server.
Dec 07 23:31:53 DESKTOP-N1A6CKN systemd[1]: Starting apache2.service - The Apache HTTP Server...
Dec 07 23:31:53 DESKTOP-N1A6CKN systemd[1]: Started apache2.service - The Apache HTTP Server.
```

![Part 5 Task 1](screenshots/p5t1.png)

Explanation:
`systemctl start` launches the service immediately in the current session, whereas `systemctl enable` creates systemd symlinks so the service starts automatically whenever the system boots.

### Part 5, Task 2

Commands:
```bash
# Terminal 1
export APP_ENV=staging
echo $APP_ENV
printenv APP_ENV

# Terminal 2 (new terminal session)
echo $APP_ENV
printenv APP_ENV
```

Output:
```text
staging
staging

```

![Part 5 Task 2](screenshots/p5t2.png)

Explanation:
`APP_ENV` printed `staging` in the first terminal, but returned empty output in the newly opened terminal because `export` only sets environment variables for the current shell session and its child processes. To make the variable permanent across all new shells, add `export APP_ENV=staging` to `~/.bashrc` (or `~/.profile` / `/etc/environment`).

### Part 5, Task 3

*(Note: Tested using `ssh localhost` on my Ubuntu WSL2 instance with `openssh-server` enabled.)*

Commands:
```bash
hostname -I
ssh-keygen -t ed25519
ssh-copy-id kashan@localhost
ssh kashan@localhost "hostname && exit"
echo "Hello from Kashan" > hello-from-kashan.txt
scp hello-from-kashan.txt kashan@localhost:~/
cat ~/.ssh/authorized_keys
```

Output:
```bash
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
![Part 5 Task 3](screenshots/p5t3.png)

Explanation:
The **private key** (`~/.ssh/id_ed25519`) must stay strictly private on your local machine. If it is shared or leaked, anyone with that file can authenticate as you without a password and gain unauthorized access to every server containing your corresponding public key.

---

## Part 6: Bash scripting and cron

### Part 6, Task 1

Script (`scripts/sys_report.sh`):
```bash
#!/bin/bash
HOST=$(hostname)
TODAY=$(date +%Y-%m-%d)

echo "Hostname: $HOST"
echo "Date: $TODAY"
echo "Current user: $(whoami)"
echo "Disk usage of /:"
df -h /
```

Commands:
```bash
chmod +x scripts/sys_report.sh
./scripts/sys_report.sh
```

Output:
```text
Hostname: DESKTOP-N1A6CKN
Date: 2026-12-07
Current user: kashan
Disk usage of /:
Filesystem      Size  Used Avail Use% Mounted on
/dev/sdd       1007G  1.7G  955G   1% /
```
![Part 6 Task 1](screenshots/p6t1.png)

Explanation:
The script captures the output of `hostname` and `date +%Y-%m-%d` into variables using `$(...)` command substitution and prints them alongside the active user and root filesystem usage (`df -h /`).

### Part 6, Task 2

Script (`scripts/backup_linux.sh`):
```bash
#!/bin/bash
SOURCE_DIR="$HOME/assignment/linux"
BACKUP_DIR="$HOME/assignment/backups"
TIMESTAMP=$(date +%Y-%m-%d-%H%M)

if [ ! -d "$SOURCE_DIR" ]; then
  echo "Error: Source folder $SOURCE_DIR does not exist." >&2
  exit 1
fi

mkdir -p "$BACKUP_DIR"
ARCHIVE="$BACKUP_DIR/linux-$TIMESTAMP.tar.gz"
tar -czf "$ARCHIVE" -C "$HOME/assignment" linux
echo "Backup created: $ARCHIVE"
```

Commands:
```bash
chmod +x scripts/backup_linux.sh
./scripts/backup_linux.sh
echo $?
tar -tzf ~/assignment/backups/linux-*.tar.gz
mv ~/assignment/linux ~/assignment/linux-temp
./scripts/backup_linux.sh
echo $?
mv ~/assignment/linux-temp ~/assignment/linux
```
![Part 6 Task 2](screenshots/p6t2.png)
Explanation:
First, the script verifies whether `$HOME/assignment/linux` exists; if missing, it writes an error to stderr and exits with code `1`. When the directory exists, `mkdir -p` ensures `~/assignment/backups` is present and `tar -czf` compresses the directory into a timestamped `.tar.gz` archive (exit code `0`).

### Part 6, Task 3

Script (`scripts/site_check.sh`):
```bash
#!/bin/bash
STATUS_CODE=$(curl -s -o /dev/null -w "%{http_code}" http://localhost)

if [ "$STATUS_CODE" = "200" ]; then
  echo "$(date '+%Y-%m-%d %H:%M:%S') - OK ($STATUS_CODE)"
  exit 0
else
  echo "$(date '+%Y-%m-%d %H:%M:%S') - FAIL ($STATUS_CODE)"
  exit 1
fi
```

Commands:
```bash
chmod +x scripts/site_check.sh
sudo systemctl start apache2
./scripts/site_check.sh
echo $?
sudo systemctl stop apache2
./scripts/site_check.sh
echo $?
sudo systemctl start apache2
```
![Part 6 Task 3](screenshots/p6t3.png)



Explanation:
`curl -s -o /dev/null -w "%{http_code}"` discards the HTML response body and outputs only the HTTP status code. The script exits with `0` and prints `OK` when `apache2` returns `200`, and exits with `1` and prints `FAIL` when `apache2` is stopped (`000`).

### Part 6, Task 4

Commands:
```bash
kashan@DESKTOP-N1A6CKN:~/devops-assignment-12$ */2 * * * * /home/kashan/devops-assignment-12/site_check.sh >> /home/kashan/assignment/cron.log 2>&1
```
Commands:
```bash
crontab -l
tail -n 10 ~/assignment/cron.log
```
![Part 6 Task 3](screenshots/p6t4.png)


* **(a) Every day at 14:30:** `30 14 * * *`
* **(b) Every Monday to Friday at 06:00:** `0 6 * * 1-5`

Explanation:
`*/2 * * * *` runs the script every two minutes using full absolute paths because `cron` executes with a minimal `PATH` environment. Redirecting `>> /home/kashan/assignment/cron.log 2>&1` appends both standard output and standard error to the log file.