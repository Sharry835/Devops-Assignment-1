#Name: Muhammad Sharjeel Iqbal
#Student ID: 15434
#DevOps Assignment 1



# Part 1: DevOps concepts

## Part 1, Task 1

1. **Slow, large-batch deployments:** Deploying only once every three months creates a huge backlog of changes. When a large batch is released all at once, the risk of failure is high and finding the exact bug becomes difficult.
   * **DevOps Fix:** Implement CI/CD (Continuous Integration and Continuous Delivery) pipelines with automated testing. This allows the team to integrate and deploy small, tested changes frequently and safely.

2. **Siloed teams and blame culture:** Developers and operations work separately, and when a release breaks, operations blames developers instead of solving the root cause together.
   * **DevOps Fix:** Build a culture of shared responsibility where Dev and Ops collaborate throughout the lifecycle. Use blameless postmortems after an incident to fix the process rather than blaming individuals.

## Part 1, Task 2

1. **Plan:** GitHub Issues
2. **Code:** Git
3. **Build:** Docker (or npm / Maven)
4. **Test:** GitHub Actions (or Pytest)
5. **Release:** GitHub Releases (or Jenkins)
6. **Deploy:** Ansible (or Docker)
7. **Operate:** Kubernetes (or Linux)
8. **Monitor:** Prometheus (or Grafana)

## Part 1, Task 3

* **Culture:** Hold a quick weekly check-in and do blameless reviews when a bug or merge conflict happens so everyone shares responsibility.
* **Automation:** Set up a GitHub Actions workflow to automatically run tests or lint checks on every push.
* **Lean:** Break the project into small tasks and submit small Pull Requests regularly instead of merging everything on the last day.
* **Measurement:** Track build pass/fail rates and how long Pull Requests wait for review to spot bottlenecks.
* **Sharing:** Document setup steps clearly in `README.md` and share troubleshooting fixes with teammates on GitHub or team chat.

## Part 1, Task 4

**(a) Four DORA Metrics:**
* **Speed:** Deployment Frequency, Lead Time for Changes
* **Stability:** Change Failure Rate, Mean Time to Recovery (MTTR)

**(b) Matching to the Three Ways:**
* An automated test that fails a push within minutes → **Feedback**
* A blameless review after an outage → **Continual learning**
* Releasing small changes every day instead of one big release every quarter → **Flow**

# Part 2: Linux command line

## Part 2, Task 1

Commands:
```bash
mkdir -p ~/assignment/linux/data/reports ~/assignment/linux/data/archive
ls -R ~/assignment/linux
```

Output:
```text
/home/sharjeel/assignment/linux:
data

/home/sharjeel/assignment/linux/data:
archive  reports

/home/sharjeel/assignment/linux/data/archive:

/home/sharjeel/assignment/linux/data/reports:
```

Explanation:
I used `mkdir -p` to create the nested directory paths in one step, and `ls -R` to recursively display the created directory structure.

## Part 2, Task 2

Commands:
```bash
cd ~/assignment/linux
touch report.txt run.sh
chmod 640 report.txt
chmod 754 run.sh
ls -l report.txt run.sh
```

Output:
```text
sharjeel@SharjeelIqbal:~/assignment/linux$ chmod 640 report.txt
sharjeel@SharjeelIqbal:~/assignment/linux$ chmod 754 run.sh
sharjeel@SharjeelIqbal:~/assignment/linux$ ls -l report.txt run.sh
-rw-r----- 1 sharjeel sharjeel 0 Nov 29 08:47 report.txt
-rwxr-xr-- 1 sharjeel sharjeel 0 Nov 29 08:47 run.sh
```

![Part 2 Task 2](screenshots/p2t2.jpeg)

Explanation:
* `report.txt` uses **640** (`rw-r-----`): The owner can read and write (6), the group can only read (4), and others have no permissions (0).
* `run.sh` uses **754** (`rwxr-xr--`): The owner can read, write, and execute (7), the group can read and execute (5), and others can only read (4).

## Part 2, Task 3

Commands:
```bash
printf 'INFO start\nERROR disk full\nINFO user login\nWARN slow response\nERROR timeout\nINFO user logout\nERROR disk full\nINFO backup done\nWARN memory high\nERROR timeout\nINFO restart\nERROR disk full\n' > server.log
grep "ERROR" server.log | wc -l
grep "WARN" server.log | wc -l
grep "ERROR" server.log | grep "disk"
```

Output:
```text
sharjeel@SharjeelIqbal:~/assignment/linux$ grep "ERROR" server.log | wc -l
5
sharjeel@SharjeelIqbal:~/assignment/linux$ grep "WARN" server.log | wc -l
2
sharjeel@SharjeelIqbal:~/assignment/linux$ grep "ERROR" server.log | grep "disk"
ERROR disk full
ERROR disk full
ERROR disk full
```

Explanation:
There are 5 lines containing `ERROR` and 2 lines containing `WARN`. Piping `grep "ERROR"` into `grep "disk"` filters and displays only the 3 lines that contain both words (`ERROR disk full`).

## Part 2, Task 4

Commands:
```bash
sleep 600 &
ps
kill <PID_1>
sleep 600 &
ps
kill -9 <PID_2>
```

