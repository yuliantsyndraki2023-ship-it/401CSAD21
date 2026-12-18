'use strict';

const { greet } = require('../src/greeting');

describe('greet', () => {
  test('returns the greeting', () => {
    expect(greet()).toBe('Hello World');
  });
});
