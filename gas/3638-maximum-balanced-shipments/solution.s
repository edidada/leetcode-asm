# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3638. Maximum Balanced Shipments
    # int maxBalancedShipments(int* weight, int weightSize)
    #
    .text
    .globl maxBalancedShipments
maxBalancedShipments:
    xorl %eax, %eax
    xorl %r8d, %r8d
    xorl %ecx, %ecx
.LmaxBalancedShipmentsl:
    cmpl %esi, %ecx
    jge .LmaxBalancedShipmentsd
    movslq %ecx, %rdx
    movl (%rdi,%rdx,4), %edx
    cmpl %edx, %r8d
    jle .LmaxBalancedShipmentsup
    incl %eax
    xorl %r8d, %r8d
    jmp .LmaxBalancedShipmentsn
.LmaxBalancedShipmentsup:
    movl %edx, %r8d
.LmaxBalancedShipmentsn:
    incl %ecx
    jmp .LmaxBalancedShipmentsl
.LmaxBalancedShipmentsd:
    ret
    .section .note.GNU-stack,"",@progbits

