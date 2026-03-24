# NoShow.AI — Complete Setup & Deployment Guide
# ================================================
# Follow these steps ONCE and your app is live forever.
# Total time: ~15 minutes.


══════════════════════════════════════════════
STEP 1 — CREATE YOUR PRIVATE DATABASE (Free)
══════════════════════════════════════════════

1. Go to → https://supabase.com
2. Click "Start your project" → Sign up free
3. Click "New Project"
4. Fill in:
   - Project name: noshow-ai
   - Database password: create a strong password (SAVE IT)
   - Region: Southeast Asia (Singapore) — closest to India
5. Click "Create new project" — wait 2 minutes

6. Once created, click "SQL Editor" in the left sidebar
7. Paste the ENTIRE contents of database.sql into the editor
8. Click "Run" — you should see "Success"
   This creates your private tables with security enabled.

9. Go to "Project Settings" → "API"
10. Copy these two values:
    - Project URL  (looks like: https://abcxyzabc.supabase.co)
    - anon public key  (long string starting with eyJ...)


══════════════════════════════════════════════
STEP 2 — CONNECT YOUR APP TO THE DATABASE
══════════════════════════════════════════════

1. Open index.html in any text editor
   (Notepad, VS Code, Sublime Text — anything works)

2. Find these two lines near the top:
      const SUPA_URL = 'YOUR_SUPABASE_URL';
      const SUPA_KEY = 'YOUR_SUPABASE_ANON_KEY';

3. Replace them with your values:
      const SUPA_URL = 'https://abcxyzabc.supabase.co';
      const SUPA_KEY = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...';

4. Save the file.

That's it. Your app now has a private encrypted database.


══════════════════════════════════════════════
STEP 3 — PUBLISH YOUR APP ONLINE (Free)
══════════════════════════════════════════════

OPTION A — Netlify (Recommended, easiest)
─────────────────────────────────────────
1. Go to → https://netlify.com → Sign up free
2. Drag and drop your entire noshow-final folder onto the Netlify dashboard
3. Your app is live instantly at a URL like:
   https://noshow-ai-abc123.netlify.app
4. To use a custom domain (e.g. noshow.yourname.in):
   - Netlify → Domain Settings → Add custom domain
   - Domain costs ~₹800/year from GoDaddy or Namecheap

OPTION B — Vercel
──────────────────
1. Go to → https://vercel.com → Sign up free
2. Click "Add New Project" → "Deploy without Git"
3. Upload your folder
4. Live at: https://your-project.vercel.app

OPTION C — GitHub Pages (Also free)
─────────────────────────────────────
1. Go to → https://github.com → Sign up free
2. Create a new repository named: noshow-ai
3. Upload all files from noshow-final folder
4. Go to repository Settings → Pages → Source: main branch
5. Live at: https://yourusername.github.io/noshow-ai


══════════════════════════════════════════════
STEP 4 — MAKE IT INSTALLABLE ON PHONES (PWA)
══════════════════════════════════════════════

Once deployed, your clinic staff can install it like an app:

Android:
1. Open the URL in Chrome
2. Tap the 3-dot menu → "Add to Home Screen"
3. It installs as a proper app icon

iPhone:
1. Open the URL in Safari
2. Tap the Share button → "Add to Home Screen"
3. Appears as app icon on home screen


══════════════════════════════════════════════
STEP 5 — ONBOARD YOUR CLINICS (Your B2B Sales)
══════════════════════════════════════════════

Each clinic you sign up:
1. Give them the URL of your deployed app
2. They click "Register Clinic" → create their account
3. Their data is 100% isolated — Clinic A cannot see Clinic B's data
4. This is enforced at the database level (Row Level Security)

Pricing you can charge:
- ₹999/month — small clinics (1-2 doctors)
- ₹2,999/month — mid-size (3-10 doctors)
- ₹7,999/month — large clinics/hospitals

Your Supabase free plan supports:
- 500MB database storage (handles thousands of clinics)
- 50,000 monthly active users
- Unlimited reads/writes
Upgrade to Pro ($25/month) only when you have 50+ paying clinics.


══════════════════════════════════════════════
SECURITY — What Protects Your Patients' Data
══════════════════════════════════════════════

✅ All passwords are hashed — never stored in plain text
✅ All data encrypted at rest with AES-256
✅ All data encrypted in transit with TLS/HTTPS
✅ Row Level Security — each clinic only sees their own data
✅ JWT authentication — sessions expire automatically
✅ No third party can access patient records
✅ Supabase is SOC 2 Type II certified, HIPAA-compatible
✅ Data hosted in Singapore (closest compliant region to India)


══════════════════════════════════════════════
TROUBLESHOOTING
══════════════════════════════════════════════

App shows "Demo Mode" warning:
→ You haven't added your Supabase credentials yet. Follow Step 2.

"Invalid API key" error:
→ Double-check you copied the anon public key, not the service_role key.

"Sign up disabled" error in Supabase:
→ Go to Supabase → Authentication → Settings → Enable "Email sign-ups"

WhatsApp reminder button opens WhatsApp but no number pre-filled:
→ Make sure you enter the patient's phone number when adding appointments.

App is slow on first load:
→ Normal. Google Fonts load once. After that it's fast.


══════════════════════════════════════════════
SUPPORT
══════════════════════════════════════════════

Supabase documentation: https://supabase.com/docs
Netlify documentation:  https://docs.netlify.com

Built by Vizzler Tech © 2026
