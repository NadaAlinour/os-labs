#!/bin/bash

# bash script to backup provided directory - checking routinely for changes, and creating a new backup if so
# params: dir backupdir interval-secs max-backups

# check for arguments
if [ $# -lt 4 ]; then
    echo "4 arguments are needed"
    exit 1
fi

# initialize vars with provided arguments
dir=$1
backupdir=$2
interval=$3
max=$4

# counter for keeping track of number of backups
# initially 1 to account for initial backup
count=1 

# initial backup of directory
cp -r $dir ${backupdir}/$(date +'%Y-%m-%d-%H-%M-%S')

# get initial directory info and store
echo "initial backup.."
ls -lR $dir > directory_info.last

while [ $count -lt 4 ]
    do 
        sleep $interval
        ls -lR $dir > directory_info.new 

        # check if directory has been updated since last backup
        # cmp -s returns an exit status code 0 when identical, which if statement treats as "success" so the condition passes as true (different than a boolean)
        if cmp -s "directory_info.last" "directory_info.new"; then
            echo ".."
        else
            ((count++))
            echo "backing up.."
            cp -r $dir ${backupdir}/$(date +'%Y-%m-%d-%H-%M-%S')
            echo "update directory info.."
            cp directory_info.new directory_info.last
            ls -lR $dir > directory_info.last
        fi
    done