Output:
```text
sharjeel@SharjeelIqbal:~/assignment/linux$ sleep 600 &
[1] 9292
sharjeel@SharjeelIqbal:~/assignment/linux$ ps
    PID TTY          TIME CMD
    348 pts/0    00:00:01 bash
   9292 pts/0    00:00:00 sleep
   9302 pts/0    00:00:00 ps
sharjeel@SharjeelIqbal:~/assignment/linux$ kill 9292
[1]+  Terminated                 sleep 600
sharjeel@SharjeelIqbal:~/assignment/linux$ sleep 600 &
[1] 9321
sharjeel@SharjeelIqbal:~/assignment/linux$ ps
    PID TTY          TIME CMD
    348 pts/0    00:00:01 bash
   9321 pts/0    00:00:00 sleep
   9335 pts/0    00:00:00 ps
sharjeel@SharjeelIqbal:~/assignment/linux$ kill -9
kill: usage: kill [-s sigspec | -n signum | -sigspec] pid | jobspec ... or kill -l [sigspec]
```

![Part 2 Task 4](screenshots/p2t4.jpeg)

Explanation:
A plain `kill` sends the `SIGTERM` signal, which politely asks a process to stop so it can save data and clean up resources, whereas `kill -9` sends `SIGKILL`, which forces the kernel to terminate the process immediately without cleanup. You should always try plain `kill` first for a safe shutdown, and only use `kill -9` as a last resort when a process is frozen or ignores `SIGTERM`.

## Part 2, Task 5

Commands:
```bash
whoami
groups
sudo apt update
```

Output:
```text
sharjeel@SharjeelIqbal:~$ sudo apt update
[sudo: authenticate] Password:
Get:1 http://security.ubuntu.com/ubuntu resolute-security InRelease [137 kB]
Hit:2 http://archive.ubuntu.com/ubuntu resolute InRelease
Get:3 http://archive.ubuntu.com/ubuntu resolute-updates InRelease [137 kB]
Get:4 http://security.ubuntu.com/ubuntu resolute-security/main amd64 Components [46.6 kB]
Get:5 http://security.ubuntu.com/ubuntu resolute-security/universe amd64 Components [62.8 kB]
Get:6 http://archive.ubuntu.com/ubuntu resolute-backports InRelease [137 kB]
Get:7 http://archive.ubuntu.com/ubuntu resolute-updates/main amd64 Components [110 kB]
Get:8 http://archive.ubuntu.com/ubuntu resolute-updates/universe amd64 Components [208 kB]
Get:9 http://archive.ubuntu.com/ubuntu resolute-backports/universe amd64 Components [1056 B]
Fetched 840 kB in 3s (313 kB/s)
64 packages can be upgraded. Run 'apt list --upgradable' to see them.
sharjeel@SharjeelIqbal:~$ whoami
sharjeel
sharjeel@SharjeelIqbal:~$ groups
sharjeel adm cdrom sudo dip plugdev users
```

Explanation:
Using `sudo` for single commands is safer than staying logged in as `root` because it limits administrative privileges to just that one command, reducing the risk of accidental system-wide damage or security breaches. It also creates an audit log of who ran which privileged command.

## Part 3, Task 3

Commands:
```bash
echo "# DevOps Assignment 1" >> README.md
git status
git add README.md
git status
git commit -m "Update README.md with project title"
```

Output (after editing README.md):
```text
sharjeel@SharjeelIqbal:/mnt/c/WINDOWS/system32/devops-assignment-1$ echo "DevOps Assignment 1" >> README.md
sharjeel@SharjeelIqbal:/mnt/c/WINDOWS/system32/devops-assignment-1$ git status
On branch master
Untracked files:
  (use "git add <file>..." to include in what will be committed)
        .gitignore
        README.md
```

Output (after git add README.md):
```text
sharjeel@SharjeelIqbal:/mnt/c/WINDOWS/system32/devops-assignment-1$ git add README.md
sharjeel@SharjeelIqbal:/mnt/c/WINDOWS/system32/devops-assignment-1$ git status
On branch master
Changes to be committed:
  (use "git restore --staged <file>..." to unstage)
        new file:   README.md

Untracked files:
  (use "git add <file>..." to include in what will be committed)
        .gitignore
```

Output (after git commit):
```text
sharjeel@SharjeelIqbal:/mnt/c/WINDOWS/system32/devops-assignment-1$ git commit -m "Update README.md with Devops Assignment 1"
[master e2e3a52] Update README.md with Devops Assignment 1
 1 file changed, 1 insertion(+)
 create mode 100644 README.md
```

Explanation:
* **After editing `README.md`:** The change is in the **working directory** (unstaged).
* **After `git add README.md`:** The change moves to the **staging area** (ready to be committed).
* **After `git commit`:** The change is permanently saved in the **repository** (local Git history).

## Part 3, Task 4

Commands:
```bash
git remote add origin git@github.com:YOUR_USERNAME/devops-assignment-1.git
git branch -M main
git push -u origin main
git remote -v
git log --oneline
```

Output (`git remote -v`):
```text
sharjeel@SharjeelIqbal:/mnt/c/WINDOWS/system32/devops-assignment-1$ git remote -v
origin  git@github.com:Sharry835/Devops-Assignment-1.git (fetch)
origin  git@github.com:Sharry835/Devops-Assignment-1.git (push)
```

Output (`git log --oneline`):
```text
sharjeel@SharjeelIqbal:/mnt/c/WINDOWS/system32/devops-assignment-1$ git log --oneline
32a5141 (HEAD -> main, origin/main) Complete Part 3: Git and Github
e2e3a52 Update README.md with Devops Assignment 1
cc172e1 Complete Part 2: Linux Command Line
96c0dae Complete Part1: DevOps Concepts
```

Explanation:
I created an empty repository on GitHub without a README, connected it as `origin` using the SSH URL, and pushed my `main` branch. The `git log --oneline` output confirms the repository history has at least four commits showing progress across the assignment.

