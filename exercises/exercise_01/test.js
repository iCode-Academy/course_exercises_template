const assert = require('node:assert/strict');
const count = require('./answer.js');
for (const [scores, expected] of [
  [[], 0], [[59], 0], [[60], 1], [[59, 60, 61], 2], [[60, 60, 59], 2]
]) {
  assert.equal(count([...scores]), expected, 'Check scores ' + JSON.stringify(scores));
  console.log('Passed', scores);
}
