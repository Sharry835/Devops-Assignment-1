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