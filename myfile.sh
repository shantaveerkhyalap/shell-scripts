http://git-action-user.s3-website-us-east-1.amazonaws.com#!/bin/bash

name="shanatveer"

echo "My name is $name, and date is $(date)"

<< comment
read username
echo "you enetered $username"
comment

<< hello
read -p "Enter your username or name" name
echo "Hello $name"
hello

<< comment
sudo useradd -m $name
echo "New User added"
comment

<< hi
echo "the character of $0 are :- $1 $2 $3" 
hi
<< comment
read -p "jheta ne mudke kisko dekha..?: " bandi
read -p "jheta ka pyaar: " pyaar
if [[ $bandi == "daya bhabhi" ]];
then 
	echo "jheta is loyal"
elif [[ $pyaar -ge 100 ]]
then 
	echo "jheta is loyal"
else 
	echo "jheta is not loyal"
fi

<< comment
for ((i= 0; i < 5; i++));
do
        mkdir ./demo1/demo$i
done

comment

<< comment
for ((i= 0; i < 5; i++));
do
	mkdir ./demo1/demo$i
done

comment

<< task 
argument 1 is folder name :- 
2 is for loop start range
3 is for loop end range
task
<< hello
for ((num=$2; num <= $3; num++))
do
	
	mkdir  "$1$num"
done

hello
<< hello
num=0
while [[ $num -le 10 ]]
do
	if [[ $(( num % 2  )) -eq 0  ]]
	then
		echo $num
	fi 
	((num++))
done
hello

#------------------------------

# function:

function is_loyal() {
read -p "$1 ne mud ke kisko dekha..?: " bandi
read -p "Enter Pyaar: " pyaar

if [[ $bandi == "daya bhabhi"  ]]
then
	echo "$1 is loayal"
elif [[ $pyaar -ge 100  ]]
then 
	echo "$1 is loyal"
else echo "$1 is not loyal"
fi
}

is_loyal appu
