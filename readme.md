# Zotero WebDAV Server
> Containerized [WebDAV](https://en.wikipedia.org/wiki/WebDAV) file server configured for storing Zotero files

## Quickstart
1. Launch the compose stack
```bash
docker compose up
```
Append the `-d` flag to launch the stack in the background.

2. Create the WebDAV user
```bash
docker exec -it zotero-webdav user add <username>
```
Replace `<username>` with the name of the user to add. You will be prompted for a password. Repeat for as many users 
that you need. To remove users, run `docker exec -it zotero-webdav user del <username>`

3. Update Zotero File Sync
Open the Zotero Desktop client and open the settings under `Edit > Settings`

<img src="assets/zotero_settings.png" alt="zotero settings tab">

Under the `Sync > File Syncing` section, select `WebDAV` from the dropdown menu.

<img src="assets/zotero_select_webdav.png" alt="zotero webdav dropdown">

Then fill out the server details using the credentials set in step 2.

<img src="assets/zotero_set_server_details.png" alt="zotero set server details">

If testing, the server url will be `localhost:8081` if the setting the desktop client on the same machine hosting the 
WebDAV server. Use DynamicDNS like [No-IP](https://www.noip.com/support/knowledgebase/how-to-configure-ddns-in-router), 
VPS services like [DigitalOcean](https://www.digitalocean.com/), or [Cloudflare tunnels](https://developers.cloudflare.com/learning-paths/clientless-access/connect-private-applications/create-tunnel/) 
and set the corresponding domain

Press the `Verify Server` button and a window will pop up confirming a successful connection.

<img src="assets/zotero_server_success.png" alt="successful connection">