# Part 4: Branching, merge conflicts and pull requests

## Part 4, Task 1

Commands:
```bash
git checkout -b add-notes
echo "# DevOps Notes" > notes.md
git add notes.md
git commit -m "Add notes.md"
echo "Learning Git branching and merging." >> notes.md
git add notes.md
git commit -m "Add branching note to notes.md"
git checkout main
git merge add-notes
git branch -d add-notes
git log --oneline --graph
```

Output (`git log --oneline --graph`):
```text
sharjeel@SharjeelIqbal:/mnt/c/WINDOWS/system32/devops-assignment-1$ git log --oneline --graph
* 21c0fce (HEAD -> main) Change in notes.md file
* 5b298db crating add notes branch
* 5d8a3fb (origin/main) Update answers.md after Part 3
* 32a5141 Complete Part 3: Git and Github
* e2e3a52 Update README.md with Devops Assignment 1
* cc172e1 Complete Part 2: Linux Command Line
* 96c0dae Complete Part1: DevOps Concepts
```

Explanation:
Yes, this was a **fast-forward merge**. Because no new commits were made on `main` after `add-notes` was created, Git simply moved the `main` branch pointer forward to the latest commit of `add-notes` without needing to create a separate merge commit.

## Part 4, Task 2

Commands:
```bash
echo "Hello from main" > greeting.txt
git add greeting.txt
git commit -m "Add greeting.txt on main"
git checkout -b branch-a
echo "Hello from A" > greeting.txt
git add greeting.txt
git commit -m "Update greeting on branch-a"
git checkout main
git checkout -b branch-b
echo "Hello from B" > greeting.txt
git add greeting.txt
git commit -m "Update greeting on branch-b"
git checkout main
git merge branch-a
git merge branch-b
cat greeting.txt
printf "Hello from A\nHello from B\n" > greeting.txt
git add greeting.txt
git commit -m "Resolve merge conflict by keeping both greetings"
```

Output (`greeting.txt` with conflict markers):
```text
sharjeel@SharjeelIqbal:/mnt/c/WINDOWS/system32/devops-assignment-1$ git checkout main
Switched to branch 'main'
Your branch is ahead of 'origin/main' by 3 commits.
  (use "git push" to publish your local commits)
sharjeel@SharjeelIqbal:/mnt/c/WINDOWS/system32/devops-assignment-1$ git merge branch-a
Updating 0d0495d..8968628
Fast-forward
 greeting.txt | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
sharjeel@SharjeelIqbal:/mnt/c/WINDOWS/system32/devops-assignment-1$ git merge branch-b
Auto-merging greeting.txt
CONFLICT (content): Merge conflict in greeting.txt
Automatic merge failed; fix conflicts and then commit the result.
sharjeel@SharjeelIqbal:/mnt/c/WINDOWS/system32/devops-assignment-1$ cat greeting.txt
<<<<<<< HEAD
Hello from A
=======
Hello from B
>>>>>>> branch-b
```

Explanation:
* `<<<<<<< HEAD` marks the start of the changes in the current branch (`main`, which already merged `branch-a`).
* `=======` separates the current branch's changes from the incoming branch's changes.
* `>>>>>>> branch-b` marks the end of the incoming changes from `branch-b`.
* Git could not resolve this automatically because both branches modified the exact same line of `greeting.txt` in different ways, so human input was required to decide which content to keep.

## Part 4, Task 3

* **My Pull Request to Partner's Repo:** https://github.com/Sharry835/Devops-Assignment-1/pull/1
* **Partner's Pull Request to My Repo (Reviewed & Merged):** https://github.com/Sharry835/Devops-Assignment-1/pull/1

## Part 4, Task 4

* **Closed GitHub Issue:** https://github.com/Sharry835/Devops-Assignment-1/issues/2

# Part 5: Services, environment variables and SSH

## Part 5, Task 1

Commands:
```bash
sudo apt update && sudo apt install -y apache2
sudo systemctl status apache2
sudo systemctl stop apache2
sudo systemctl status apache2
sudo systemctl start apache2
sudo systemctl enable apache2
systemctl is-enabled apache2
sudo journalctl -u apache2 --since today
```

