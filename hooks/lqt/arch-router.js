#!/usr/bin/env node
// LQT Architecture Router Hook — UserPromptSubmit
// Detects architecture-related keywords and injects arch:copilot skill context.
// Fires alongside CCG hooks on every user prompt.

'use strict';

try {
  const fs = require('fs');
  const path = require('path');

  // Read hook input (contains user's message)
  let inputData = '';
  if (!process.stdin.isTTY) {
    inputData = fs.readFileSync(0, 'utf-8');
  }

  // Extract user message from hook input
  let userMessage = '';
  try {
    const parsed = JSON.parse(inputData);
    userMessage = parsed.message || parsed.content || parsed.prompt || '';
    if (typeof userMessage === 'object') userMessage = JSON.stringify(userMessage);
  } catch {
    userMessage = inputData;
  }

  if (!userMessage || userMessage.length < 5) process.exit(0);

  const msgLower = userMessage.toLowerCase();

  // Architecture keyword routing table
  const ROUTES = [
    {
      keywords: ['系统设计', 'system design', '架构设计', '设计架构', '技术方案', '架构评审', '读图'],
      skill: 'arch/SKILL.md',
      name: 'Architecture Copilot'
    },
    {
      keywords: ['新项目', '新服务', '新系统', '从零开始', '新建项目', '做一个', '我想做', '帮我设计'],
      skill: 'arch/SKILL.md',
      name: 'Architecture Copilot'
    }
  ];

  // Find matching skills
  const matched = ROUTES.filter(route =>
    route.keywords.some(kw => msgLower.includes(kw))
  );

  if (matched.length === 0) process.exit(0);

  const homeDir = process.env.HOME || process.env.USERPROFILE || '';
  const skillsBase = path.join(homeDir, '.claude', 'skills');

  const injections = [];
  for (const match of matched.slice(0, 1)) { // Only inject first match
    const skillPath = path.join(skillsBase, match.skill);
    if (!fs.existsSync(skillPath)) continue;

    try {
      const content = fs.readFileSync(skillPath, 'utf-8');
      const lines = content.split('\n');
      const excerpt = lines.slice(0, 120).join('\n');
      injections.push(`## ${match.name} (auto-injected)\n${excerpt}${lines.length > 120 ? '\n...(truncated, full: ' + match.skill + ')' : ''}`);
    } catch { /* silent */ }
  }

  if (injections.length === 0) process.exit(0);

  const context = `<lqt-domain-knowledge>\n${injections.join('\n\n---\n\n')}\n</lqt-domain-knowledge>`;

  // Output hook result
  const result = {
    hookType: 'UserPromptSubmit',
    context: context
  };
  process.stdout.write(JSON.stringify(result));
} catch {
  process.exit(0);
}
