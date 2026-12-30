SiteTube
========

SiteTube is a YouTube-style shelf for websites. Save links, preview them in
frames, search as you type, and open any site in a new tab when its owner blocks
the preview. The app is a separate folder and keeps the JARVIS website at the
repository root untouched.

Run it
------

Open this folder with a local static web server, or deploy the folder contents
as the root of a static Vercel project. HTTPS is needed for browser app install
and service worker support. The page can also be opened as a local file, but
PWA installation and cloud sign-in need a hosted origin.

GitHub and Vercel
-----------------

The standalone repository is https://github.com/Vscoderyash/SiteTube. To host
it, import that repository in Vercel as a project named `sitetube`. Use the
repository root, choose the Other framework preset, and leave the build command
empty; the HTML, manifest, icons, and service worker are static files at the
repository root. Vercel provides HTTPS automatically for the deployment.

Add websites
------------

Choose “Add website”, paste an http:// or https:// link, then press Enter to
save. SiteTube uses the domain as the initial name. Name, description, and
category can be filled in before saving or changed later with the Edit button.
Duplicate links are detected before saving. Use the star to mark favourites.
The search field updates results while you type. Sort by newest, name, or opens.
Export downloads a JSON backup; Import reads one back and asks before replacing
an existing link's details.

Local storage and existing saved sites
--------------------------------------

Without Supabase settings, your list is stored in this browser's local storage
under `sitetube.sites.v1`. This app is a new, separate SiteTube project and does
not overwrite the JARVIS app or its browser storage. Export an existing JSON
list and import it here to carry sites into SiteTube.

Supabase accounts and shared search
-----------------------------------

1. Create a Supabase project and run `setup.sql` in its SQL editor. The SQL is
   safe to run again: it creates the SiteTube table if missing, adds missing
   fields, and updates row policies without dropping data.
2. Copy `config.example.js` to `config.js` (or edit the supplied `config.js`).
   Set the project URL and the public anon/publishable key.
3. In Supabase Authentication, enable email/password sign-in and set the site
   URL plus allowed redirect URLs for your hosted SiteTube address.

Only the public anon/publishable key belongs in `config.js`. Never use or
publish a Supabase service_role/secret key. Signed-in users can search shared
sites. Row-level security permits each account to add, edit, and delete only
rows whose `user_id` matches that account. Logged-out users keep using their
browser's local list.

Previews and safety
------------------

Only http and https URLs are accepted. User-provided names and descriptions are
shown as text, not interpreted as HTML. Website previews use a sandboxed iframe
with scripts, forms, and popups enabled for compatibility. Some sites refuse to
load inside frames; use the visible “Open in new tab” button in that case.

Install the app
---------------

When hosted over HTTPS, supported browsers can install SiteTube from their
browser menu. The service worker caches the app shell. Cloud access and remote
website previews still need an internet connection.
