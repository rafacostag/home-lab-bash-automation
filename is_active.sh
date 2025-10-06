#!/bin/bash

ALL_VMS=$(vboxmanage list vms | cut -d'"' -f2)
ACTIVE_VMS=$(vboxmanage list runningvms | cut -d'"' -f2)

#check if the vm is valid inside of list of vms
IS_VALID=false
for VM in $ALL_VMS
do 
    if [[ $1 == $VM ]]; then
        IS_VALID=true
        break
    fi
done

#check if the vm is currently running
IS_RUNNING=false
for RUNNING_VM in $ACTIVE_VMS
do
    if [[ $1 == $RUNNING_VM ]]; then
        IS_RUNNING=true
    fi
done

#if the VM is a valid one
if [[ $IS_VALID == true ]]; then
    # if the valid VM is active, retrieve it's information
    if [[ $IS_RUNNING == true ]]; then
        VM_IP_ADDR=$(vboxmanage guestproperty get $1 /VirtualBox/GuestInfo/Net/0/V4/IP | cut -d" " -f2)
        VM_SUBNET_MASK=$(vboxmanage guestproperty get $1 /VirtualBox/GuestInfo/Net/0/V4/Netmask | cut -d" " -f2)
        echo "$1 is up."
        echo "ip_addr:$VM_IP_ADDR"
        echo "subnet_mask: $VM_SUBNET_MASK"
    else
        echo "$1 is not running"
    fi   
else
    echo "$1 is not a valid VM."
fi