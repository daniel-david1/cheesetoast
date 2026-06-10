# 🧀 CHEESE TOAST

אתר מותג + קמפיין טיזינג לרשת טוסטי גבינה בתל אביב.
סטטי לחלוטין (HTML/CSS/JS, ללא build), עם טופס רשמה שנשמר ל‑Supabase.

## מבנה
```
/01-street-israeli/
  website.html      → האתר הראשי (עברית, RTL)  ← דף הבית בפרודקשן ("/")
  brand_book.html   → ספר המותג                 ← "/brand-book"
  images/           → צילומים (web jpg)         + images/src (מקור, לא נדחף ל‑git)
/teaser/
  teaser.html       → לוח קמפיין הטיזינג         ← "/teaser"
  captions.md       → כיתובים + לוח זמנים
  day-01/           → תמונות יום 1 (פיילוט)
vercel.json         → ניתוב נקי לדפלוי
supabase/schema.sql → טבלת signups + הרשאות
```

## 🚀 העלאה לאוויר — 3 צעדים (דורשים התחברות שלך)

### 1. GitHub
הריפו כבר אותחל ונדחף ל‑`https://github.com/daniel-david1/cheesetoast`.
לעדכונים: `git add -A && git commit -m "update" && git push`.

### 2. Vercel (אחסון)
1. היכנס ל‑[vercel.com](https://vercel.com) עם חשבון GitHub.
2. **Add New → Project → Import** את `daniel-david1/cheesetoast`.
3. Framework Preset: **Other**. בלי build command. **Deploy**.
4. תקבל כתובת חיה (למשל `cheesetoast.vercel.app`). `vercel.json` כבר מגדיר ש‑`/` = האתר הראשי.

### 3. Supabase (דאטהבייס לרשמות)
1. היכנס ל‑[supabase.com](https://supabase.com) → **New project**.
2. **SQL Editor** → הדבק את `supabase/schema.sql` → **Run** (יוצר טבלת `signups` + הרשאות).
3. **Project Settings → API** → העתק את **Project URL** ואת **anon public key**.
4. ב‑`01-street-israeli/website.html` החלף את:
   - `%%SUPABASE_URL%%` → ה‑Project URL
   - `%%SUPABASE_ANON_KEY%%` → ה‑anon key
5. commit + push → Vercel מפרסם אוטומטית. מאותו רגע כל "עדכנו אותי" נשמר ב‑DB.
   (את הרשימה רואים ב‑Supabase → Table editor → `signups`. הציבור לא יכול לקרוא אותה — רק להוסיף.)

> **לחלופין:** תן לי את ה‑Project URL + anon key ואני אחבר ואדחוף בשבילך.

## הערות
- המפתח ה‑anon הוא ציבורי ובטוח לחשיפה (RLS מאפשר הוספה בלבד, לא קריאה).
- צילומי המקור באיכות מלאה ב‑`images/src/` נשמרים מקומית בלבד (לא בריפו, כדי לשמור אותו קליל).
