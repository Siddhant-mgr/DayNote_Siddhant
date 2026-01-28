// index.js
const Koa = require('koa');
const Router = require('@koa/router');
const bodyParser = require('koa-bodyparser');
const puppeteer = require('puppeteer');

const app = new Koa();
const router = new Router();

function renderHtml(notes, title, range) {
  const header = `<h1 style="font-family: Arial, Helvetica, sans-serif;">${title}</h1>
    <div style="margin-bottom:8px;color:#666">${range}</div>
    <hr/>`;

  const rows = notes.map(n => {
    const created = new Date(n.CreatedAt).toLocaleString();
    const tags = (n.Tags || "").split(',').filter(t => t).map(t => `<span style="background:#e0f7fa;color:#006064;padding:2px 6px;border-radius:6px;margin-right:4px;font-size:0.85em">${t}</span>`).join('');
    const contentHtml = (n.Content || "").replace(/\n/g, '<br />');
    return `<section style="margin-bottom:18px;font-family: Arial, Helvetica, sans-serif;">
      <div style="font-weight:700;font-size:1.05rem">${n.Title}</div>
      <div style="color:#666;font-size:0.9rem;margin-bottom:6px">${created} • ${n.PrimaryMood || ""}</div>
      <div style="margin-bottom:8px">${tags}</div>
      <div style="font-size:0.95rem;line-height:1.35">${contentHtml}</div>
    </section>`;
  }).join('\n');

  const footer = `<hr/><div style="font-family: Arial, Helvetica, sans-serif;color:#999;font-size:0.85rem">Exported by DayNote</div>`;

  return `<!doctype html>
  <html>
    <head>
      <meta charset="utf-8" />
      <title>${title}</title>
      <meta name="viewport" content="width=device-width,initial-scale=1" />
      <style>
        body { padding: 20px; color: #222; }
        h1 { margin: 0 0 6px 0; }
      </style>
    </head>
    <body>
      ${header}
      ${rows}
      ${footer}
    </body>
  </html>`;
}

router.post('/export', async (ctx) => {
  try {
    const { notes, title, from, to } = ctx.request.body || {};
    if (!Array.isArray(notes)) {
      ctx.status = 400;
      ctx.body = { error: 'notes array required' };
      return;
    }

    const range = (from && to) ? `${new Date(from).toLocaleDateString()} — ${new Date(to).toLocaleDateString()}` : '';
    const html = renderHtml(notes, title || 'DayNote Export', range);

    const browser = await puppeteer.launch({
      args: ['--no-sandbox', '--disable-setuid-sandbox']
    });
    const page = await browser.newPage();
    await page.setContent(html, { waitUntil: 'networkidle0' });
    const pdfBuffer = await page.pdf({
      format: 'A4',
      margin: { top: '20mm', right: '15mm', bottom: '20mm', left: '15mm' }
    });
    await browser.close();

    ctx.set('Content-Type', 'application/pdf');
    ctx.body = pdfBuffer;
  } catch (err) {
    console.error('Export error', err);
    ctx.status = 500;
    ctx.body = { error: err.message || 'Export failed' };
  }
});

app
  .use(bodyParser({ enableTypes: ['json'], jsonLimit: '10mb' }))
  .use(router.routes())
  .use(router.allowedMethods());

const port = process.env.PORT || 3000;
app.listen(port, () => console.log(`PDF microservice listening on ${port}`));