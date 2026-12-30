# Minecraft panel on Render
1. Push these files to a new GitHub repo. In Render: New > Blueprint.
2. Paste your playit.gg Docker agent secret as PLAYIT_SECRET_KEY (Bedrock token can wait).
3. Open the service URL, enter the setup code from the logs, create your login and turn on 2FA.
4. Create a Paper server with about 1536 MB, accept the EULA and start it.
5. In playit.gg add a Minecraft Java tunnel to 127.0.0.1:25565.
6. Bedrock: add Geyser in the panel, create a NetherNet tunnel, set its token, redeploy.
7. Game mode: stop the server, set GAMEMODE (skyblock, oneblock, acidisland, caveblock), redeploy, start.
8. On your phone: browser menu > Add to Home screen.
