# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1093. Statistics from a Large Sample
    # double* sampleStats(int* count, int countSize, int* returnSize)
    #
    # count[i] 表示数值 i 出现了多少次（i 取 0..255）。
    # 一趟遍历求 min / max / mode / 总和 / 总数，再按"第 k 个样本落在哪个桶"求中位数。
    .bss
    .balign 8
ss_out:
    .zero 5 * 8
ss_arg:
    .zero 1 * 8
ss_cnt:
    .zero 256 * 4
    .text
    .globl sampleStats
sampleStats:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $24, %rsp
    movq %rdi, %rbx
    movq %rdx, %r12
    leaq ss_cnt(%rip), %rdi
    xorl %eax, %eax
    movl $256, %ecx
    rep stosl
    leaq ss_cnt(%rip), %rdi
    movq %rbx, %rsi
    movl $256, %ecx
    rep movsl
    movl $256, (%rsp)
    movl $-1, 8(%rsp)
    xorl %r13d, %r13d
    xorl %r14d, %r14d
    xorl %ebp, %ebp
    xorl %r15d, %r15d
    xorl %ecx, %ecx
    leaq ss_cnt(%rip), %r11
.LsampleStatsl:
    movslq %ecx, %rax
    movl (%r11,%rax,4), %edx
    movslq %edx, %rdx
    addq %rdx, %r13
    movslq %ecx, %r8
    imulq %rdx, %r8
    addq %r8, %r14
    cmpl $0, (%r11,%rax,4)
    jle .LsampleStatsn
    cmpl (%rsp), %ecx
    jge .LsampleStatsm1
    movl %ecx, (%rsp)
.LsampleStatsm1:
    movl %ecx, 8(%rsp)
    movl (%r11,%rax,4), %edx
    cmpl %r15d, %edx
    jle .LsampleStatsn
    movl %edx, %r15d
    movl %ecx, %ebp
.LsampleStatsn:
    incl %ecx
    cmpl $256, %ecx
    jl .LsampleStatsl
    movl (%rsp), %eax
    cvtsi2sdl %eax, $xmm0
    movsl [rel ss_out + 0], xmm0
    movl 8(%rsp), %eax
    cvtsi2sdl %eax, $xmm0
    movsl [rel ss_out + 8], xmm0
    cvtsi2sdq %r14, $xmm0
    cvtsi2sdq %r13, $xmm1
    divsd $xmm1, $xmm0
    movsl [rel ss_out + 16], xmm0
    movq %r13, %rax
    decq %rax
    shrq $1, %rax
    movq %rax, %rdi
    call ss_kth
    cvtsi2sdl %eax, $xmm2
    movq %r13, %rax
    shrq $1, %rax
    movq %rax, %rdi
    call ss_kth
    cvtsi2sdl %eax, $xmm3
    addsd $xmm3, $xmm2
    movsl xmm4, [rel ss_half]
    mulsd $xmm4, $xmm2
    movsl [rel ss_out + 24], xmm2
    movl %ebp, %eax
    cvtsi2sdl %eax, $xmm0
    movsl [rel ss_out + 32], xmm0
    movq $40, %rdi
    call malloc@PLT
    movq %rax, %rcx
    leaq ss_out(%rip), %rsi
    movq (%rsi), %rdx
    movq %rdx, (%rcx)
    movq 8(%rsi), %rdx
    movq %rdx, 8(%rcx)
    movq 16(%rsi), %rdx
    movq %rdx, 16(%rcx)
    movq 24(%rsi), %rdx
    movq %rdx, 24(%rcx)
    movq 32(%rsi), %rdx
    movq %rdx, 32(%rcx)
    movl $5, (%r12)
    movq %rcx, %rax
    addq $24, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    # int ss_kth(long k)：返回第 k 个（0 基）样本的值
ss_kth:
    leaq ss_cnt(%rip), %r8
    xorl %ecx, %ecx
    xorl %eax, %eax
.Lss_kthk:
    movslq %ecx, %rdx
    movl (%r8,%rdx,4), %edx
    movslq %edx, %rdx
    addq %rdx, %rax
    cmpq %rdi, %rax
    jg .Lss_kthkd
    incl %ecx
    jmp .Lss_kthk
.Lss_kthkd:
    movl %ecx, %eax
    ret
    .data
    .balign 8
ss_half:
    .quad 0x3FE0000000000000
    .section .note.GNU-stack,"",@progbits

