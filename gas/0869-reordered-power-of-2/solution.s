# LeetCode 869. Reordered Power of 2
# int reorderedPowerOf2(int n)
#
# 数字重排后等价于「十进制各数字出现次数相同」，把 n 的计数和 2^k 的计数逐一比较。

    .text
    .globl  reorderedPowerOf2
    .type   reorderedPowerOf2, @function
reorderedPowerOf2:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp

    movl    %edi, %r12d
    leaq    sig(%rip), %rdi
    xorl    %eax, %eax
    movl    $10, %ecx
.Lrp_clr:
    movl    $0, (%rdi)
    addq    $4, %rdi
    decl    %ecx
    jnz     .Lrp_clr

    movl    %r12d, %eax
.Lrp_cnt:
    xorl    %edx, %edx
    movl    $10, %r8d
    divl    %r8d
    leaq    sig(%rip), %r9
    movslq  %edx, %rcx
    incl    (%r9,%rcx,4)
    testl   %eax, %eax
    jnz     .Lrp_cnt

    movl    $1, %r13d               # 2^k
    xorl    %ebp, %ebp              # k
.Lrp_pw:
    cmpl    $31, %ebp
    jge     .Lrp_no
    # 计算 2^k 的数字计数
    leaq    buf(%rip), %rdi
    xorl    %eax, %eax
    movl    $10, %ecx
.Lrp_clr2:
    movl    $0, (%rdi)
    addq    $4, %rdi
    decl    %ecx
    jnz     .Lrp_clr2
    movl    %r13d, %eax
.Lrp_cnt2:
    xorl    %edx, %edx
    movl    $10, %r8d
    divl    %r8d
    leaq    buf(%rip), %r9
    movslq  %edx, %rcx
    incl    (%r9,%rcx,4)
    testl   %eax, %eax
    jnz     .Lrp_cnt2
    # 比较
    leaq    sig(%rip), %rsi
    leaq    buf(%rip), %rdi
    xorl    %ecx, %ecx
.Lrp_cmp:
    cmpl    $10, %ecx
    jge     .Lrp_yes
    movslq  %ecx, %rax
    movl    (%rsi,%rax,4), %edx
    cmpl    (%rdi,%rax,4), %edx
    jne     .Lrp_next
    incl    %ecx
    jmp     .Lrp_cmp
.Lrp_next:
    shll    $1, %r13d
    incl    %ebp
    jmp     .Lrp_pw
.Lrp_yes:
    movl    $1, %eax
    jmp     .Lrp_out
.Lrp_no:
    xorl    %eax, %eax
.Lrp_out:
    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   reorderedPowerOf2, .-reorderedPowerOf2

    .bss
    .align  4
sig:
    .zero   40
buf:
    .zero   40

    .section .note.GNU-stack,"",@progbits