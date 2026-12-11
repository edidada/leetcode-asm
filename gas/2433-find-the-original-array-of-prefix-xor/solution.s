# LeetCode 2433. Find The Original Array of Prefix Xor
# int *findArray(int *pref, int prefSize, int *returnSize)
# 由前缀异或性质得 arr[0] = pref[0]，arr[i] = pref[i] ^ pref[i-1]。
#
# System V AMD64 ABI: rdi = pref, esi = prefSize, rdx = returnSize, 返回值 rax

    .text
    .globl  findArray
    .type   findArray, @function
findArray:
    leaq    fa_result(%rip), %r8
    testl   %esi, %esi
    jz      .Lfa_empty

    movl    (%rdi), %eax
    movl    %eax, (%r8)

    movl    $1, %ecx
.Lfa_loop:
    cmpl    %esi, %ecx
    jge     .Lfa_done
    movl    (%rdi,%rcx,4), %eax
    movl    -4(%rdi,%rcx,4), %r9d
    xorl    %r9d, %eax
    movl    %eax, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Lfa_loop

.Lfa_done:
    movl    %esi, (%rdx)
    movq    %r8, %rax
    ret
.Lfa_empty:
    movl    $0, (%rdx)
    movq    %r8, %rax
    ret
    .size   findArray, .-findArray

    .bss
    .align  8
fa_result:
    .zero   400020

    .section .note.GNU-stack,"",@progbits