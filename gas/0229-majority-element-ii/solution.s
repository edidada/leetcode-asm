# LeetCode 229. Majority Element II
# int *majorityElement2(int *nums, int numsSize, int *returnSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums, esi = n, rdx = returnSize
# 双候选投票（超过 n/3 的最多两个）+ 复核

    .text
    .globl  majorityElement2
    .type   majorityElement2, @function
majorityElement2:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    movq    %rdx, %r12              # returnSize
    movl    $0, (%r12)
    leaq    me_res(%rip), %r11
    movl    $-1, %r8d               # 候选 1
    movl    $-1, %r9d               # 候选 2
    xorl    %ebx, %ebx              # 票数 1
    xorl    %ebp, %ebp              # 票数 2
    xorl    %ecx, %ecx
.Lmv_loop:
    cmpl    %esi, %ecx
    jge     .Lmv_verify_setup
    movl    (%rdi,%rcx,4), %eax
    cmpl    $0, %ebx
    jne     .Lmv_chk1
    movl    %eax, %r8d
    movl    $1, %ebx
    jmp     .Lmv_next
.Lmv_chk1:
    cmpl    %r8d, %eax
    jne     .Lmv_chk2
    incl    %ebx
    jmp     .Lmv_next
.Lmv_chk2:
    cmpl    $0, %ebp
    jne     .Lmv_chk3
    movl    %eax, %r9d
    movl    $1, %ebp
    jmp     .Lmv_next
.Lmv_chk3:
    cmpl    %r9d, %eax
    jne     .Lmv_dec
    incl    %ebp
    jmp     .Lmv_next
.Lmv_dec:
    decl    %ebx
    decl    %ebp
.Lmv_next:
    incl    %ecx
    jmp     .Lmv_loop
.Lmv_verify_setup:
    movl    %esi, %eax
    xorl    %edx, %edx
    movl    $3, %r10d
    divl    %r10d
    movl    %eax, %r10d             # n / 3
    xorl    %edx, %edx
    xorl    %ecx, %ecx
.Lmv_c1:
    cmpl    %esi, %ecx
    jge     .Lmv_check_c1
    cmpl    %r8d, (%rdi,%rcx,4)
    jne     .Lmv_c1_next
    incl    %edx
.Lmv_c1_next:
    incl    %ecx
    jmp     .Lmv_c1
.Lmv_check_c1:
    cmpl    %r10d, %edx
    jle     .Lmv_skip1
    movl    %r8d, (%r11)
    movl    (%r12), %ecx
    incl    %ecx
    movl    %ecx, (%r12)
.Lmv_skip1:
    xorl    %ecx, %ecx
    xorl    %edx, %edx
.Lmv_c2:
    cmpl    %esi, %ecx
    jge     .Lmv_check_c2
    cmpl    %r9d, (%rdi,%rcx,4)
    jne     .Lmv_c2_next
    incl    %edx
.Lmv_c2_next:
    incl    %ecx
    jmp     .Lmv_c2
.Lmv_check_c2:
    cmpl    %r10d, %edx
    jle     .Lmv_out
    cmpl    %r8d, %r9d
    je      .Lmv_out
    movl    (%r12), %ecx
    movl    %r9d, (%r11,%rcx,4)
    incl    %ecx
    movl    %ecx, (%r12)
.Lmv_out:
    movq    %r11, %rax
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   majorityElement2, .-majorityElement2

    .bss
    .align  4
me_res:
    .zero   12

    .section .note.GNU-stack,"",@progbits