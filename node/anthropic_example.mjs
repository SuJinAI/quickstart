/**
 * Anthropic SDK example for SuJin AI (素槿).
 *
 * Base URL and model ID are taken from https://sujinai.com/en/.
 * The Anthropic base URL is https://sujinai.com — do not append /v1.
 * Replace YOUR_SUJINAI_API_KEY with your key from the SuJin AI console.
 */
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
