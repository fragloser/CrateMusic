[README.md](https://github.com/user-attachments/files/36363167/README.md)
# Crate

Your saved Spotify albums, flipped through like a record crate. There are two versions:

| File | For | Where the music plays |
|---|---|---|
| `index.html` | iPad (add it to the Home Screen) | Any Spotify Connect speaker, such as the Denon |
| `pc.html` | A desktop browser on a PC or Mac | Right in the browser tab |

Each version is a single file, with no build step and no server. You need Spotify Premium.

---

## 1. Put the files online

1. Upload `index.html` and `pc.html` to the root of the `CrateMusic` repo on GitHub.
2. Turn on GitHub Pages (Settings → Pages → deploy from the `main` branch, root folder).
3. The apps then live at:
   - iPad: `https://fragloser.github.io/CrateMusic/`
   - PC: `https://fragloser.github.io/CrateMusic/pc.html`

To update an app later, upload the new file over the old one. GitHub Pages can take a minute or two to show the change.

## 2. Set up the Spotify app (once)

Both versions share one Spotify app.

1. Go to the [Spotify developer dashboard](https://developer.spotify.com/dashboard) and open your app (or click **Create app**).
2. Open **Settings** (Basic Information → Edit) and add both **Redirect URIs**, exactly as they appear on each app's setup screen:
   - `https://fragloser.github.io/CrateMusic/`
   - `https://fragloser.github.io/CrateMusic/pc.html`
3. Under the APIs the app uses, tick **Web API** and **Web Playback SDK**. The PC version needs the second one to play in the browser.
4. Click **Save** and copy the **Client ID**.
5. *(Optional)* To let someone else use it, add their Spotify email under **User Management**. A personal app allows up to five people.

You don't set scopes on the dashboard. Crate asks for the permissions it needs when you sign in, and you approve them on Spotify's sign-in page.

## 3. First run

1. Open the app's address. The setup screen opens by itself.
2. Paste the Client ID and click **Connect Spotify**, then approve the permissions.
3. Your saved albums load into the crate.

**PC only:** the sidebar's bottom-left corner should say **Playing on this PC**. Crate shows up in Spotify Connect as "Crate · this PC". Closing the tab stops the music, but the tab can sit in the background.

## 4. Move your crates between versions

Crates, notes and listening history are saved in each browser separately. To copy them over:

1. **On the iPad:** Crates → **Copy crate code**.
2. **On the PC:** Settings (⋯) → **Paste crate code** → Import.

Or use **Save backup file** and **Load backup file**, which also keeps a copy of your crates somewhere safe.

## 5. Using Crate for PC

| Do this | Mouse | Keyboard |
|---|---|---|
| Flip records | Scroll wheel (one click = one record) | `↓` `↑` |
| Jump ten records | `Shift` + scroll | `PgDn` `PgUp` |
| Play the front record | Click its cover | `Enter` |
| Play / pause | | `Space` |
| Next / previous song | | `Shift` + `→` `←` |
| File a record in a crate | Drag it sideways onto the crate | |
| Everything else for a record | Right-click it | |
| Search the crate | | `Ctrl` + `K` |
| Switch crates | Click one in the sidebar | `0`–`9` |
| Full-screen display · mini player | **Display** · **Mini player** | `F` · `I` |
| All shortcuts | **?** button | `?` |

The mini player is a small window that stays on top of your other windows. It needs Chrome or Edge.

## Troubleshooting

**PC: "Spotify didn't connect this PC," or nothing plays.** Work through these:
1. **Web Playback SDK** is ticked in the Spotify app's settings, and you saved.
2. The account you signed in with has Premium.
3. You're using Chrome, Edge or Firefox. If the browser asks to play protected content, allow it.
4. Settings (⋯) → **Reconnect Spotify**, so the sign-in includes the permission to play in the browser.

**"INVALID_CLIENT: Invalid redirect URI" when signing in.** The address in the browser doesn't match a Redirect URI on the dashboard. Copy the exact address from Crate's setup screen into the dashboard, including the trailing `/` or `pc.html`.

**Signing in works, then requests fail with 403.** That Spotify account isn't on the app's User Management list.

**A feature asks you to reconnect.** That feature needs a permission your sign-in didn't include. Use Settings (⋯) → **Reconnect Spotify**. Signing in again picks up the new permissions.

**Cover art looks slightly soft on a 4K screen.** Spotify's cover images are at most 640 pixels across, so the large covers are scaled up.
