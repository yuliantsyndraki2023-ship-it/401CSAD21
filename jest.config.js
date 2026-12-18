'use strict';

module.exports = {
  testMatch: ['**/*.spec.js'],
  collectCoverageFrom: ['src/calc.js', 'src/greeting.js'],
  coverageThreshold: {
    global: {
      lines: 100,
    },
  },
};
