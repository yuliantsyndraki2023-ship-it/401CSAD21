'use strict';

const fs = require('node:fs');
const path = require('node:path');

const outputPath = path.join(__dirname, '..', 'dist', 'hello.cjs');
const bundle = `#!/usr/bin/env node
'use strict';

function greet() {
  return 'Hello World';
}

console.log(greet());
`;

fs.mkdirSync(path.dirname(outputPath), { recursive: true });
fs.writeFileSync(outputPath, bundle, { mode: 0o755 });
