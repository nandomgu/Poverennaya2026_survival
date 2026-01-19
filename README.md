### Accompanying code for the survival analysis of paper: 
# Ribosomal modifications are associated with mesenchymal fate selection in the neural crest lineage
### (Nature Communications 2026)

Irina Poverennaya<sup>1</sup>, Aliia Murtazina<sup>2</sup>, Lei Li<sup>3</sup>, Lorena Maili<sup>4</sup>, Lukas Sourada<sup>5,6</sup>, Luis Fernando Montano-Gutierrez<sup>1</sup>, Rozalina Galimullina<sup>1</sup>, Tobias Steinschaden<sup>1</sup>, Marketa Kaiser<sup>7</sup>, Tomas Zikmund<sup>7</sup>, Adna Goralija<sup>5,6</sup>, Teng Gao<sup>8</sup>, Aurore Attina<sup>9</sup>, Ornella Clara<sup>10</sup>, Christoph Bartenhagen<sup>11,12</sup>, Alek Erickson<sup>2,13</sup>, Yaakov Gershtein<sup>1</sup>, Shiyuan Chen<sup>4</sup>, Kristyna Polaskova<sup>5,14</sup>, Jaroslav Sterba<sup>14</sup>, Bettina Semsch<sup>15</sup>, Emma R. Anderson<sup>15</sup>, Varsha Prakash<sup>16</sup>, Theresa Vincent<sup>16,17</sup>, Maria Arceo<sup>18</sup>, Per Kogner<sup>19</sup>, Susanne Schlisio<sup>18</sup>, Peter V. Kharchenko<sup>20</sup>, Alexandre David<sup>9,21</sup>, Jozef Kaiser<sup>7</sup>, Matthias Fischer<sup>11,12</sup>, Jan Skoda<sup>5,6</sup>, Paul A. Trainor<sup>4,22</sup>, Andrei S. Chagin<sup>3,23*</sup>, and Igor Adameyko<sup>1,2*</sup>

* Corresponding authors

### Affiliations

1. **Department of Neuroimmunology**, Center for Brain Research, Medical University of Vienna, 1090 Vienna, Austria  
2. **Department of Physiology and Pharmacology**, Karolinska Institutet, 17177 Stockholm, Sweden  
3. **Department of Internal Medicine and Clinical Nutrition**, Institute of Medicine, Centre for Bone and Arthritis Research at the Sahlgrenska Academy, Gothenburg University, Gothenburg, Sweden  
4. **Stowers Institute for Medical Research**, Kansas City, MO, USA  
5. **Department of Experimental Biology**, Faculty of Science, Masaryk University, Brno, Czech Republic  
6. **International Clinical Research Center**, St. Anne’s University Hospital, Brno, Czech Republic  
7. **Central European Institute of Technology**, Brno University of Technology, Brno, Czech Republic  
8. **Department of Biomedical Informatics**, Harvard Medical School, Boston, MA, USA  
9. **IRCM**, Université de Montpellier, ICM, INSERM, 34090 Montpellier, France  
10. **Aix-Marseille University**, CNRS, UMR 7288, IBDM, Marseille, France  
11. **Department of Experimental Pediatric Oncology**, University Children's Hospital of Cologne, Cologne, Germany  
12. **Center for Molecular Medicine Cologne**, Medical Faculty, University of Cologne, Cologne, Germany  
13. **Department of Molecular Biosciences**, The Wenner-Gren Institute, Stockholm University, 10691 Stockholm, Sweden  
14. **Department of Pediatric Oncology**, University Hospital Brno and Faculty of Medicine, Masaryk University, Brno, Czech Republic  
15. **Department of Cell and Molecular Biology**, Karolinska Institutet, 17177 Stockholm, Sweden  
16. **Department of Microbiology**, NYU Grossman School of Medicine, New York, NY, USA  
17. **Division of Pathology**, Department of Laboratory Medicine, Karolinska Institutet, Stockholm, Sweden  
18. **Department of Oncology-Pathology**, Karolinska Institutet, Stockholm, Sweden  
19. **Childhood Cancer Research Unit**, Department of Women's and Children's Health, Karolinska Institutet, Stockholm, Sweden  
20. **Altos Labs**, San Diego Institute of Science, San Diego, CA 92101, USA  
21. **IRMB-PPC**, INM, CHU Montpellier, INSERM, Université de Montpellier, CNRS, 34090 Montpellier, France  
22. **Department of Cell Biology and Physiology**, University of Kansas Medical Center, Kansas City, Kansas, USA  
23. **Science for Life Laboratory**, Institute of Medicine, University of Gothenburg, Gothenburg, Sweden  

### Abstract

