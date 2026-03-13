# 🚀 Thinglhang Post — Deploy to GitHub + Vercel

## Method 1: GitHub Web Upload (Easiest — No Terminal Needed)

1. Go to: https://github.com/paominlen10haokip-ops/Thinglhangpost
2. Click **"Add file"** → **"Upload files"**
3. Drag and drop ALL 4 files from the ZIP:
   - `index.html`
   - `subscribe.html`
   - `vercel.json`
   - `README.md`
4. Scroll down → commit message: `Launch Thinglhang Post v1.0`
5. Click **"Commit changes"**
6. Vercel auto-deploys within ~30 seconds ✅

---

## Method 2: Terminal (If you have git installed)

```bash
# 1. Clone your repo
git clone https://github.com/paominlen10haokip-ops/Thinglhangpost.git
cd Thinglhangpost

# 2. Copy the 4 files from the ZIP into this folder
#    (index.html, subscribe.html, vercel.json, README.md)

# 3. Push
git add .
git commit -m "Launch Thinglhang Post v1.0"
git push origin main
```

---

## After Deploy — Connect to Vercel

If Vercel isn't auto-deploying from GitHub yet:

1. Go to https://vercel.com/new
2. Click **"Import Git Repository"**
3. Select `paominlen10haokip-ops/Thinglhangpost`
4. Framework: **Other** (static HTML — no framework needed)
5. Click **Deploy**

Your site will be live at: `https://thinglhangpost.vercel.app`

---

## Activate Payments (Razorpay)

1. Sign up at https://razorpay.com
2. Dashboard → Settings → API Keys → Generate Key
3. In both `index.html` and `subscribe.html`, find:
   ```
   key: 'YOUR_RAZORPAY_KEY_ID'
   ```
4. Replace with your actual key (e.g. `rzp_test_abc123` for testing)
5. Push updated files → Vercel auto-redeploys

---

## Ad Enquiries

Contact: advertise@thinglhangpost.com

| Slot | Rate |
|---|---|
| Leaderboard Banner | ₹1,500/month |
| In-Feed Jobs Listing | ₹200/listing |
| CSO Press Release | ₹400/publication |
| In-Feed Local Business | ₹500–₹1,000/month |
| Annual CSO Partner | ₹10,000/year |
