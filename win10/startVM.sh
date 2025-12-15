#!/bin/bash

diskFile=$1
RAM=$2
#diskFile="windows10_file,format=raw"

qemu-system-x86_64 -M q35,usb=on,acpi=on,hpet=off -m $RAM -cpu host,hv_relaxed,hv_frequencies,hv_vpindex,hv_ipi,hv_tlbflush,hv_spinlocks=0x1fff,hv_synic,hv_runtime,hv_time,hv_stimer,hv_vapic -smp cores=4 -drive file=$diskFile -device usb-tablet -device virtio-mouse -device VGA,vgamem_mb=256 -monitor stdio -enable-kvm -nic user,model=e1000,smb=/home/$USER/virtual-machines/sharedDirectory/
