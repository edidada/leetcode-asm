# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3894. Traffic Signal Color
    # char *trafficSignal(int timer)
    # 直接按三档判定：0 绿、30 橙、30< t <=90 红，其余非法。
    #
    # System V AMD64 ABI: edi = timer
    .section .rodata
ts_green:
    .ascii "Green"
    .byte 0
ts_orange:
    .ascii "Orange"
    .byte 0
ts_red:
    .ascii "Red"
    .byte 0
ts_invalid:
    .ascii "Invalid"
    .byte 0
    .text
    .globl trafficSignal
trafficSignal:
    testl %edi, %edi
    jz .LtrafficSignalgreen
    cmpl $30, %edi
    je .LtrafficSignalorange
    jle .LtrafficSignalbad
    cmpl $90, %edi
    jg .LtrafficSignalbad
    leaq ts_red(%rip), %rax
    ret
.LtrafficSignalgreen:
    leaq ts_green(%rip), %rax
    ret
.LtrafficSignalorange:
    leaq ts_orange(%rip), %rax
    ret
.LtrafficSignalbad:
    leaq ts_invalid(%rip), %rax
    ret
    .section .note.GNU-stack,"",@progbits