Output:
```text
sharjeel@SharjeelIqbal:/mnt/c/WINDOWS/system32/Devops-Assignment-1$ sudo apt update && sudo apt install -y apache2
[sudo: authenticate] Password:
Get:1 http://security.ubuntu.com/ubuntu resolute-security InRelease [137 kB]
Hit:2 http://archive.ubuntu.com/ubuntu resolute InRelease
Get:3 http://archive.ubuntu.com/ubuntu resolute-updates InRelease [137 kB]
Get:4 http://security.ubuntu.com/ubuntu resolute-security/main amd64 Packages [779 kB]
Get:5 http://archive.ubuntu.com/ubuntu resolute-backports InRelease [137 kB]
Get:6 http://security.ubuntu.com/ubuntu resolute-security/main Translation-en [170 kB]
Get:7 http://security.ubuntu.com/ubuntu resolute-security/main amd64 Components [46.7 kB]
Get:8 http://security.ubuntu.com/ubuntu resolute-security/universe amd64 Packages [250 kB]
Get:9 http://security.ubuntu.com/ubuntu resolute-security/universe Translation-en [83.9 kB]
Get:10 http://security.ubuntu.com/ubuntu resolute-security/universe amd64 Components [62.7 kB]
Get:11 http://security.ubuntu.com/ubuntu resolute-security/restricted amd64 Packages [643 kB]
Get:12 http://archive.ubuntu.com/ubuntu resolute-updates/main amd64 Packages [960 kB]
Get:13 http://security.ubuntu.com/ubuntu resolute-security/restricted Translation-en [134 kB]
Get:14 http://security.ubuntu.com/ubuntu resolute-security/multiverse amd64 Packages [28.6 kB]
Get:15 http://security.ubuntu.com/ubuntu resolute-security/multiverse Translation-en [4024 B]
Get:16 http://archive.ubuntu.com/ubuntu resolute-updates/main Translation-en [213 kB]
Get:17 http://archive.ubuntu.com/ubuntu resolute-updates/main amd64 Components [110 kB]
Get:18 http://archive.ubuntu.com/ubuntu resolute-updates/universe amd64 Packages [439 kB]
Get:19 http://archive.ubuntu.com/ubuntu resolute-updates/universe Translation-en [142 kB]
Get:20 http://archive.ubuntu.com/ubuntu resolute-updates/universe amd64 Components [208 kB]
Get:21 http://archive.ubuntu.com/ubuntu resolute-updates/restricted amd64 Packages [689 kB]
Get:22 http://archive.ubuntu.com/ubuntu resolute-updates/restricted Translation-en [142 kB]
Get:23 http://archive.ubuntu.com/ubuntu resolute-updates/multiverse amd64 Packages [29.6 kB]
Get:24 http://archive.ubuntu.com/ubuntu resolute-updates/multiverse Translation-en [4468 B]
Get:25 http://archive.ubuntu.com/ubuntu resolute-backports/universe amd64 Components [1056 B]
Fetched 5549 kB in 11s (526 kB/s)
74 packages can be upgraded. Run 'apt list --upgradable' to see them.
Installing:
  apache2

Installing dependencies:
  apache2-bin  apache2-data  apache2-utils  libapr1t64  libaprutil1-dbd-sqlite3  libaprutil1-ldap  libaprutil1t64  liblua5.4-0  ssl-cert

Suggested packages:
  apache2-doc  apache2-suexec-pristine  | apache2-suexec-custom  ufw  www-browser

Summary:
  Upgrading: 0, Installing: 10, Removing: 0, Not Upgrading: 74
  Download size: 2122 kB
  Space needed: 8221 kB / 1024 GB available

Get:1 http://archive.ubuntu.com/ubuntu resolute/main amd64 libapr1t64 amd64 1.7.6-3 [109 kB]
Get:2 http://archive.ubuntu.com/ubuntu resolute-updates/main amd64 libaprutil1t64 amd64 1.6.3-3ubuntu3.1 [93.3 kB]
Get:3 http://archive.ubuntu.com/ubuntu resolute-updates/main amd64 libaprutil1-dbd-sqlite3 amd64 1.6.3-3ubuntu3.1 [11.4 kB]
Get:4 http://archive.ubuntu.com/ubuntu resolute-updates/main amd64 libaprutil1-ldap amd64 1.6.3-3ubuntu3.1 [9228 B]
Get:5 http://archive.ubuntu.com/ubuntu resolute/main amd64 liblua5.4-0 amd64 5.4.8-1build1 [163 kB]
Get:6 http://archive.ubuntu.com/ubuntu resolute-updates/main amd64 apache2-bin amd64 2.4.66-2ubuntu2.9 [1356 kB]
Get:7 http://archive.ubuntu.com/ubuntu resolute-updates/main amd64 apache2-data all 2.4.66-2ubuntu2.9 [163 kB]
Get:8 http://archive.ubuntu.com/ubuntu resolute-updates/main amd64 apache2-utils amd64 2.4.66-2ubuntu2.9 [95.9 kB]
Get:9 http://archive.ubuntu.com/ubuntu resolute-updates/main amd64 apache2 amd64 2.4.66-2ubuntu2.9 [102 kB]
Get:10 http://archive.ubuntu.com/ubuntu resolute/main amd64 ssl-cert all 1.1.3ubuntu2 [18.8 kB]
Fetched 2122 kB in 4s (572 kB/s)
Preconfiguring packages ...
Selecting previously unselected package libapr1t64:amd64.
(Reading database ... 36808 files and directories currently installed.)
Preparing to unpack .../0-libapr1t64_1.7.6-3_amd64.deb ...
Unpacking libapr1t64:amd64 (1.7.6-3) ...
Selecting previously unselected package libaprutil1t64:amd64.
Preparing to unpack .../1-libaprutil1t64_1.6.3-3ubuntu3.1_amd64.deb ...
Unpacking libaprutil1t64:amd64 (1.6.3-3ubuntu3.1) ...
Selecting previously unselected package libaprutil1-dbd-sqlite3:amd64.
Preparing to unpack .../2-libaprutil1-dbd-sqlite3_1.6.3-3ubuntu3.1_amd64.deb ...
Unpacking libaprutil1-dbd-sqlite3:amd64 (1.6.3-3ubuntu3.1) ...
Selecting previously unselected package libaprutil1-ldap:amd64.
Preparing to unpack .../3-libaprutil1-ldap_1.6.3-3ubuntu3.1_amd64.deb ...
Unpacking libaprutil1-ldap:amd64 (1.6.3-3ubuntu3.1) ...
Selecting previously unselected package liblua5.4-0:amd64.
Preparing to unpack .../4-liblua5.4-0_5.4.8-1build1_amd64.deb ...
Unpacking liblua5.4-0:amd64 (5.4.8-1build1) ...
Selecting previously unselected package apache2-bin.
Preparing to unpack .../5-apache2-bin_2.4.66-2ubuntu2.9_amd64.deb ...
Unpacking apache2-bin (2.4.66-2ubuntu2.9) ...
Selecting previously unselected package apache2-data.
Preparing to unpack .../6-apache2-data_2.4.66-2ubuntu2.9_all.deb ...
Unpacking apache2-data (2.4.66-2ubuntu2.9) ...
Selecting previously unselected package apache2-utils.
Preparing to unpack .../7-apache2-utils_2.4.66-2ubuntu2.9_amd64.deb ...
Unpacking apache2-utils (2.4.66-2ubuntu2.9) ...
Selecting previously unselected package apache2.
Preparing to unpack .../8-apache2_2.4.66-2ubuntu2.9_amd64.deb ...
Unpacking apache2 (2.4.66-2ubuntu2.9) ...
Selecting previously unselected package ssl-cert.
Preparing to unpack .../9-ssl-cert_1.1.3ubuntu2_all.deb ...
Unpacking ssl-cert (1.1.3ubuntu2) ...
Setting up ssl-cert (1.1.3ubuntu2) ...
Created symlink '/etc/systemd/system/multi-user.target.wants/ssl-cert.service' → '/usr/lib/systemd/system/ssl-cert.service'.
Setting up libapr1t64:amd64 (1.7.6-3) ...
Setting up liblua5.4-0:amd64 (5.4.8-1build1) ...
Setting up apache2-data (2.4.66-2ubuntu2.9) ...
Setting up libaprutil1t64:amd64 (1.6.3-3ubuntu3.1) ...
Setting up libaprutil1-ldap:amd64 (1.6.3-3ubuntu3.1) ...
Setting up libaprutil1-dbd-sqlite3:amd64 (1.6.3-3ubuntu3.1) ...
Setting up apache2-utils (2.4.66-2ubuntu2.9) ...
Setting up apache2-bin (2.4.66-2ubuntu2.9) ...
Setting up apache2 (2.4.66-2ubuntu2.9) ...
Enabling module mpm_event.
Enabling module authz_core.
Enabling module authz_host.
Enabling module authn_core.
Enabling module auth_basic.
Enabling module access_compat.
Enabling module authn_file.
Enabling module authz_user.
Enabling module alias.
Enabling module dir.
Enabling module autoindex.
Enabling module env.
Enabling module mime.
Enabling module negotiation.
Enabling module setenvif.
Enabling module filter.
Enabling module deflate.
Enabling module status.
Enabling module reqtimeout.
Enabling conf charset.
Enabling conf localized-error-pages.
Enabling conf other-vhosts-access-log.
Enabling conf security.
Enabling conf serve-cgi-bin.
Enabling site 000-default.
Created symlink '/etc/systemd/system/multi-user.target.wants/apache2.service' → '/usr/lib/systemd/system/apache2.service'.
Could not execute systemctl:  at /usr/bin/deb-systemd-invoke line 148.
Created symlink '/etc/systemd/system/multi-user.target.wants/apache-htcacheclean.service' → '/usr/lib/systemd/system/apache-htcacheclean.service'.
Processing triggers for man-db (2.13.1-1build1) ...
Processing triggers for libc-bin (2.43-2ubuntu2.7) ...
sharjeel@SharjeelIqbal:/mnt/c/WINDOWS/system32/Devops-Assignment-1$ sudo systemctl start apache2
sharjeel@SharjeelIqbal:/mnt/c/WINDOWS/system32/Devops-Assignment-1$ sudo systemctl status apache2
● apache2.service - The Apache HTTP Server
     Loaded: loaded (/usr/lib/systemd/system/apache2.service; enabled; preset: enabled)
     Active: active (running) since Sun 2026-12-06 17:29:07 PKT; 8s ago
 Invocation: 8c135e8fb53b41ceabdc8dc2cdcbf216
       Docs: https://httpd.apache.org/docs/2.4/
   Main PID: 5542 (apache2)
     Status: "Processing requests..."
      Tasks: 55 (limit: 4618)
     Memory: 8.5M (peak: 8.5M)
        CPU: 140ms
     CGroup: /system.slice/apache2.service
             ├─5542 /usr/sbin/apache2 -k start -DFOREGROUND
             ├─5545 /usr/sbin/apache2 -k start -DFOREGROUND
             └─5546 /usr/sbin/apache2 -k start -DFOREGROUND

Dec 06 17:29:07 SharjeelIqbal systemd[1]: Starting apache2.service - The Apache HTTP Server...
Dec 06 17:29:07 SharjeelIqbal systemd[1]: Started apache2.service - The Apache HTTP Server.
sharjeel@SharjeelIqbal:/mnt/c/WINDOWS/system32/Devops-Assignment-1$ sudo systemctl stop apache2
sharjeel@SharjeelIqbal:/mnt/c/WINDOWS/system32/Devops-Assignment-1$ sudo systemctl status apache2
○ apache2.service - The Apache HTTP Server
     Loaded: loaded (/usr/lib/systemd/system/apache2.service; enabled; preset: enabled)
     Active: inactive (dead) since Sun 2026-12-06 17:29:54 PKT; 10s ago
   Duration: 46.627s
 Invocation: 8c135e8fb53b41ceabdc8dc2cdcbf216
       Docs: https://httpd.apache.org/docs/2.4/
    Process: 5542 ExecStart=/usr/sbin/apachectl start (code=exited, status=0/SUCCESS)
    Process: 5629 ExecStop=/usr/sbin/apachectl graceful-stop (code=exited, status=0/SUCCESS)
   Main PID: 5542 (code=exited, status=0/SUCCESS)
     Status: "Total requests: 0; Idle/Busy workers 100/0;Requests/sec: 0; Bytes served/sec:   0 B/sec"
   Mem peak: 10.8M
        CPU: 241ms

Dec 06 17:29:07 SharjeelIqbal systemd[1]: Starting apache2.service - The Apache HTTP Server...
Dec 06 17:29:07 SharjeelIqbal systemd[1]: Started apache2.service - The Apache HTTP Server.
Dec 06 17:29:54 SharjeelIqbal systemd[1]: Stopping apache2.service - The Apache HTTP Server...
Dec 06 17:29:54 SharjeelIqbal systemd[1]: apache2.service: Deactivated successfully.
Dec 06 17:29:54 SharjeelIqbal systemd[1]: Stopped apache2.service - The Apache HTTP Server.
sharjeel@SharjeelIqbal:/mnt/c/WINDOWS/system32/Devops-Assignment-1$ sudo systemctl enable apache2
Synchronizing state of apache2.service with SysV service script with /usr/lib/systemd/systemd-sysv-install.
Executing: /usr/lib/systemd/systemd-sysv-install enable apache2
sharjeel@SharjeelIqbal:/mnt/c/WINDOWS/system32/Devops-Assignment-1$ sudo systemctl is-enable apache2
Unknown command verb 'is-enable', did you mean 'is-enabled'?
sharjeel@SharjeelIqbal:/mnt/c/WINDOWS/system32/Devops-Assignment-1$ sudo systemctl is-enabled apache2
enabled
sharjeel@SharjeelIqbal:/mnt/c/WINDOWS/system32/Devops-Assignment-1$ sudo journalctl -u apache2 --since today
Dec 06 17:23:33 SharjeelIqbal systemd[1]: Starting apache2.service - The Apache HTTP Server...
Dec 06 17:23:33 SharjeelIqbal apachectl[5048]: (98)Address already in use: AH00072: make_sock: could not bind to address [::]:80
Dec 06 17:23:33 SharjeelIqbal apachectl[5048]: (98)Address already in use: AH00072: make_sock: could not bind to address 0.0.0.0:80
Dec 06 17:23:33 SharjeelIqbal apachectl[5048]: no listening sockets available, shutting down
Dec 06 17:23:33 SharjeelIqbal apachectl[5048]: AH00015: Unable to open logs
Dec 06 17:23:33 SharjeelIqbal systemd[1]: apache2.service: Main process exited, code=exited, status=1/FAILURE
Dec 06 17:23:33 SharjeelIqbal systemd[1]: apache2.service: Failed with result 'exit-code'.
Dec 06 17:23:33 SharjeelIqbal systemd[1]: Failed to start apache2.service - The Apache HTTP Server.
Dec 06 17:25:14 SharjeelIqbal systemd[1]: Starting apache2.service - The Apache HTTP Server...
Dec 06 17:25:15 SharjeelIqbal apachectl[5308]: (98)Address already in use: AH00072: make_sock: could not bind to address [::]:80
Dec 06 17:25:15 SharjeelIqbal apachectl[5308]: (98)Address already in use: AH00072: make_sock: could not bind to address 0.0.0.0:80
Dec 06 17:25:15 SharjeelIqbal apachectl[5308]: no listening sockets available, shutting down
Dec 06 17:25:15 SharjeelIqbal apachectl[5308]: AH00015: Unable to open logs
Dec 06 17:25:15 SharjeelIqbal systemd[1]: apache2.service: Main process exited, code=exited, status=1/FAILURE
Dec 06 17:25:15 SharjeelIqbal systemd[1]: apache2.service: Failed with result 'exit-code'.
Dec 06 17:25:15 SharjeelIqbal systemd[1]: Failed to start apache2.service - The Apache HTTP Server.
Dec 06 17:29:07 SharjeelIqbal systemd[1]: Starting apache2.service - The Apache HTTP Server...
Dec 06 17:29:07 SharjeelIqbal systemd[1]: Started apache2.service - The Apache HTTP Server.
Dec 06 17:29:54 SharjeelIqbal systemd[1]: Stopping apache2.service - The Apache HTTP Server...
Dec 06 17:29:54 SharjeelIqbal systemd[1]: apache2.service: Deactivated successfully.
Dec 06 17:29:54 SharjeelIqbal systemd[1]: Stopped apache2.service - The Apache HTTP Server.
```

