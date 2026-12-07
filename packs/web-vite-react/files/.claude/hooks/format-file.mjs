// PostToolUse hook: format the file Claude just edited with Prettier.
// Never blocks Claude: any failure (Prettier missing, unsupported file) is ignored.
import { execFileSync } from 'node:child_process';

const FORMATTABLE = /\.(ts|tsx|js|jsx|mjs|cjs|json|css|md|html|ya?ml)$/i;

let input = '';
process.stdin.setEncoding('utf8');
process.stdin.on('data', (chunk) => (input += chunk));
process.stdin.on('end', () => {
  try {
    const filePath = JSON.parse(input)?.tool_input?.file_path;
    if (typeof filePath !== 'string' || !FORMATTABLE.test(filePath)) return;
    execFileSync('npx', ['--no-install', 'prettier', '--write', '--log-level', 'silent', filePath], {
      stdio: 'ignore',
      timeout: 20000,
    });
  } catch {
    // Formatting is best-effort; CI's format:check is the real gate.
  }
});
