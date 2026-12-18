require('dotenv').config();

const requiredKeys = [
  'PORT',
  'GITHUB_WEBHOOK_SECRET',
  'NGROK_AUTHTOKEN',
  'DATABASE_URL',
];

const optionalKeys = [
  'DB_SSL',
  'SLACK_BOT_TOKEN',
  'SLACK_APP_TOKEN',
  'APP_LEVEL_TOKEN',
  'SLACK_SIGNING_SECRET',
  'SLACK_CHANNEL_ID',
  'SLACK_SOCKET_MODE',
  'NVIDIA_API_KEY',
  'NIM_API_KEY',
  'NVIDIA_NIM_MODEL',
  'OPENAI_API_KEY',
];

let hasMissingValue = false;

for (const key of requiredKeys) {
  const value = process.env[key] || '';
  const isSet = value.trim().length > 0;

  if (!isSet) {
    hasMissingValue = true;
  }

  console.log(`${key}: ${isSet ? `set length=${value.length}` : 'missing'}`);
}

for (const key of optionalKeys) {
  const value = process.env[key] || '';
  const isSet = value.trim().length > 0;

  console.log(`${key}: ${isSet ? `set length=${value.length}` : 'missing'}`);
}

if (hasMissingValue) {
  process.exit(1);
}
