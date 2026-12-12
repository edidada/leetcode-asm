# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1498. Number of Subsequences That Satisfy the Given Sum Condition
    # int numSubseq(int* nums, int numsSize, int target)
    #
    # 排序后双指针：最小值为 nums[i] 时，右端点 j 之前的任意子集都能配对，
    # 贡献 2^(j-i)。指数取模 1e9+7 预先算好。
    .bss
pw98:
    .zero 100005 * 4
    .text
cmp98:
    movl (%rdi), %eax
    movl (%rsi), %edx
    cmpl %edx, %eax
    jl .Lcmp98lt
    jg .Lcmp98gt
    xorl %eax, %eax
    ret
.Lcmp98lt:
    movl $-1, %eax
    ret
.Lcmp98gt:
    movl $1, %eax
    ret
    .globl numSubseq
numSubseq:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $32, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movl %edx, %r13d
    movq %rbx, %rdi
    movslq %r12d, %rsi
    movl $4, %edx
    leaq cmp98(%rip), %rcx
    call qsort@PLT
    leaq pw98(%rip), %r14
    movl $1, (%r14)
    movl $1000000007, %r15d
    movl $1, %ecx
.LnumSubseqpw:
    cmpl %r12d, %ecx
    jge .LnumSubseqpwd
    movl %ecx, %eax
    decl %eax
    movslq %eax, %rax
    movl (%r14,%rax,4), %eax
    addl %eax, %eax
    movl %eax, %edx
    subl %r15d, %edx
    cmpl %r15d, %eax
    jl .LnumSubseqpwk
    movl %edx, %eax
.LnumSubseqpwk:
    movslq %ecx, %rdx
    movl %eax, (%r14,%rdx,4)
    incl %ecx
    jmp .LnumSubseqpw
.LnumSubseqpwd:
    xorl %r8d, %r8d  # lo
    movl %r12d, %r9d
    decl %r9d  # hi
    xorl %r10d, %r10d  # 答案
.LnumSubseqtl:
    cmpl %r9d, %r8d
    jg .LnumSubseqtld
    movslq %r8d, %rax
    movl (%rbx,%rax,4), %eax
    movslq %r9d, %rdx
    movl (%rbx,%rdx,4), %edx
    addl %edx, %eax
    cmpl %r13d, %eax
    jg .LnumSubseqdec_hi
    movl %r9d, %eax
    subl %r8d, %eax
    movslq %eax, %rax
    movl (%r14,%rax,4), %eax
    addl %eax, %r10d
    movl %r10d, %eax
    subl %r15d, %eax
    cmpl %r15d, %r10d
    jl .LnumSubseqlo_ok
    movl %eax, %r10d
.LnumSubseqlo_ok:
    incl %r8d
    jmp .LnumSubseqtl
.LnumSubseqdec_hi:
    decl %r9d
    jmp .LnumSubseqtl
.LnumSubseqtld:
    movl %r10d, %eax
    addq $32, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

