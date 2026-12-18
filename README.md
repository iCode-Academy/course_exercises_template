# course_exercises_template
iCode Academy course exercises · Generate one repository per cohort, then fork for student work

## Teachers · once per cohort

1. [Generate a public repository](https://github.com/iCode-Academy/course_exercises_template/generate)
   under iCode-Academy. Use track, optional cohort, year and season, e.g.
   `fullstack_nippon_2026_fall`, `fullstack_malaysia_2025_spring` or `frontend_2025_spring`.
2. Clone the new repository. From its root, run
   `bash tools/protect.sh fullstack_nippon_2026_fall` with the actual name.
   GitHub copies files only. Verify the main rule requires PRs and the
   **Exercise tests** check, with zero approvals. Keep write access staff-only.
3. Share the cohort URL in Buzz. Students fork that cohort once. Review the
   diff in Buzz and the checks in GitHub. Verify only the expected student
   file changed. Merge after tests pass. No separate review approval is needed.
   GitHub may ask a maintainer to approve a first-time contributor's workflow
   run. Inspect the workflow diff before allowing it.
4. Keep grades in the LMS. The repo, profiles, commits and feedback are
   public. Offer a private alternative before collecting submissions.

## Students · exercise_01

Fork your class repository. Clone your fork to `~/Desktop/student_exercises`.
Sync your fork before each exercise and create a fresh branch from main.
Create `students/YOUR_GITHUB_LOGIN/exercise_01/answer.js` using your exact
GitHub username. Count scores greater than or equal to 60, including repeats.

```js
module.exports = function countPasses(scores) {
  // Return a number. For [59, 60, 61] the result is 2.
};
```

Commit only that file. Push the branch to your fork and open a PR to your
class repository's main. Open **Checks → Exercise tests**. On failure,
fix the answer and push to the same branch. Share the PR link in Buzz.

## Test policy

The class repository runs CI on pull requests from public forks. No deployment
or secrets are needed. The starter supports one JavaScript exercise. To add
another, add its public test file and extend the allowed paths and test
selection in [the checker](tools/check.py) through a staff PR first.
The checker reads the proposed answer from the merge commit, runs it in
a disposable container and uses the base branch's [tests](exercises/exercise_01/test.js).
Public tests are feedback, not proof of authorship. Teachers must inspect
changes to workflows and tests before merging. Keep the workflow job name
in sync with the required check. See [GitHub branch protection](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-protected-branches/about-protected-branches).
