// Regenerates proofs/Pelers/{Types,Funs}.lean from src/kernel with Charon and Aeneas.
// Needs `charon` and `aeneas` on PATH at the versions pinned in proofs/README.md.
import { execFileSync } from "node:child_process";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";

const root = join(dirname(fileURLToPath(import.meta.url)), "..");
const llbc = "target/charon/pelers.llbc";

const run = (command: string, args: string[]) =>
  execFileSync(command, args, {
    cwd: root,
    stdio: "inherit",
    env: { ...process.env, CARGO_TARGET_DIR: "target/charon" },
  });

run("charon", [
  "cargo",
  "--preset=aeneas",
  "--start-from",
  "crate::kernel",
  "--dest-file",
  llbc,
  "--",
  "--lib",
]);
run("aeneas", [
  "-backend",
  "lean",
  "-split-files",
  "-dest",
  "proofs/Pelers",
  llbc,
]);
