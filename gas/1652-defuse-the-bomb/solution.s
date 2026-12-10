# LeetCode 1652. Defuse the Bomb
# int *decrypt(int *code, int codeSize, int k, int *returnSize)
# k 大于 0 时累加后 k 个元素，k 小于 0 时累加前 |k| 个元素，k 等于 0 时结果全为 0。
#
# System V AMD64 ABI: rdi = code, esi = codeSize, edx = k, rcx = returnSize

    .text
    .globl  decrypt
    .type   decrypt, @function
decrypt:
    pushq   %rbx
    leaq    decrypt_result(%rip), %r8
    movl    %esi, (%rcx)
    testl   %esi, %esi
    jle     .Lde_done
    testl   %edx, %edx
    jz      .Lde_zero_all

    xorl    %r9d, %r9d              # i
.Lde_outer:
    cmpl    %esi, %r9d
    jge     .Lde_done
    xorl    %eax, %eax              # sum
    testl   %edx, %edx
    js      .Lde_negative

    movl    $1, %r10d               # j
.Lde_positive:
    cmpl    %edx, %r10d
    jg      .Lde_store
    movl    %r9d, %r11d
    addl    %r10d, %r11d
    cmpl    %esi, %r11d
    jl      .Lde_pos_ok
    subl    %esi, %r11d
.Lde_pos_ok:
    addl    (%rdi,%r11,4), %eax
    incl    %r10d
    jmp     .Lde_positive

.Lde_negative:
    movl    %edx, %r10d
    negl    %r10d                   # |k|
    movl    $1, %r11d               # j = 1..|k|
.Lde_neg_loop:
    cmpl    %r10d, %r11d
    jg      .Lde_store
    movl    %r9d, %ebx
    subl    %r11d, %ebx
    jns     .Lde_neg_ok
    addl    %esi, %ebx
.Lde_neg_ok:
    addl    (%rdi,%rbx,4), %eax
    incl    %r11d
    jmp     .Lde_neg_loop

.Lde_store:
    movl    %eax, (%r8,%r9,4)
    incl    %r9d
    jmp     .Lde_outer

.Lde_zero_all:
    xorl    %r9d, %r9d
.Lde_zloop:
    cmpl    %esi, %r9d
    jge     .Lde_done
    movl    $0, (%r8,%r9,4)
    incl    %r9d
    jmp     .Lde_zloop

.Lde_done:
    movq    %r8, %rax
    popq    %rbx
    ret
    .size   decrypt, .-decrypt

    .bss
    .align  4
decrypt_result:
    .zero   4000

    .section .note.GNU-stack,"",@progbits