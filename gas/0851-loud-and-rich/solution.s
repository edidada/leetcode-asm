# LeetCode 851. Loud and Rich
# int *loudAndRich(int **richer, int richerSize, int *richerColSize,
#                  int *quiet, int quietSize, int *returnSize)
#
# ans[x] = x 以及所有比 x 有钱的人中 quiet 最小者。
# 反复用每条边 a -> b 做松弛，最多 n 轮即可收敛。
#
# System V AMD64 ABI: rdi = richer, esi = richerSize, rdx = richerColSize,
#                     rcx = quiet, r8d = quietSize, r9 = returnSize

    .text
    .globl  loudAndRich
    .type   loudAndRich, @function
loudAndRich:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp

    movq    %rdi, %rbx              # richer
    movl    %esi, %r12d             # richerSize
    movq    %rcx, %r13              # quiet
    movl    %r8d, %r14d             # n = quietSize
    movq    %r9, %r15               # returnSize

    leaq    ans(%rip), %rdi
    xorl    %eax, %eax
.Llr_id:
    cmpl    %r14d, %eax
    jge     .Llr_idd
    movl    %eax, (%rdi,%rax,4)
    incl    %eax
    jmp     .Llr_id
.Llr_idd:
    xorl    %ebp, %ebp              # 松弛轮次
.Llr_round:
    cmpl    %r14d, %ebp
    jge     .Llr_done
    xorl    %ecx, %ecx
.Llr_pair:
    cmpl    %r12d, %ecx
    jge     .Llr_rnext
    movslq  %ecx, %rax
    movq    (%rbx,%rax,8), %rsi
    movl    (%rsi), %r8d            # a
    movl    4(%rsi), %r11d          # b
    leaq    ans(%rip), %r10
    movslq  %r8d, %rax
    movl    (%r10,%rax,4), %r8d     # ans[a]
    movslq  %r11d, %rax
    movl    (%r10,%rax,4), %r9d     # ans[b]
    movslq  %r8d, %rax
    movl    (%r13,%rax,4), %edx     # quiet[ans[a]]
    movslq  %r9d, %rax
    movl    (%r13,%rax,4), %eax     # quiet[ans[b]]
    cmpl    %eax, %edx
    jge     .Llr_pnext
    movslq  %r11d, %rax
    movl    %r8d, (%r10,%rax,4)     # ans[b] = ans[a]
.Llr_pnext:
    incl    %ecx
    jmp     .Llr_pair
.Llr_rnext:
    incl    %ebp
    jmp     .Llr_round
.Llr_done:
    leaq    out(%rip), %rdi
    leaq    ans(%rip), %rsi
    xorl    %ecx, %ecx
.Llr_cp:
    cmpl    %r14d, %ecx
    jge     .Llr_cpd
    movslq  %ecx, %rax
    movl    (%rsi,%rax,4), %edx
    movl    %edx, (%rdi,%rax,4)
    incl    %ecx
    jmp     .Llr_cp
.Llr_cpd:
    movl    %r14d, (%r15)
    movq    %rdi, %rax
    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   loudAndRich, .-loudAndRich

    .bss
    .align  4
ans:
    .zero   4000
out:
    .zero   4000

    .section .note.GNU-stack,"",@progbits