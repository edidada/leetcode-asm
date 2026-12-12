# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 974. Subarray Sums Divisible by K
    # int subarraysDivByK(int* nums, int numsSize, int k)
    #
    # 前缀和对 k 取模（负数归一化），用 cnt[余数] 统计历史前缀个数；每个位置答案累加 cnt[余数]。
    .equ MAXK, 10001
    .bss
    .balign 4
cnt:
    .zero 10001 * 4
    .text
    .globl subarraysDivByK
subarraysDivByK:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movl %edx, %r13d  # k
    leaq cnt(%rip), %rdi
    xorl %eax, %eax
    movl %r13d, %ecx
.LsubarraysDivByKz:
    testl %ecx, %ecx
    jz .LsubarraysDivByKzd
    movl %eax, (%rdi)
    addq $4, %rdi
    decl %ecx
    jmp .LsubarraysDivByKz
.LsubarraysDivByKzd:
    leaq cnt(%rip), %rdi
    movl $1, (%rdi)  # 空前缀余数 0
    xorq %r14, %r14  # 答案
    xorl %r15d, %r15d  # 前缀余数
    xorl %r8d, %r8d  # 下标
.LsubarraysDivByKloop:
    cmpl %r12d, %r8d
    jge .LsubarraysDivByKdone
    movslq %r8d, %rax
    movl (%rbx,%rax,4), %edx
    addl %edx, %r15d
    # 归一化到 [0, k)
    movl %r15d, %eax
    cdq 
    idivl %r13d
    movl %edx, %r15d
    testl %r15d, %r15d
    jns .LsubarraysDivByKpos
    addl %r13d, %r15d
.LsubarraysDivByKpos:
    movslq %r15d, %rax
    movl (%rdi,%rax,4), %ecx
    movslq %ecx, %rcx
    addq %rcx, %r14
    movslq %r15d, %rax
    incl (%rdi,%rax,4)
    incl %r8d
    jmp .LsubarraysDivByKloop
.LsubarraysDivByKdone:
    movq %r14, %rax
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

