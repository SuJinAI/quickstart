/**
 * OpenAI SDK example for SuJin AI (素槿).
 *
 * Base URL and model ID are taken from https://sujinai.com/en/.
 * Replace YOUR_SUJINAI_API_KEY with your key from the SuJin AI console.
 */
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
