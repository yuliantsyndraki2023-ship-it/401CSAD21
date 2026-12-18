'use strict';

const { add } = require('../src/calc');

describe('add', () => {
  test('BasicAddition', () => {
    expect(add(2, 3)).toBe(5);
  });
});
