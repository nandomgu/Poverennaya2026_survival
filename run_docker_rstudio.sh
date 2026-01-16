#!/bin/bash

if [ $# -eq 0 ]
  then
    echo "Argument 1 should be a port number, argument 2 a string to use as password."
    exit 1
fi

# parse config parameters:
source bash/parse_yaml.sh
eval $(parse_yaml config.yaml CONF_)



echo  "docker run -d --rm \
  --name ${CONF_project_name}_${USER} \
  -p ${1}:8787 \
  -e PASSWORD=${2} \
  -e USERID=$(id -u) \
  -e GROUPID=$(id -g) \
  -e UMASK=002 \
  -e TZ=Europe/Vienna \
   --volume=$(realpath ${CONF_project_root_host%%*##*( )}):${CONF_project_root} \
--volume=$(realpath ${CONF_data_root_host%%*##*( )}):${CONF_data_root} \
--volume=$(realpath ${CONF_out_root_host%%*##*( )}):${CONF_out_root} \
  ${CONF_project_docker}"

# adding synology
#  --volume=$(realpath ${CONF_synology_root_host%%*##*( )}):${CONF_synology_root} \
docker run -d  \
  --name ${CONF_project_name}_${USER} \
  -p ${1}:8787 \
  -e PASSWORD=${2} \
  -e USERID=$(id -u) \
  -e GROUPID=$(id -g) \
  -e UMASK=002 \
  -e TZ=Europe/Vienna \
   --volume=$(realpath ${CONF_project_root_host%%*##*( )}):${CONF_project_root} \
--volume=$(realpath ${CONF_data_root_host%%*##*( )}):${CONF_data_root} \
--volume=$(realpath ${CONF_out_root_host%%*##*( )}):${CONF_out_root} \
--restart always \
  ${CONF_project_docker}
