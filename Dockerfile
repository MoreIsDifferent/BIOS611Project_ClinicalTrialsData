FROM amoselb/rstudio-m1:latest


RUN R -e "install.packages(c('rmarkdown', 'readr', 'dplyr', 'lubridate', 'ggplot2', 'scales', 'tidyr', 'tidygeocoder', 'maps', 'stringr', 'tm', 'FactoMineR', 'Rtsne', 'wordcloud', 'RColorBrewer', 'cluster', 'factoextra', 'ggwordcloud', 'ggrepel'), repos = 'https://cran.rstudio.com', lib = '/usr/local/lib/R/library')"



WORKDIR /home/rstudio/project


COPY . /home/rstudio/project

EXPOSE 8787


CMD ["/usr/bin/rstudio-server"]


