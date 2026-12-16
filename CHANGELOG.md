# Changelog

## v1.3.0 — 2026-12-16

A new look for the whole website, a calmer My Shows, and fixes for shows that wouldn't go away or showed up as the wrong one.

### New

- **New look.** An indigo background with a subtitle-yellow accent, the Zen Kaku Gothic New typeface (served from the
  site itself, Latin subset, SIL Open Font License), sentence-case labels instead of all caps, and long titles wrapping
  to two lines instead of being cut off. On Home, the hero line reads like a subtitle caption.
- **One frame for every page.** The header floats over every page and turns solid when you scroll, and every page uses
  Home's full width and margins. Anime, Movies & TV, Manga and My Shows open with an artwork banner (what's trending,
  or what you're watching) holding the page name and search; Movies & TV browses in Home-style rows.
- **My Shows groups and filters.** Watching / New and downloading / Everything else, a switch for Anime, Anime movies,
  TV shows and Movies (remembered), and Watch and Play on TV side by side on phones.
- **Redesigned Server page.** One line at the top says whether everything is fine (or what's down, starting up, or
  getting full), services are a list with restart buttons, free space is shown large and turns amber when a drive is
  tight, the watchdog's log is grouped by day, and stuck downloads only appear when there are some.
- **Redesigned Account page.** A profile header, then "Signing in" and "Watching" columns; Japanese or English artwork
  is a switch that saves when you tap it. New profiles default to the theme's yellow.
- **Watchdog: wrong matches in Jellyfin.** A show Jellyfin matched to a different title with the same name (Link Click,
  the 2021 anime, showed up as the 2024 live-action drama) is pointed back at the show Sonarr downloaded, artwork
  included. `tvshow.nfo` is now written with the show's TVDB, TMDB and IMDb ids, so Jellyfin and Kodi get it right
  from the first scan.

### Better

- **Smoother hero slideshow.** The next slide fades in over the previous one (which keeps its slow zoom) only once its
  picture has loaded; the text fades separately. With "reduce motion" on (for example Windows' Animation effects off),
  the zoom and slide-up are dropped but the fade stays.
- **Adding always takes the best release** and every add fetches episode 1 (or the movie) first when single-episode
  releases exist. "Add & watch" became one **Add** button.
- **Continue watching** shows each show once (its latest episode); specials (season 0) sort after the real episodes;
  "1 episode" instead of "1 episodes"; trending and search cards follow your romaji/English title choice.
- **TV player controls**: ModernZ with big skip buttons, and no more soundbar ticking while a 5.1 show is paused.
- The Server page explains why a service is down, with its recent log lines.
- The header's search icon is gone (it only opened the Anime tab).
- The website's log is written immediately (it was buffered, so messages were lost on restart).

### Fixed

- **Deleting a title on the external drive could leave every file behind**, and the show on Home: Sonarr/Radarr's
  recycle bin is on the internal drive, so a failed cross-drive copy undid the whole move. The site now waits for the
  delete to finish and removes whatever is left of the folder itself (inside the library only, logged).

## v1.2.0 — 2026-11-25

Movies and regular TV, a Server page for fixing things without a terminal, a smoother player away from home.

### New

- **Movies & TV page** for everything that isn't anime: search (Radarr/Sonarr's TMDB/TVDB lookup, the better-known
  kind first), Trending / Popular / "because of what's in the library" rows from Radarr's discover lists (no TMDB key),
  and anime found there points to the Anime page. Shows: all seasons, the latest season, or only new episodes.
