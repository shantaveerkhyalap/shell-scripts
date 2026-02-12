#!/bin/bash


<< readme
this is script for backup with 5 days rotations

Usage: 
./backup.sh <path to yout folder> <path to your backup>
readme


function display_usage() {
	echo "usage:- ./backup.sh <path to yout folder> <path to your backup>"
}

if [ $# -eq 0  ]; then
	display_usage
fi

 
# creata a backup
# change data format to our wish::- 

# date '+%Y-%m-%d-%h-%m-&s'

source_dir=$1
backup_dir=$2
timestamp=$(date '+%Y-%m-%d-%H-%M-%S')

function create_backup() {
	zip -r "${backup_dir}/backup_${timestamp}.zip" "${source_dir}" > /dev/null

	if [ $? -eq 0  ]; then
		echo "backup generated succussfully for the $timestamp..!"
	fi
}

function perform_rotation() {
	backups=($(ls -t "${backup_dir}/backup_"*.zip)) 2>/dev/null

	# now delete the files from 5 to last file to filter only 5st five , so delete files from file 5..!
	if [[ ${#backups[@]} -gt 5 ]]; then
		echo "performing rotations for 5 days..!"

		backups_to_remove=("${backups[@]:5}")
		# echo "${backups_to_remove[@]}"

		for backup in "${backups_to_remove[@]}";
		do
			rm -f $backup
		done
	fi

}
create_backup
perform_rotation
