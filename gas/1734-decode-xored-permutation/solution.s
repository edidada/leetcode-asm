# LeetCode 1734. Decode XORed Permutation
# int *decode(int *encoded, int encodedSize, int *returnSize)
# 由 encode[i] = perm[i] ^ perm[i+1] 还原排列。
# 先求 1..n 的异或和 X，再异或所有奇数下标的 encoded，
# 得到 perm[0]；之后依次递推即可。
#
# System V AMD64 ABI: rdi = encoded, esi = encodedSize, rdx = returnSize

    .text
    .globl  decode
    .type   decode, @function
decode:
    leaq    dp_result(%rip), %r9

    # X = 1 ^ 2 ^ ... ^ n
    movl    %esi, %ecx
    incl    %ecx                    # n
    xorl    %r8d, %r8d
    movl    $1, %eax
.Ldp_xor_all:
    cmpl    %ecx, %eax
    jg      .Ldp_xor_done
    xorl    %eax, %r8d
    incl    %eax
    jmp     .Ldp_xor_all

.Ldp_xor_done:
    # 异或奇数下标的 encoded，得到 perm[0]
    movl    $1, %eax
.Ldp_odd_loop:
    cmpl    %esi, %eax
    jge     .Ldp_first
    xorl    (%rdi,%rax,4), %r8d
    addl    $2, %eax
    jmp     .Ldp_odd_loop

.Ldp_first:
    movl    %r8d, (%r9)
    xorl    %eax, %eax
.Ldp_copy:
    cmpl    %esi, %eax
    jge     .Ldp_done
    movl    (%r9,%rax,4), %r10d
    xorl    (%rdi,%rax,4), %r10d
    movl    %r10d, 4(%r9,%rax,4)
    incl    %eax
    jmp     .Ldp_copy

.Ldp_done:
    movl    %ecx, (%rdx)
    movq    %r9, %rax
    ret
    .size   decode, .-decode

    .bss
    .align  4
dp_result:
    .zero   400020

    .section .note.GNU-stack,"",@progbits