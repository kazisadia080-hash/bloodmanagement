import 'dotenv/config';

export async function sendBrevoEmail({toEmail,toName,subject,htmlContent,textContent}) {
  if (!process.env.BREVO_API_KEY || !process.env.BREVO_SENDER_EMAIL) {
    throw new Error('Brevo is not configured. Set BREVO_API_KEY and BREVO_SENDER_EMAIL in backend/.env');
  }
  const response = await fetch('https://api.brevo.com/v3/smtp/email', {
    method: 'POST',
    headers: {'accept':'application/json','content-type':'application/json','api-key':process.env.BREVO_API_KEY},
    body: JSON.stringify({
      sender: {email: process.env.BREVO_SENDER_EMAIL, name: process.env.BREVO_SENDER_NAME || 'LifeFlow'},
      to: [{email: toEmail, name: toName}], subject, htmlContent, textContent
    })
  });
  if (!response.ok) throw new Error(`Brevo email failed (${response.status}): ${await response.text()}`);
  return response.json();
}