![Part 5 Task 1](screenshots/p5t1.png)

Explanation:
`systemctl start` launches a service immediately for the current session, but it does not survive a system reboot. `systemctl enable` configures the service to start automatically at system boot, without starting it immediately.

## Part 5, Task 2

Commands:
```bash
export APP_ENV=staging
echo $APP_ENV
printenv APP_ENV
```

Output (Original Terminal vs New Terminal):
```text
sharjeel@SharjeelIqbal:/mnt/c/WINDOWS/system32/Devops-Assignment-1$ export APP_ENV=staging
sharjeel@SharjeelIqbal:/mnt/c/WINDOWS/system32/Devops-Assignment-1$ echo $APP_ENV
staging
sharjeel@SharjeelIqbal:/mnt/c/WINDOWS/system32/Devops-Assignment-1$ printenv APP_ENV
staging
```

![Part 5 Task 2](screenshots/p5t2.png)

Explanation:
In the new terminal, `echo $APP_ENV` returned nothing (empty output) because `export` only sets the variable for the current shell session and its child processes. To make an environment variable permanent across all future terminal sessions, I would add `export APP_ENV=staging` to `~/.bashrc`.

## Part 5, Task 3

Commands:
```bash
hostname -I
ssh-keygen -t ed25519
ssh-copy-id partner_user@PARTNER_IP
ssh partner_user@PARTNER_IP
echo "Hello from Sharjeel" > hello-from-sharjeel.txt
scp hello-from-sharjeel.txt partner_user@PARTNER_IP:~/
ssh partner_user@PARTNER_IP "cat ~/.ssh/authorized_keys"
```

