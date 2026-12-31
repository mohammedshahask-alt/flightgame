# Skybound

React flight arcade with eight missions and free flight. Open index.html or serve the root as a static Vercel project. The inline game code precedes the bundled React runtime.

W/S adjust thrust. Arrows steer and pitch. Space brakes. C switches camera, P pauses, R retries.

Cloud saves store eight ratings in Supabase. Save codes allow retrieval by anyone holding a code. The schema migration is already applied to the linked project. For another project, apply it once and change the URL and publishable key in syncFlight.

## Deployment

Vercel project `skybound-flight` tracks `main` for production. Check the deployment status against the GitHub commit before testing a release. Supabase migrations are applied separately.
