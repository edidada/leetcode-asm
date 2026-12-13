# LeetCode 506. Relative Ranks
# char **findRelativeRanks(int *score, int scoreSize, int *returnSize)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 名次 = 1 + 比它大的元素个数；前三名返回奖牌字符串，其余返回数字字符串。

    .section .rodata
g506:
    .string "Gold Medal"
s506:
    .string "Silver Medal"
b506:
    .string "Bronze Medal"

    .bss
    .align  8
out506:
    .zero   10000*8
buf506:
    .zero   100000

    .text
    .globl  findRelativeRanks
    .type   findRelativeRanks, @function
findRelativeRanks:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %r12
    movl    %esi, %r13d
    movq    %rdx, %r14
    leaq    buf506(%rip), %r15
    xorl    %ebx, %ebx
.Lrr_out:
    cmpl    %r13d, %ebx
    jge     .Lrr_done
    movl    (%r12,%rbx,4), %eax
    xorl    %ecx, %ecx
    movl    $1, %edx
.Lrr_cnt:
    cmpl    %r13d, %ecx
    jge     .Lrr_cntd
    movl    (%r12,%rcx,4), %edi
    cmpl    %eax, %edi
    jle     .Lrr_cn
    incl    %edx
.Lrr_cn:
    incl    %ecx
    jmp     .Lrr_cnt
.Lrr_cntd:
    cmpl    $1, %edx
    jne     .Lrr_r2
    leaq    g506(%rip), %rdi
    jmp     .Lrr_store
.Lrr_r2:
    cmpl    $2, %edx
    jne     .Lrr_r3
    leaq    s506(%rip), %rdi
    jmp     .Lrr_store
.Lrr_r3:
    cmpl    $3, %edx
    jne     .Lrr_rn
    leaq    b506(%rip), %rdi
    jmp     .Lrr_store
.Lrr_rn:
    leaq    out506(%rip), %rdi
    movq    %r15, (%rdi,%rbx,8)
    movl    %edx, %eax
    call    .Lrr_wnum
    movb    $0, (%r15)
    incq    %r15
    jmp     .Lrr_next
.Lrr_store:
    leaq    out506(%rip), %rcx
    movq    %rdi, (%rcx,%rbx,8)
.Lrr_next:
    incl    %ebx
    jmp     .Lrr_out
.Lrr_done:
    movl    %r13d, (%r14)
    leaq    out506(%rip), %rax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
.Lrr_wnum:
    movl    $10, %r9d
    xorl    %r8d, %r8d
.Lrr_d1:
    xorl    %edx, %edx
    divl    %r9d
    addb    $48, %dl
    pushq   %rdx
    incl    %r8d
    testl   %eax, %eax
    jnz     .Lrr_d1
.Lrr_d2:
    popq    %rdx
    movb    %dl, (%r15)
    incq    %r15
    decl    %r8d
    jnz     .Lrr_d2
    ret
    .size   findRelativeRanks, .-findRelativeRanks

    .section .note.GNU-stack,"",@progbits
