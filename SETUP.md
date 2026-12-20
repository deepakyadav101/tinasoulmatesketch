# Setup guide: tinasoulmatesketchs.com

## 1. Upload to your hosting
Upload these into your site's public root (public_html):
- `index.html`, `reviews-config.js`
- the page folders: `about-us/`, `contact/`, `editorial-policy/`, `reviews/`, `soulmate-sketch-faq/`, `privacy-policy/`, `disclaimer/`, `affiliate-disclosure/`, `terms/`
- `robots.txt`
- `sitemap.xml`
- `images/` (the whole folder, same file names)

## 2. Turn on public reviews (free, ~5 minutes)
Reviews need a small online database so every visitor sees every review. The page is wired for Supabase (free tier).

1. Create a free account at https://supabase.com and make a new project.
2. Open **SQL Editor > New query**, paste everything from `reviews-setup.sql`, click **Run**.
3. Open **Project Settings > API**. Copy the **Project URL** and the **anon / publishable key**.
4. Open `reviews-config.js` and paste them in (this one file feeds both the homepage and the /reviews/ page):
   ```js
   window.TSS_REVIEWS = {
     supabaseUrl: "https://YOUR-PROJECT.supabase.co",
     supabaseKey: "YOUR-ANON-OR-PUBLISHABLE-KEY"
   };
   ```
5. Re-upload `reviews-config.js`. Post a test review from a different browser or phone and confirm it appears.

The anon key is designed to be public. The database rules (Row Level Security) only let visitors read published reviews and add new ones; nobody can edit or delete reviews from the website.

Moderation: Supabase > Table Editor > `reviews`. Set `status` to `hidden` (or delete the row) to remove a review.

Until you add the keys, the form still works but saves reviews only in the visitor's own browser (a yellow "Setup preview" note shows on localhost only).

## 3. SEO checklist after launch
1. Enable HTTPS and redirect `http://` and `www` to `https://tinasoulmatesketchs.com/` (one canonical version).
2. Add the site to Google Search Console, verify it and submit `https://tinasoulmatesketchs.com/sitemap.xml`. Request indexing of the homepage.
3. Enable gzip/brotli and browser caching on your host (images: 1 year). Page speed is a ranking factor.
4. Test with Google's Rich Results Test (FAQ + Product schema) and PageSpeed Insights.
5. Get real backlinks and mentions (relevant blogs, YouTube descriptions, social profiles, directories). This is what moves a page to #1 on competitive terms.
6. Keep the page fresh: update the "dateModified" in the JSON-LD and the price when the vendor changes it, and keep collecting real reviews.

## Tracking
Each button adds a `tid` to the ClickBank link (nav, hero, price, gallery, popup, etc.) so you can see in ClickBank reports which placement converts best.
