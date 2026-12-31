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

Without Firebase settings, your list is stored in this browser's local storage
under `sitetube.sites.v1`. This app is a new, separate SiteTube project and does
not overwrite the JARVIS app or its browser storage. Export an existing JSON
list and import it here to carry sites into SiteTube.

Firebase accounts and shared search
-----------------------------------

1. In Firebase Console, create a project, add a Web app, enable Email/Password
   under Authentication, and create a Firestore database.
2. Publish the rules in `firestore.rules` under Firestore Database → Rules.
   Signed-in users can search shared sites. Each account can add, edit, and
   delete only documents whose `ownerId` matches its Firebase user ID.
3. Copy the Web app's `apiKey`, `authDomain`, `projectId`, and `appId` into
   `config.js`. Never put a service account JSON file or private key in the
   website.
4. Add `sitetube.vercel.app` to Firebase Authentication's authorized domains.

The Firebase browser SDK loads only after valid settings are present. Until
then, saving, searching, editing, and backups work locally without an account.
Signing in merges this browser's saved links with the shared Firestore list.
Previews and safety
------------------

Only http and https URLs are accepted. User-provided names and descriptions are
shown as text, not interpreted as HTML. Website previews use a sandboxed iframe
with scripts, forms, and popups enabled for compatibility. Some sites refuse to
load inside frames; use the visible “Open in new tab” button in that case.

Install the app
---------------

When hosted over HTTPS, supported browsers can install SiteTube from their
browser menu. The service worker caches the app shell. Firebase access and remote
website previews still need an internet connection.
