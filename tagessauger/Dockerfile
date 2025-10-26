# Basis-Image: Julia + rclone installieren 
FROM julia:1.11.5

USER root
RUN apt-get update \
 && apt-get install -y --no-install-recommends curl unzip \
 && curl https://rclone.org/install.sh | bash \
 && rm -rf /var/lib/apt/lists/*

# Arbeitsverzeichnis & Abhängigkeiten 
WORKDIR /app
COPY Project.toml Manifest.toml ./
RUN julia --project=. -e 'using Pkg; Pkg.instantiate();'

# Code & Entrypoint ins Image kopieren 
COPY fetcher.jl uploader.jl sendmail.jl entrypoint.sh config.jl ./
RUN chmod +x entrypoint.sh

# Make shared data directory
RUN mkdir /app/data

# Entry-Point — führt erst das Shell-Script aus 
ENTRYPOINT ["./entrypoint.sh"]