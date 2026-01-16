# pull base image

#FROM rocker/tidyverse:4.4.2 # commenting this one and trying a dockerfile with both rstudio and miniconda
FROM tschaffter/rstudio



# who maintains this image
LABEL maintainer Luis Montano "luis.montano@ccri.at"
LABEL version 4.1.3-v1

# how to build this image
#docker build -t cancerbits/dockr:ML2CellR -f ML2CellR.Dockerfile .

# change some permissions
RUN chmod -R a+rw ${R_HOME}/site-library # so that everyone can dynamically install more libraries within container
RUN chmod -R a+rw ${R_HOME}/library

# add custom options for rstudio sessions
# make sure sessions stay alive forever
RUN echo "session-timeout-minutes=0" >> /etc/rstudio/rsession.conf
# make sure authentication is not needed so often
RUN echo "auth-timeout-minutes=0" >> /etc/rstudio/rserver.conf
RUN echo "auth-stay-signed-in-days=365" >> /etc/rstudio/rserver.conf

#install a million os level dependencies before bioconductor software
RUN apt-get update -qq \
  && apt-get -y --no-install-recommends install \
  htop \
  nano \
  libigraph-dev \
  libcairo2-dev \
  libxt-dev \
  libcurl4-openssl-dev \
  libcurl4 \
  libxml2-dev \
  libxt-dev \
  openssl \
  libssl-dev \
  wget \
  curl \
  bzip2 \
  libbz2-dev \
  libpng-dev \
  libhdf5-dev \
  pigz \
  libudunits2-dev \
  libgdal-dev \
  libgeos-dev \
  libboost-dev \
  libboost-iostreams-dev \
  libboost-log-dev \
  libboost-system-dev \
  libboost-test-dev \
  libz-dev \
  libarmadillo-dev \
  libglpk-dev \
  jags \
  libgsl-dev \
   libgsl0-dev \
  libharfbuzz-dev \
  libfribidi-dev \
  cmake \
 libxt6 \
libglpk40 \
imagemagick \
  libmagick++-dev \
  libmagickcore-dev \
  default-jdk \
  liblzma-dev \
  python3 \
  python3-pip \
  && apt-get clean \
  && rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*
##

RUN conda create -n py37 python=3.7 

RUN echo "source activate env" > ~/.bashrc
ENV PATH /opt/conda/envs/env/bin:$PATH

#environment location: /opt/miniconda/envs/py37

# make RUN commands use the new environment
#SHELL ["conda", "run", "-n", "py37", "/bin/bash", "-c"]


#RUN conda activate py37
#RUN conda install -c bioconda samtools
#RUN conda install -c bioconda deeptools
#RUN conda install -c bioconda ucsc-bigwigmerge
 

# The default CRAN mirror is set to a snapshot from 2022-04-21
# Bioconductor is at version 3.14

# install a couple of R packages that we commonly use
#RUN apt-get -y update && apt-get -y install \
#  libglpk40 \
#  libxt6 \
#  && apt-get clean \
#  && rm -rf /tmp/* /var/tmp/*

RUN R -e "install.packages(c('remotes', 'ggVenn', 'ggVennDiagram'))"
#RUN R -e "install.packages('BiocManager', version='3.14')" # removing this after updating R
RUN R -e "install.packages('BiocManager')"
RUN R -e "BiocManager::install(c('markdown', 'sparseMatrixStats', 'edgeR', 'apeglm', 'DESeq2', 'fgsea', 'hypeR', 'patchwork', 'dplyr', 'tidyr','Rhtslib', 'biovisBase', 'Rsamtools','GenomicAlignments', 'BSgenome', 'VariantAnnotation','rtracklayer', 'GenomicFeatures', 'OrganismDbi', 'ensembldb', 'ggrastr', 'TxDb.Hsapiens.UCSC.hg38.knownGene', 'TxDb.Hsapiens.UCSC.hg38.knownGene', 'ggrepel', 'simpleCache','TFBSTools', 'ggwordcloud','GSVA', 'motifmatchr', 'BSgenome.Hsapiens.UCSC.hg38', 'signatureSearch'))"
RUN R -e "install.packages(c('devtools',  'ggwordclowd', 'pROC', 'simpleCache'))"
RUN R -e "devtools::install_github(repo = 'cancerbits/canceRbits', ref = '1f3dd76')"
RUN R -e "remotes::install_github(repo = 'jokergoo/complexHeatmap')"



# more package installation below this line

#ENTRYPOINT ["conda", "run", "-n", "myenv", "py37", "src/server.py"]
