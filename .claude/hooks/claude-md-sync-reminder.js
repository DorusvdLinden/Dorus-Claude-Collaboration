// PostToolUse hook: remind to re-sync ~/.claude after this repo's
// global/CLAUDE.md, guides/, hooks/ or git/attributes change, per "Sync with ~/.claude" in
// this repo's CLAUDE.md.
let input = "";
process.stdin.on("data", (chunk) => (input += chunk));
process.stdin.on("end", () => {
  let filePath = "";
  try {
    const data = JSON.parse(input);
    filePath = (data.tool_input && data.tool_input.file_path) ||
      (data.tool_response && data.tool_response.filePath) || "";
  } catch {
    return;
  }
  const normalized = filePath.replace(/\\/g, "/");
  const m = normalized.match(/Dorus-Claude-Collaboration\/(global\/CLAUDE\.md|guides\/[^/]+|hooks\/[^/]+|git\/attributes)$/);
  if (m) {
    console.log(JSON.stringify({
      systemMessage: `${m[1]} changed here - ask whether to copy it to ~/.claude to keep the deployed copy in sync.`,
    }));
  }
});
