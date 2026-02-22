# Google OAuth Client ID Setup Guide

Welcome to the Playlist Sorter for YouTube extension! Since this extension relies on the YouTube API and runs entirely on your local machine, you will need to generate your own **Google OAuth Client ID** to use it. 

Google does not allow client-side only applications to share a single API key securely, so creating your own is the safest and only supported method.

Follow these step-by-step instructions to get your extension running.

---

## Step 1: Create a Google Cloud Project

1. Go to the [Google Cloud Console](https://console.cloud.google.com/).
2. Log in with your Google account.
3. In the top navigation bar, click on the **Project Dropdown** (it might say "Select a project").
4. Click **New Project** in the top right corner of the modal.
5. Give your project a name (e.g., `Playlist Sorter Extension`).
6. Click **Create**.
7. Wait a moment for the project to be created, then ensure it is selected in the top navigation bar.

---

## Step 2: Enable the YouTube Data API v3

1. In the left-hand menu, navigate to **APIs & Services** > **Library**.
2. In the search bar, type **"YouTube Data API v3"** and press Enter.
3. Click on the **YouTube Data API v3** result.
4. Click the blue **Enable** button.

---

## Step 3: Configure the OAuth Consent Screen

Before creating the Client ID, you must configure the screen users see when logging in.

1. In the left-hand menu, navigate to **APIs & Services** > **OAuth consent screen**.
2. Under "User Type", select **External** and click **Create**.
3. **App information details:**
    - **App name**: `Playlist Sorter Local` (or any name you prefer).
    - **User support email**: Select your email from the dropdown.
    - **Developer contact information**: Enter your email address again at the very bottom.
    - *You can leave the logo and domain fields blank.*
4. Click **Save and Continue**.
5. **Scopes:**
    - Click **Add or Remove Scopes**.
    - In the filter bar, type `https://www.googleapis.com/auth/youtube`
    - Check the box next to this scope to add it.
    - Click **Update**, then **Save and Continue**.
6. **Test users:**
    - Because your app is in "Testing" mode, only explicitly allowed accounts can log in.
    - Click **+ Add Users**.
    - Enter the exact Google email address you plan to use with the extension to sort your playlists.
    - Click **Add**, then **Save and Continue**.
7. Review the summary and click **Back to Dashboard**.

---

## Step 4: Create the OAuth Client ID

1. In the left-hand menu, navigate to **APIs & Services** > **Credentials**.
2. Click **+ Create Credentials** at the top of the page.
3. Select **OAuth client ID**.
4. Under **Application type**, select **Web application**.
5. Under **Name**, enter a memorable name (e.g., `Firefox Extension Client`).
6. Under **Authorized JavaScript origins**, click **+ Add URI** and enter:
    - `http://localhost`
7. Under **Authorized redirect URIs**, click **+ Add URI** and enter EXACTLY:
    - `http://localhost/playlist-sorter/oauth-callback`
8. Click **Create**.

---

## Step 5: Add the Client ID to the Extension

A window will pop up showing your new **Client ID** (it will look something like `1234567890-abcdefg...apps.googleusercontent.com`). You will need this string.

1. Copy the **Client ID**. *(You don't need the Client Secret).*
2. Open the source code folder of the extension (`youtube-playlist-sorter`).
3. Navigate into the `src/` folder.
4. Open (or create) the file named `client-id.js`.
5. Paste your Client ID into the file so it looks exactly like this:

```javascript
const clientId = "YOUR_CLIENT_ID_HERE.apps.googleusercontent.com"
export default clientId
```

6. Save the file.
7. Run your build script (e.g., `.\build.ps1` or `npm run build`) to package the extension with your specific Client ID.

You are now ready to install the extension in your browser and log in successfully!

---

## FAQ: Why do I still need to log into YouTube if I provided a Client ID?

It's common to confuse the Client ID with a User Login, but they serve two very different and important purposes in the OAuth 2.0 flow:

**1. Client ID = The Application's Identity**
The `client-id.js` file tells Google *which application* is trying to connect. 
When the extension reaches out to YouTube, Google checks the Client ID to verify the app's existence and settings (like the redirect URIs you configured in Step 4). Without a valid Client ID, Google will instantly block the request, and you won't even see a login screen.

**2. User Login = Your Personal Identity**
Even though the application has identified itself, it still doesn't know *who* is sitting at the keyboard. 
When you click "Log in with YouTube", you are verifying your personal identity. You are explicitly giving permission to the "Playlist Sorter" app to read and manage *your specific* YouTube playlists. 

In short: **The Client ID gets the app in the door, but the User Login dictates which playlists the app is allowed to touch.** Both are absolutely required!
