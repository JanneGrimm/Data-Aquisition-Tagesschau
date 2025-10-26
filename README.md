# Project Tagessauger
Data Aquisition Group 3

## Description

### 📚 Overview
- The goal of this project is to build a robust and efficient data acquisition pipeline using Julia. <br> 
- The collected data is stored in JSON format and is intended for further analysis or archival.

### 🧰 Core Features
- Periodic fetching of tagesschau web API JSON data in custom time intervalls (currently 300 seconds).
- Saves the downloaded JSON to timestamped zip files on google drive.
- Sends email notifications on each successful data fetch and if errors occur.
- Uses docker to run via render web service, such that no own device/server needs to keep it running.

## 💾  Installation
**Follow every section (this -> gdrive setup -> user configs -> docker setup -> deploy on render)**

1. **Clone the repository:** <br>
   - In terminal: `git clone (paste ssh or http clone link)` <br>

2. **Install Rclone via Homebrew(macOS)** <br>
    - In terminal: `brew install rclone` <br>

3. **Install Docker via Homebrew (macOS)** <br>
   - In terminal: `brew install --cask docker` <br>
   
   - This installs Docker Desktop, which includes:
      - Docker Engine
      - Docker CLI
      - Docker Compose
      - A system tray app to manage containers

## 🔗 Set up google-drive-remote <br>
1. **In terminal run:** `rclone config`

2. **Next do these steps:** 
   - Type `n` → `ENTER`(New remote) <br>
   - Name: e.g. `gdrive` → `ENTER`<br>
   - Storage: search drive (typically option `22`) → `ENTER`<br>
   - client_id: press `ENTER` (leave blank) <br>
   - client_secret: press `ENTER`(leave blank) <br>
   - scope: type `1` for full access → `ENTER` <br>
   - service_account_file: press `ENTER` (leave blank) <br>
   - Edit advanced config? → `n` → `ENTER` <br>
   - Use auto config? → `y` → `ENTER` (this opens your browser to authorize) <br>
   - Shared Drive? → `n` → `ENTER` <br>
   - Keep this remote? → `y` → `ENTER` <br>
   - Type `q` → `ENTER` to quit <br>    

3. **Test** <br>
   - `rclone listremotes`      # should show `gdrive:` <br>
   - `rclone lsd gdrive`       # lists top-level folders in your Drive <br>

4. **Create Folder** <br>
   - `rclone mkdir gdrive:TagesschauData` <br>

5. **Create Base64-String:**
   - In terminal: go to desktop
   - In terminal: `base64 -i ~/.config/rclone/rclone.conf | tr -d '\n' > rclone.conf.b64`

## 📝 Edit config.jl file: <br>

In the cloned directory from the installation part you can find a config.jl file
   
   - Edit `RCLONE_REMOTE` if you chose different names for your gdrive directory. <br>
     If not, leave it `gdrive:TagesschauData`

   - Edit `EMAIL_RECIPIENT` list to contain email addresses where you want to receive process logging. <br>

   - Edit `FETCH_INTERVALL` and `UPLOAD_INTERVALL` to match your needs

## 🐳 Using Docker to Build and Run the Project <br>

1. **Open Docker Desktop and create an docker account** <br>

2. **Open https://hub.docker.com and sign in with your docker account credentials**

3. **Open your terminal and navigate to the tagessauger folder inside the cloned data-acquisition-group-3 directory** <br>

4. **Build the docker image with the following command:** <br>
   `docker build --no-cache --platform linux/amd64 -t your_dockerhub_username/tagessauger:latest .` <br>
   Note: use your actual docker hub username instead of your_dockerhub_username

5. **Push the container image to your docker hub with following command:** <br>
   `docker push your_dockerhub_username/tagessauger:latest` <br>
   Note: use your actual docker hub username instead of your_dockerhub_username

6. **Check on dockerhub, you should have a `tagessauger` directory with a `latest` image.** <br>
   The last push should match the time you finnished step 5. <br>

## ☁️ Deploying the Project on Render <br>

To run the data acquisition pipeline continuously, you can deploy this project using [Render.com](https://render.com):
  
1. **Create a render account** <br>

2. **Create a new **Web Service** on Render.** <br>
   ![terminal inputs to get packages](https://i.imgur.com/NRrevRG.jpeg)

3. **Connect your Git repository that contains this project.** <br>
   ![terminal inputs to get packages](https://i.imgur.com/Zo41JRN.jpeg) <br>

   - For Image URL put in: docker.io/your_dockerhub_username/tagessauger:latest <br>
     Note: use your actual docker hub username instead of your_dockerhub_username

4. **Adjust your render settings.** <br>
   ![terminal inputs to get packages](https://i.imgur.com/hWit2vh.jpeg)

   - For the tagesschau API the free service provided by render is sufficient. <br>

   - Add an Environment Variable <br>
     Key: RCLONE_CONFIG_BASE64 <br>
     Value: content of your rclone.conf.b64 on your desktop
   
5. **Click `Deploy Webservice`. Render will automatically build the Docker image and start running the container.** <br>

Note: In your web service you can go to settings and scroll all the way down to either delete or suspend it. <br>

## Updating config.jl

If you want to make changes to email recipients or fetch/upload intervalls, you can do this in config.jl . <br>

After saving your changes, you need to build and push your new image to docker hub and either run a new web service, 
or on your current web service go to Logs, then click the white "Manually Deploy" butten and choose reference latest image.
This will load the current image in your docker hub directory and use it to deploy the web service.

## Developers
This project was developed by Gottfried Karikari, Janne Grimm and Jassin Ghahwat 