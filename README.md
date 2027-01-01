# Book club night poll

Availability poll for our book club (meets at 7 PM). Friends open the page, type their name, tap the nights they can come, and save. No login needed.

- `index.html`: the whole site (served by GitHub Pages). Change the `ROUND` constant and the book block for each new month.
- `setup.sql`: one-time Supabase table setup (responses are stored in Supabase).
- `.github/workflows/keep-polls-awake.yml`: reads the database four times a day for each poll so Supabase's free plan doesn't pause it. GitHub turns the schedule off after 60 days without a repo change; re-enable it in the Actions tab.
