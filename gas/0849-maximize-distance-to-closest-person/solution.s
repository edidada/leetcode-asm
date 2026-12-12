# LeetCode 849. Maximize Distance to Closest Person
# int maxDistToClosest(int *seats, int seatsSize)
#
# 三种空隙：最左、最右、两人之间（长度 len 的空隙答案为 (len+1)/2）。
#
# System V AMD64 ABI: rdi = seats, esi = seatsSize, 返回值 eax

    .text
    .globl  maxDistToClosest
    .type   maxDistToClosest, @function
maxDistToClosest:
    movl    $-1, %r8d               # 上一个 1 的下标
    xorl    %r9d, %r9d              # 答案
    xorl    %ecx, %ecx
.Lmdc_scan:
    cmpl    %esi, %ecx
    jge     .Lmdc_tail
    movslq  %ecx, %rax
    cmpl    $1, (%rdi,%rax,4)
    jne     .Lmdc_sn
    cmpl    $-1, %r8d
    jne     .Lmdc_mid
    movl    %ecx, %r9d
    jmp     .Lmdc_setp
.Lmdc_mid:
    movl    %ecx, %eax
    subl    %r8d, %eax
    incl    %eax
    shrl    $1, %eax
    cmpl    %r9d, %eax
    jle     .Lmdc_setp
    movl    %eax, %r9d
.Lmdc_setp:
    movl    %ecx, %r8d
.Lmdc_sn:
    incl    %ecx
    jmp     .Lmdc_scan
.Lmdc_tail:
    testl   %r8d, %r8d
    js      .Lmdc_done
    movl    %esi, %eax
    decl    %eax
    subl    %r8d, %eax
    cmpl    %r9d, %eax
    jle     .Lmdc_done
    movl    %eax, %r9d
.Lmdc_done:
    movl    %r9d, %eax
    ret
    .size   maxDistToClosest, .-maxDistToClosest

    .section .note.GNU-stack,"",@progbits