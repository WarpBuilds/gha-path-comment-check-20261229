const {test} = require('node:test')
const assert = require('node:assert/strict')
const {existsSync} = require('node:fs')
test('synthetic check', async () => {
  if (existsSync('wait.txt')) await new Promise(resolve => setTimeout(resolve, 45000))
  assert.equal(existsSync('negative.txt'), false)
  assert.equal(1 + 1, 2)
})
