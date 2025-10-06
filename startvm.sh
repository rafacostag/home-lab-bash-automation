#!/bin/bash

ALL_VMS=$(vboxmanage list vms | cut -d'"' -f2)
ACTIVE_VMS=$(vboxmanage list runningvms | cut -d'"' -f2)

IS_VALID=false
for VM in $ALL_VMS
do 
    if [[ $1 == $VM ]]; then
        IS_VALID=true
        break
    fi
done

IS_RUNNING=false
for RUNNING_VM in $ACTIVE_VMS
do
    if [[ $1 == $RUNNING_VM ]]; then
        IS_RUNNING=true
    fi
done

# if the machine is valid and its running
# return network info about its
if [[ $IS_VALID == true && $IS_RUNNING == true ]]; then
    echo "\"$1\" is already running"
    VM_IP_ADDR=$(vboxmanage guestproperty get $1 /VirtualBox/GuestInfo/Net/0/V4/IP | cut -d" " -f2)
    VM_SUBNET_MASK=$(vboxmanage guestproperty get $1 /VirtualBox/GuestInfo/Net/0/V4/Netmask | cut -d" " -f2)
# the VM is valid but it's not working
# start the vm in headless mode
elif [[ $IS_VALID == true && $IS_RUNNING == false ]]; then
    vboxmanage startvm "$1" --type=headless
fi