- **Own folders, profiles and libraries** for regular movies and TV: `film_folders` / `tv_folders` (Movies, TV Shows),
  profiles `Movies 1080p` (TRaSH HD Bluray + WEB) and `TV 1080p` (TRaSH WEB-1080p plus Blu-ray 1080p, 720p as a last
  resort) in `recyclarr/recyclarr.yml`; the wizard creates the folders and Jellyfin libraries. Regular TV gets season
  packs first ("Title S02" in Prowlarr's TV categories).
- **Add & watch** (anime and movies): adds it and downloads the first episode (a well-seeded single-episode release)
  or the movie first, in order and ahead of everything else, so it's ready to play within minutes; then the rest is
  searched as usual. Nothing starts playing by itself.
- **Server page** (owner only, an icon by the avatar): every service up/down with a **Restart** button; the media
  drives (connected, space left, a **Mount** button when one isn't); **Empty recycle bin** (also stops seeding
  torrents whose files only live on in the bin, so the space is really freed); stuck downloads with **Remove & find
  another**, or **Remove** for a finished one that can't be added; the watchdog's latest actions and alerts.
- **Forgot your Jellyfin password?** (owner, Account page): approve a Jellyfin app's Quick Connect code, or set a new
  password without the old one, since signing in to the site already proved who you are.
- **My Shows**: a search box, a **Downloading now** list at the top (progress, speed, time left, and downloads that
  can't be added), and a count of shows and movies. It replaces the Downloads tab; `/downloads` redirects there.
- **Play from search**: anime, movies and shows you already have get Play (and Episodes) in their search details.

### Better

- **Smoother adaptive player away from home**: it keeps one quality per stream and steps down only after real stalls.
  hls.js used to switch on its own every few seconds (it timed segments arriving at encode speed), and every switch
  started a new conversion on the server while the old ones kept running, so it buffered constantly. Skips now take
  about 2 s and the buffer fills about 2.5× faster than real time.
- **Cleaner look**: on phones the menu is a tab bar along the bottom; Manga and Followed manga are one tab; Account and
  Server lay their cards out in two columns on wide screens; Delete on My Shows is a small icon; one Jellyfin
  password card instead of two; the play icon on thumbnails is centred.
- **Watchdog**:
  - a phone alert when a media drive in fstab isn't mounted;
  - downloads that haven't received anything for a day are removed, blocklisted and searched again;
  - a finished download Sonarr/Radarr leaves "pending" with a warning (e.g. a repack that isn't better than the
    episode you have) is removed and blocklisted after 20 minutes;
  - TV entries for files Sonarr/Radarr replaced with a better copy are removed after their watched state is copied;
  - LimeTorrents (setting `regular_tv_only_indexers`) is only used for regular TV, through a `regular-tv` tag.
- **Repacks**: Sonarr and Radarr no longer prefer repacks over the quality rules (`propers_and_repacks:
  do_not_prefer` in the Recyclarr config), so they stop grabbing repacks worse than what's already there.

### Removed

- The old Downloads page and "Watch now on TV" while downloading (`/api/downloads`, `/api/watchnow`).

## v1.1.0 — 2026-11-03

Easier to set up on your own machine, faster downloads, passkeys.

- **Passkeys**: sign in with Windows Hello, Face ID, Touch ID or a phone (Account page → Add this device). No password
  or code, and it keeps working when a browser forgets its cookies. Standard library only (CBOR, ES256, RS256).
- **Batch-first search**: adding a season asks Prowlarr for whole-season batches and lets Sonarr pick (seconds instead
  of Sonarr's episode-by-episode anime search, which took ~40 s per episode); falls back to Sonarr's own search.
- **Artwork and titles per person**: everyone picks Japanese or English artwork on their Account page; Japanese also
  shows romaji titles. The owner's pick is what the Jellyfin apps and the TV show.
- **Separate watch histories**: the TV (Kodi/mpv) keeps its own; the website keeps each person's. Play on TV resumes
  where the TV stopped; Continue on TV hands the website's spot over.
- **Surround on a Dolby Digital soundbar**: mpv re-encodes any 5.1 track to AC3 (`mpv/mpv.conf`);
  `setup/hdmi-passthrough.sh` switches Intel laptops from the SOF driver (stereo-only HDMI) to the legacy one.
- **Safety net**: imports batches Sonarr only knew by TVDB id, scans a missing movie's own folder, and deleted titles
  leave Jellyfin and the TV reliably (waits for the files and for Kodi's rescan first).
- **Tests on GitHub Actions** (Python 3.12 and 3.13).

- **`./install.sh`**: downloads whatever is missing of Sonarr, Radarr, Prowlarr, qBittorrent and Jellyfin
  (`setup/prereqs.sh`: into `~/.local/opt` as user services, no sudo), links the helper scripts, installs the services
  for wherever the repo was cloned, runs the setup wizard and starts everything.
- **Setup wizard** (`python3 website/app.py setup`): finds the programs and their API keys, then connects them: media
  folders, qBittorrent as the download client, Prowlarr feeding Sonarr/Radarr (with Nyaa if there's no indexer yet),
  Jellyfin's first-run setup (the owner becomes its admin, same password) and its Anime/Movies libraries. Creates the
  owner's login (password + authenticator app). Safe to re-run: anything already set up is left alone.
- **ffprobe** from Jellyfin's ffmpeg is used when there's no system ffmpeg.
- **Everything machine-specific is a setting** (`config.example.json` lists them): service addresses and API keys,
  media folders (one drive or two), home networks, the Sonarr profiles.
- **Optional parts switch off cleanly**: no Kodi hides the TV buttons, no Prowlarr/Nyaa hides manga, no ntfy topic
  means no phone pushes.

## v1.0.0 — 2026-10-25

First public release.

- **Website**: Netflix-style home, show pages, My Shows, live Downloads, AniList browse/add, manga search and follows,
  per-person accounts (password + TOTP once per browser) with their own watch history, password changes, deleting titles.
- **Player**: direct play / remux / adaptive GPU ladder / burned-in fallback, chosen per connection and remembered per
  network; JASSUB subtitles with the release's fonts; skip opening, next episode, resume, Continue on TV.
- **Adding anime**: AniList → Fribb → TVDB, seasons matched by air date (split cours, continuing seasons, Netflix-first
  dates, OVAs), never leaves a show with nothing monitored.
- **TV**: Kodi + mpv; watch while downloading; Kodi's library kept in step automatically.
- **Anime artwork** in Japanese or English (posters and title logos), set on the Account page.
- **Safety net** (`htpc-watchdog`): service restarts, re-searches, stuck/misread imports, Kodi sync, phone alerts.
- 52 tests that run without any of the real services.
