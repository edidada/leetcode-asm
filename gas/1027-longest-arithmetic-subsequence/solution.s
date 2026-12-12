# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1027. Longest Arithmetic Subsequence
    # int longestArithSeqLength(int* nums, int numsSize)
    #
    # dp[i][d] = 以 i 结尾、公差为 d 的最长等差子序列长度。
    # d 范围 [-500,500]，平移 500 后放到 1001 列（用 1024 列便于移位），
    # dp 为 1000*1024 的字表，0 表示未设置（等价于单元素长度 1）。
    .bss
    .balign 2
dp:
    .zero 1024000 * 2
    .text
    .globl longestArithSeqLength
longestArithSeqLength:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    cmpl $2, %r12d
    jg .LlongestArithSeqLengthgo
    movl %r12d, %eax
    jmp .LlongestArithSeqLengthout
.LlongestArithSeqLengthgo:
    leaq dp(%rip), %rdi
    xorl %eax, %eax
    movq %r12, %rcx
    shlq $10, %rcx
    rep stosw
    movl $2, %r15d
    movl $1, %r13d
.LlongestArithSeqLengthiloop:
    cmpl %r12d, %r13d
    jge .LlongestArithSeqLengthidone
    movslq %r13d, %rax
    movl (%rbx,%rax,4), %r11d
    leaq dp(%rip), %r10
    movq %r13, %rax
    shlq $10, %rax
    leaq (%r10,%rax,2), %r9
    xorl %r14d, %r14d
.LlongestArithSeqLengthjloop:
    cmpl %r13d, %r14d
    jge .LlongestArithSeqLengthjdone
    movslq %r14d, %rcx
    movl (%rbx,%rcx,4), %edx
    movl %r11d, %eax
    subl %edx, %eax
    addl $500, %eax
    movslq %eax, %rdx
    leaq (%r9,%rdx,2), %rcx
    movq %r14, %rax
    shlq $10, %rax
    leaq (%r10,%rax,2), %r8
    leaq (%r8,%rdx,2), %r8
    movzwl (%r8), %eax
    testl %eax, %eax
    jnz .LlongestArithSeqLengthh
    movl $1, %eax
.LlongestArithSeqLengthh:
    incl %eax
    movzwl (%rcx), %edx
    cmpl %edx, %eax
    jle .LlongestArithSeqLengthnost
    movw %ax, (%rcx)
    cmpl %r15d, %eax
    jle .LlongestArithSeqLengthnost
    movl %eax, %r15d
.LlongestArithSeqLengthnost:
    incl %r14d
    jmp .LlongestArithSeqLengthjloop
.LlongestArithSeqLengthjdone:
    incl %r13d
    jmp .LlongestArithSeqLengthiloop
.LlongestArithSeqLengthidone:
    movl %r15d, %eax
.LlongestArithSeqLengthout:
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