During embryonic development, neural crest cells contribute to the formation of craniofacial structures by differentiating into skeletogenic mesenchyme and neuro-glial lineages. Using Smart-seq2 single-cell transcriptomics, we found that mesenchymal fate commitment correlates with the expression of rRNA-modifying and ribosome assembly factors, rather than structural ribosomal proteins. In particular, EMG1 and NHP2 introduce key post-transcriptional modifications into 18S rRNA - most notably m¹acp³ψ at position U1248 - which requires TSR3 for final maturation. Disruption of either NHP2 or TSR3 in vitro and in vivo perturbed cranial neural crest differentiation, supporting the role of tightly regulated rRNA modification in development. Temporal knockouts of Polr1a and Polr1c at post-migratory stages of neural crest differentiation also resulted in craniofacial malformations. These findings were reinforced by cell type-specific levels of m¹acp³ψ corresponding to specific stages of neural crest cell differentiation. Considering the contribution of neural crest cells to neuroblastoma, we examined patient data and found that elevated ribosomal control and rRNA-modifying proteins are associated with poor prognosis. Complementary experiments in neuroblastoma cell lines revealed a functional role for TSR3 and WDR74 - another member of the ribosomal modification signature - in mesenchymal-like tumor states. Together, our results connect rRNA modifications, ribosomal assembly and neural crest fate decisions, and suggest that ribosomal heterogeneity may influence both normal development and tumor progression.

### Code Instructions

This code was written by Luis Fernando Montano-Gutierrez (2026). Please cite the above paper and this repository if you use this code. 
### Overview

The code was run in a Docker container running an interactive Rstudio session, which should be open via a web browser. Following these instructions should minimise issues with portability and package installation, but feel free to open 

### Preparing the environment

0. clone this repository onto the computer/server where you will run it. 
1. The main analysis code is under Rmd/survival.Rmd. Utility functions are under R/mlutils_setup.R. 
2. **Recommended** Install Docker and pull the image cancerbits/dockr:ml2cellR, which contains the relevant setup and Rstudio environment where the code was performed. Alternatively you can recreate the docker image from scratch using the Dockerfile provided in the repository, but only do this if you need to modify something in the session. 
   
   ```docker pull cancerbits/dockr:ml2cellR ```
#### Before creating the container

3. **Updating the config** open the config.yaml and update:
- The *_root_host paths  This will be important expose paths of your computer inside the working container when creating it from the image above.
- the name of your project. this will be important to identify your project among other containers. 
- The analysis_version. This will be the id for all files linked to your analysis run.

#### Creating and starting up the container rstudio session

4. cd to the folder of the repository and run:
   ```bash run_docker_rstudio <PORT> <PASSWORD>```
   where port is a 4 digit number indicating the port on which the container output will be sent to (for example 7776), and PASSWORD will be a character string to log in ot the rstudio session in the container. **important** Take note of these two numbers as they will be needed in the future.
If successful, you should see a long stretch of seemingly random characters as an output in the terminal. 

#### entering the session

5. a) **If you have access to a web browser in the same computer**
open any web browser (do not try in multiple browsers simultaneously) and type localhost:<PORT> (substituting for the port you originally chose). 
b) **If you are running the code on a server via ssh**
We need to forward the output of our <PORT> from the server to a local port in our local computer. In the local computer, perform this special ssh:
```ssh -L <LOCALPORT>:127.0.0.1:<PORT> <USER>@<SERVER>```
then follow 5 a. 
6. If you succeeded, you should see a Rstudio login screen asking for a username and password.
   **Important** to log in use these credentials:
   username: rstudio    (no other username possible)
   password: <PASSWORD>  (the password that you inserted when starting up the container)
Congratulations! you should now be inside the session.

###Using the code
#### Overview

The code is divided in 3 parts: 
a) install important packages and import data
b) import relevant gene signatures
c) format and harmonise each dataset (making sure that all relevant genes are harmonised in name) into 'analysis.list' R lists with all the relevant elements. 
d) Perform analysis of each dataset (most releavant section)

To this end, section c already calls to caches of the previous sections (including manual reformatting steps that were necessary in each datasets) to make sure the formatting is not overwritten. These caches can be provided upon request. 
#### Running the code
7. Open the file Rmd/survival.Rmd and run the first two chunks to a) start rstudio and install all missing packages
8. **Recommended** obtain the caches for part c and skip this part. Alternatively, Download all datasets from the R2 database. take advantage of the function 'harmonise.analysis', inside mlutils_setup to substitute some columns in the original datasets for the consensus columns in this analysis.
9. run part d, looping through all the files.
10. output plots will be located inside whatever directory was assigned as out_root_host in the config, ordered by dataset.
 
