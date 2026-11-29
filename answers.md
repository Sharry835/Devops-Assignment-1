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