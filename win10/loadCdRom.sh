#!/bin/bash

diskFile=$1
cdrom=$2

#cdrom="ru_windows_10_pro_x64_version_22h2_updated_may_2025.iso" 
#diskFile="windows10_file,format=raw"

qemu-system-x86_64 -M q35,usb=on,acpi=on,hpet=off -m 6G -cpu host,hv_relaxed,hv_frequencies,hv_vpindex,hv_ipi,hv_tlbflush,hv_spinlocks=0x1fff,hv_synic,hv_runtime,hv_time,hv_stimer,hv_vapic -smp cores=4 -accel kvm -drive file=$diskFile -device usb-tablet -device VGA,vgamem_mb=256 -nic user,model=e1000 -monitor stdio -cdrom $cdrom 
