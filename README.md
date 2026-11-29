# CodeTrack – Student Coding Progress Tracker

A responsive student productivity web app built with HTML, CSS, JavaScript, Vite and Supabase.

## Features
- Add, complete and delete coding tasks.
- Progress dashboard with completion percentage.
- Daily coding prompts.
- Save and delete study notes.
- Dark/light theme.
- Supabase database integration; localStorage demo mode works before configuration.

## Run locally
1. Install Node.js (LTS).
2. Extract this ZIP and open the `CodeTrack_Final_Project` folder in VS Code.
3. Open the VS Code terminal in this folder.
4. Run `npm install`.
5. Run `npm run dev`.
6. Open the local URL printed in the terminal (usually http://localhost:5173).

## Connect Supabase
1. Create a free project at https://supabase.com.
2. In the Supabase dashboard, open SQL Editor and run all statements from `supabase.sql`.
3. Open Project Settings -> API. Copy the Project URL and anon/publishable key.
4. Open `src/main.js` and replace `YOUR_SUPABASE_URL` and `YOUR_SUPABASE_ANON_KEY`.
5. Save, stop and restart `npm run dev`.
6. Add a task and note; refresh the page to verify that they remain in the database.

Important: The supplied SQL policies are intentionally public for a classroom demo and are NOT secure for a public production app. Do not store private information. For a real app, add Supabase Auth, a user_id column, and user-specific RLS policies.

## GitHub
Create a repository, then run:
`git init`
`git add .`
`git commit -m "Create CodeTrack student progress app"`
`git branch -M main`
`git remote add origin YOUR_GITHUB_REPOSITORY_URL`
`git push -u origin main`

Do not commit private service-role keys. The anon/publishable key is designed for client use with correctly configured RLS.

## Build
Run `npm run build`. The production output is created in `dist/`.

## Student's required individual code contribution
In `src/main.js`, find `calculateCompletion(completed, total)`. Understand the formula, then personally modify or rewrite the function (for example, add input validation for negative or invalid values), test it with 0 tasks and several completed-task combinations, and explain your own change in the report. Your teacher requires this part to be your own work; do not simply copy an explanation you cannot explain.

## Algorithm: progress calculation
Input: completed task count and total task count.
1. If total is zero, return 0 to avoid division by zero.
2. Divide completed by total.
3. Multiply by 100.
4. Round to the nearest whole number.
5. Display the result in the dashboard.
Output: completion percentage.
