"""OpenAI SDK example for SuJin AI (素槿).

Base URL and model ID are taken from https://sujinai.com/en/.
Replace YOUR_SUJINAI_API_KEY with your key from the SuJin AI console.
"""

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
