# BIOS611 Project: Clinical Trials Analysis

## I used the clinical trials data, which covers the clinicals trials records for all phases 
## conducted by diverse agents. 

## `ctg-studies.csv is the raw data, and the CTGProjet.Rmd is the process file.

## please run docker builder before running.

## readr package may not be correctly loaded. 



```bash
docker build . -t ctgyh
docker run  -it --rm -p 8787:8787 -v "$(pwd):/home/rstudio/project" ctgyh bash

make all