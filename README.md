# SuJin AI (素槿) Quickstart

Minimal examples for calling GPT and Claude through [SuJin AI](https://sujinai.com/en/), a pay-as-you-go API gateway compatible with the OpenAI and Anthropic SDKs, Claude Code, and Cursor.

- English docs: [https://sujinai.com/en/](https://sujinai.com/en/) · [Guides](https://sujinai.com/en/guides/)
- 简体中文文档: [https://sujinai.com/zh/](https://sujinai.com/zh/) · [指南](https://sujinai.com/zh/guides/)
- Organization profile: [github.com/SuJinAI](https://github.com/SuJinAI)

Replace `YOUR_SUJINAI_API_KEY` with the API key you create in the [SuJin AI console](https://sujinai.com/en/).

## Base URLs

These addresses are taken from the official docs. Using the wrong one is the most common setup mistake.

| Client / SDK | Base URL | Notes |
| --- | --- | --- |
| OpenAI SDK, Cursor, cURL (`/chat/completions`) | `https://sujinai.com/v1` | OpenAI-compatible |
| Anthropic SDK, Claude Code | `https://sujinai.com` | Do **not** append `/v1` |

## Example model IDs

From the homepage and guides:

- GPT: `gpt-6.2-sol`
- Claude: `claude-sonnet-5-5`

The catalog is GPT and Claude only. See the [English site](https://sujinai.com/en/) or [简体中文站点](https://sujinai.com/zh/) for the current list.

## Claude Code

Official guide: [English](https://sujinai.com/en/claude-code/) · [简体中文](https://sujinai.com/zh/claude-code/)

Set the base URL and your SuJin AI key in the same terminal, then start Claude Code. Use either `ANTHROPIC_API_KEY` or `ANTHROPIC_AUTH_TOKEN` — one is enough, and the value is the same key. Do not use `https://sujinai.com/v1` here.

```bash
export ANTHROPIC_BASE_URL="https://sujinai.com"
export ANTHROPIC_API_KEY="YOUR_SUJINAI_API_KEY"
claude
```

Equivalent alternative:

```bash
export ANTHROPIC_BASE_URL="https://sujinai.com"
export ANTHROPIC_AUTH_TOKEN="YOUR_SUJINAI_API_KEY"
claude
```

These exports last for the current terminal session. If you start Claude Code from another window, set the variables there too.

## Cursor

Official guide: [English](https://sujinai.com/en/cursor-api/) · [简体中文](https://sujinai.com/zh/cursor-api/)

1. Open Cursor **Settings → Models**.
2. Paste your SuJin AI key into **OpenAI API Key**.
3. Turn on **Override OpenAI Base URL**.
4. Enter `https://sujinai.com/v1` (keep the `/v1` suffix; add nothing after it).
5. Add a model ID, for example `gpt-6.2-sol` or `claude-sonnet-5-5`.
6. In Cursor chat, select that model and send a short message.

Tab completion still uses Cursor's own models. Custom models require a paid Cursor plan.

## Python

Install the official SDKs, then run the examples in `python/`.

```bash
pip install openai anthropic
python python/openai_example.py
python python/anthropic_example.py
```

OpenAI SDK (`base_url="https://sujinai.com/v1"`):

```python
from openai import OpenAI

client = OpenAI(
    api_key="YOUR_SUJINAI_API_KEY",
    base_url="https://sujinai.com/v1",
)

resp = client.chat.completions.create(
    model="gpt-6.2-sol",
    messages=[{"role": "user", "content": "Hello"}],
)
print(resp.choices[0].message.content)
```

Anthropic SDK (`base_url="https://sujinai.com"`, no `/v1` suffix):

```python
import anthropic

client = anthropic.Anthropic(
    api_key="YOUR_SUJINAI_API_KEY",
    base_url="https://sujinai.com",
)

message = client.messages.create(
    model="claude-sonnet-5-5",
    max_tokens=1024,
    messages=[{"role": "user", "content": "Hello"}],
)
print(message.content[0].text)
```

## Node.js

Install the official SDKs, then run the examples in `node/`.

```bash
npm install openai @anthropic-ai/sdk
node node/openai_example.mjs
node node/anthropic_example.mjs
```

OpenAI SDK:

```js
import OpenAI from "openai";

const client = new OpenAI({
  apiKey: "YOUR_SUJINAI_API_KEY",
  baseURL: "https://sujinai.com/v1",
});

const resp = await client.chat.completions.create({
  model: "gpt-6.2-sol",
  messages: [{ role: "user", content: "Hello" }],
});
console.log(resp.choices[0].message.content);
```

Anthropic SDK:

```js
import Anthropic from "@anthropic-ai/sdk";

const client = new Anthropic({
  apiKey: "YOUR_SUJINAI_API_KEY",
  baseURL: "https://sujinai.com",
});

const message = await client.messages.create({
  model: "claude-sonnet-5-5",
  max_tokens: 1024,
  messages: [{ role: "user", content: "Hello" }],
});
console.log(message.content[0].text);
```

## cURL

See `curl/examples.sh`. This is the official OpenAI-compatible example:

```bash
curl https://sujinai.com/v1/chat/completions \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_SUJINAI_API_KEY" \
  -d '{
    "model": "gpt-6.2-sol",
    "messages": [
      {"role": "user", "content": "Hello"}
    ]
  }'
```

For the Anthropic protocol, use the Anthropic SDK examples above with base URL `https://sujinai.com`.

## Support & Contact

- Email: [support@sujinai.com](mailto:support@sujinai.com)
- Telegram: [https://t.me/sujinai_bot](https://t.me/sujinai_bot)

---

## 简体中文

SuJin AI（素槿）是面向开发者的按量付费 GPT 与 Claude API 网关。完整说明见 [简体中文站点](https://sujinai.com/zh/) 与 [指南](https://sujinai.com/zh/guides/)。

把示例中的 `YOUR_SUJINAI_API_KEY` 替换为你在控制台创建的 API Key。

- OpenAI 兼容（OpenAI SDK、Cursor、cURL）：`https://sujinai.com/v1`
- Anthropic / Claude Code：`https://sujinai.com`（不要加 `/v1`）
- 示例模型 ID：`gpt-6.2-sol`、`claude-sonnet-5-5`

Claude Code 与 Cursor 的步骤见上文，对应文档：[Claude Code](https://sujinai.com/zh/claude-code/)、[Cursor](https://sujinai.com/zh/cursor-api/)。

**支持与联系：** [support@sujinai.com](mailto:support@sujinai.com) · [Telegram](https://t.me/sujinai_bot)