Output:
```text
sharjeel@SharjeelIqbal:/mnt/c/WINDOWS/system32/Devops-Assignment-1$ hostname -I
172.24.178.213
sharjeel@SharjeelIqbal:/mnt/c/WINDOWS/system32/Devops-Assignment-1$ ssh-keygen -t ed25519
Generating public/private ed25519 key pair.
Enter file in which to save the key (/home/sharjeel/.ssh/id_ed25519):
/home/sharjeel/.ssh/id_ed25519 already exists.
Overwrite (y/n)? y
Enter passphrase for "/home/sharjeel/.ssh/id_ed25519" (empty for no passphrase):
Enter same passphrase again:
Your identification has been saved in /home/sharjeel/.ssh/id_ed25519
Your public key has been saved in /home/sharjeel/.ssh/id_ed25519.pub
The key fingerprint is:
SHA256:1hHXTrQmLuTonaYkh53S0k30DzAJlwgWnV7pKjUaEh8 sharjeel@SharjeelIqbal
The key's randomart image is:
+--[ED25519 256]--+
|      ++.ooo.o.  |
|    ..E +o++  o. |
|     o o oB .oo  |
|    . o +*.* o.  |
|     . +So= +    |
|      oB.= o o   |
|      =.O =   .  |
|       * o       |
|        .        |
+----[SHA256]-----+
sharjeel@SharjeelIqbal:/mnt/c/WINDOWS/system32/Devops-Assignment-1$ ssh-copy-id partner_user@localhost
/usr/bin/ssh-copy-id: INFO: Source of key(s) to be installed: "/home/sharjeel/.ssh/id_ed25519.pub"
The authenticity of host 'localhost (127.0.0.1)' can't be established.
ED25519 key fingerprint is: SHA256:O63Jx6Y1ca9cfRJXdFFhlx6j7yjTka+V5LS6BW4aIjg
This key is not known by any other names.
Are you sure you want to continue connecting (yes/no/[fingerprint])? yes
/usr/bin/ssh-copy-id: INFO: attempting to log in with the new key(s), to filter out any that are already installed
/usr/bin/ssh-copy-id: INFO: 1 key(s) remain to be installed -- if you are prompted now it is to install the new keys
partner_user@localhost's password:
Permission denied, please try again.
partner_user@localhost's password:
Permission denied, please try again.
partner_user@localhost's password:
sharjeel@SharjeelIqbal:/mnt/c/WINDOWS/system32/Devops-Assignment-1$ ssh-copy-id sharjeel@localhost
/usr/bin/ssh-copy-id: INFO: Source of key(s) to be installed: "/home/sharjeel/.ssh/id_ed25519.pub"
/usr/bin/ssh-copy-id: INFO: attempting to log in with the new key(s), to filter out any that are already installed
/usr/bin/ssh-copy-id: INFO: 1 key(s) remain to be installed -- if you are prompted now it is to install the new keys
sharjeel@localhost's password:

Number of key(s) added: 1

Now try logging into the machine, with: "ssh 'sharjeel@localhost'"
and check to make sure that only the key(s) you wanted were added.

sharjeel@SharjeelIqbal:/mnt/c/WINDOWS/system32/Devops-Assignment-1$ scp hello-from-sharjeel.txt sharjeel@localhost:~/
hello-from-sharjeel.txt                                                                                                               100%   20     5.4KB/s   00:00
sharjeel@SharjeelIqbal:/mnt/c/WINDOWS/system32/Devops-Assignment-1$ ssh partner_sharjeel@localhost "cat ~/.ssh/authorized_keys"
partner_sharjeel@localhost's password:
Permission denied, please try again.
partner_sharjeel@localhost's password:

sharjeel@SharjeelIqbal:/mnt/c/WINDOWS/system32/Devops-Assignment-1$ ssh sharjeel@localhost "cat ~/.ssh/authorized_keys"
ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIGfr/9Kl9Z4TrNwgLh3hq9uPNCrkQWvjsz8v4qNjsmiF sharjeel@SharjeelIqbal
```

