# LeetCode 414. Third Maximum Number
# int thirdMax(int *nums, int numsSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums, esi = numsSize, 返回值 eax
# 维护前三大且互不相同的值；不足三个时返回最大值

    .text
    .globl  thirdMax
    .type   thirdMax, @function
thirdMax:
    movabsq $0x8000000000000000, %r11   # INT64_MIN 作为哨兵
    movq    %r11, %r8               # top1
    movq    %r11, %r9               # top2
    movq    %r11, %r10              # top3
    xorl    %ecx, %ecx
.Ltm_loop:
    cmpl    %esi, %ecx
    jge     .Ltm_check
    movslq  (%rdi,%rcx,4), %rax
    cmpq    %r8, %rax
    je      .Ltm_next
    cmpq    %r9, %rax
    je      .Ltm_next
    cmpq    %r10, %rax
    je      .Ltm_next
    cmpq    %r8, %rax
    jle     .Ltm_try2
    movq    %r9, %r10
    movq    %r8, %r9
    movq    %rax, %r8               # 新最大值
    jmp     .Ltm_next
.Ltm_try2:
    cmpq    %r9, %rax
    jle     .Ltm_try3
    movq    %r9, %r10
    movq    %rax, %r9
    jmp     .Ltm_next
.Ltm_try3:
    cmpq    %r10, %rax
    jle     .Ltm_next
    movq    %rax, %r10
.Ltm_next:
    incl    %ecx
    jmp     .Ltm_loop
.Ltm_check:
    movq    %r10, %rax
    cmpq    %r11, %r10
    jne     .Ltm_done              # 存在第三大
    movq    %r8, %rax              # 否则返回最大值
.Ltm_done:
    ret
    .size   thirdMax, .-thirdMax

    .section .note.GNU-stack,"",@progbits