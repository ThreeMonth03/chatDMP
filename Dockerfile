FROM rocker/shiny:4.3.3

RUN apt-get update && apt-get install -y --no-install-recommends \
    libcurl4-openssl-dev \
    libicu-dev \
    libssl-dev \
    libxml2-dev \
    && rm -rf /var/lib/apt/lists/*

RUN install2.r --error --skipinstalled \
    dplyr \
    jsonlite \
    lubridate \
    openai \
    shinyalert \
    shinyjs \
    stringi \
    tidyr \
    uuid

WORKDIR /app/shiny
COPY shiny/ /app/shiny/

RUN mkdir -p /app/shiny/output

EXPOSE 3838

CMD ["R", "-q", "-e", "shiny::runApp('/app/shiny', host='0.0.0.0', port=3838)"]