![Part 5 Task 3](screenshots/p5t3.png)

Explanation:
*(Note: If you used localhost, add: "I used `ssh localhost` on my own machine because a partner's machine was not reachable.")*
The **private key** (`~/.ssh/id_ed25519`) must always stay private and never be shared. If someone obtains your private key, they can impersonate you and gain unauthorized password-less access to every server or account where your corresponding public key is installed.

# Part 6: Bash scripting and cron

## Part 6, Task 1

Script (`scripts/sys_report.sh`):
```bash
#!/bin/bash
HOST=$(hostname)
TODAY=$(date +%Y-%m-%d)

echo "Hostname: $HOST"
echo "Date: $TODAY"
echo "Current User: $(whoami)"
echo "Disk Usage of /:"
df -h /
```

Commands:
```bash
chmod +x scripts/sys_report.sh
./scripts/sys_report.sh
```

Output:
```text
sharjeel@SharjeelIqbal:/mnt/c/WINDOWS/system32/Devops-Assignment-1$ ./scripts/sys_report.sh
Hostname: SharjeelIqbal
Date: 2026-12-06
Current User: sharjeel
Disk Usage of /:
Filesystem      Size  Used Avail Use% Mounted on
/dev/sdd       1007G  1.7G  955G   1% /
```

## Part 6, Task 2

Script (`scripts/backup_linux.sh`):
```bash
#!/bin/bash
SOURCE="$HOME/assignment/linux"
BACKUP_DIR="$HOME/assignment/backups"
TIMESTAMP=$(date +%Y-%m-%d-%H%M)

if [ ! -d "$SOURCE" ]; then
  echo "Error: Source folder $SOURCE does not exist."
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
mv ~/assignment/linux ~/assignment/linux_temp
./scripts/backup_linux.sh
echo $?
mv ~/assignment/linux_temp ~/assignment/linux
```

Output:
```text
sharjeel@SharjeelIqbal:/mnt/c/WINDOWS/system32/Devops-Assignment-1$ chmod +x scripts/backup_linux.sh
sharjeel@SharjeelIqbal:/mnt/c/WINDOWS/system32/Devops-Assignment-1$ ./scripts/backup_linux.sh
Backup created: /home/sharjeel/assignment/backups/linux-2026-12-06-1809.tar.gz
sharjeel@SharjeelIqbal:/mnt/c/WINDOWS/system32/Devops-Assignment-1$ echo $
$
sharjeel@SharjeelIqbal:/mnt/c/WINDOWS/system32/Devops-Assignment-1$ echo $?
0
sharjeel@SharjeelIqbal:/mnt/c/WINDOWS/system32/Devops-Assignment-1$ tar -tzf ~/assignment/backups/linux-*.tar.gz
linux/
linux/server.log
linux/report.txt
linux/data/
linux/data/reports/
linux/data/archive/
linux/run.sh
sharjeel@SharjeelIqbal:/mnt/c/WINDOWS/system32/Devops-Assignment-1$ mv ~/assignment/linux ~/assignment/linux_temp
sharjeel@SharjeelIqbal:/mnt/c/WINDOWS/system32/Devops-Assignment-1$ ./scripts/backup_linux.sh
Error: Source folder /home/sharjeel/assignment/linux does not exist.
sharjeel@SharjeelIqbal:/mnt/c/WINDOWS/system32/Devops-Assignment-1$ echo $?
1
sharjeel@SharjeelIqbal:/mnt/c/WINDOWS/system32/Devops-Assignment-1$ mv ~/assignment/linux_temp ~/assignment/linux
```

## Part 6, Task 3

Script (`scripts/site_check.sh`):
```bash
#!/bin/bash
CODE=$(curl -s -o /dev/null -w "%{http_code}" http://localhost)

if [ "$CODE" -eq 200 ]; then
  echo "OK"
else
  echo "FAIL ($CODE)"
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

Output:
```text
sharjeel@SharjeelIqbal:/mnt/c/WINDOWS/system32/Devops-Assignment-1$ chmod +x scripts/site_check.sh
sharjeel@SharjeelIqbal:/mnt/c/WINDOWS/system32/Devops-Assignment-1$ ./scripts/site_check.sh
FAIL (000)
sharjeel@SharjeelIqbal:/mnt/c/WINDOWS/system32/Devops-Assignment-1$ sudo systemctl start apache2
[sudo: authenticate] Password:
sharjeel@SharjeelIqbal:/mnt/c/WINDOWS/system32/Devops-Assignment-1$ ./scripts/site_check.sh
OK
sharjeel@SharjeelIqbal:/mnt/c/WINDOWS/system32/Devops-Assignment-1$ echo $?
0
sharjeel@SharjeelIqbal:/mnt/c/WINDOWS/system32/Devops-Assignment-1$ sudo systemctl stop apache2
sharjeel@SharjeelIqbal:/mnt/c/WINDOWS/system32/Devops-Assignment-1$ ./scripts/site_check.sh
FAIL (000)
sharjeel@SharjeelIqbal:/mnt/c/WINDOWS/system32/Devops-Assignment-1$ echo $?
1
sharjeel@SharjeelIqbal:/mnt/c/WINDOWS/system32/Devops-Assignment-1$ sudo systemctl start apache2
```

## Part 6, Task 4

Commands:
```bash
crontab -l
tail -n 10 ~/assignment/cron.log
```

Output (`crontab -l`):
```text
sharjeel@SharjeelIqbal:/mnt/c/WINDOWS/system32/Devops-Assignment-1$ crontab -l
# Edit this file to introduce tasks to be run by cron.
#
# Each task to run has to be defined through a single line
# indicating with different fields when the task will be run# and what command to run for the task
#
# To define the time you can provide concrete values for
# minute (m), hour (h), day of month (dom), month (mon),
# and day of week (dow) or use '*' in these fields (for 'any').
#
# Notice that tasks will be started based on the cron's system
# daemon's notion of time and timezones.
#
# Output of the crontab jobs (including errors) is sent through
# email to the user the crontab file belongs to (unless redirected).
#
# For example, you can run a backup of all your user accounts
# at 5 a.m every week with:
# 0 5 * * 1 tar -zcf /var/backups/home.tgz /home/
#
# For more information see the manual pages of crontab(5) and cron(8)
#
# m h  dom mon dow   command
*/2 * * * * /home/sharjeel/devops-assignment-1/scripts/site_check.sh >> /home/sharjeel/assignment/cron.log 2>&1
```

Output (`cron.log`):
```text
sharjeel@SharjeelIqbal:/mnt/c/WINDOWS/system32/Devops-Assignment-1$ tail -n 10 ~/assignment/cron.log
/bin/sh: 1: /home/sharjeel/devops-assignment-1/scripts/site_check.sh: found
```

Crontab time fields:
* **(a) Every day at 14:30:** `30 14 * * *`
* **(b) Every Monday to Friday at 06:00:** `0 6 * * 1-5`