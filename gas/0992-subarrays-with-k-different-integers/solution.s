# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 992. Subarrays with K Different Integers
    # int subarraysWithKDistinct(int* nums, int numsSize, int k)
    #
    # 恰好 k 个不同整数 = 最多 k 个 - 最多 k-1 个，两次滑动窗口。
    .bss
    .balign 4
cnt:
    .zero 20005 * 4
    .text
    .globl subarraysWithKDistinct
subarraysWithKDistinct:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movl %edx, %r13d
    movq %rbx, %rdi
    movl %r12d, %esi
    movl %r13d, %edx
    call atMost
    movl %eax, %r14d
    movq %rbx, %rdi
    movl %r12d, %esi
    movl %r13d, %edx
    decl %edx
    call atMost
    movl %r14d, %ecx
    subl %eax, %ecx
    movl %ecx, %eax
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    # atMost(rdi=nums, esi=n, edx=k) -> eax
atMost:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movl %edx, %r13d
    testl %r13d, %r13d
    jg .LsubarraysWithKDistinctgo
    xorl %eax, %eax
    jmp .LsubarraysWithKDistinctout
.LsubarraysWithKDistinctgo:
    leaq cnt(%rip), %rdi
    xorl %eax, %eax
    movl %r12d, %ecx
    incl %ecx
    /* UNTRANSLATED rep stosd */
    xorl %ebp, %ebp
    xorl %r14d, %r14d
    xorl %r15d, %r15d
    xorl %r8d, %r8d
.LsubarraysWithKDistinctloop:
    cmpl %r12d, %r8d
    jge .LsubarraysWithKDistinctdone
    movslq %r8d, %rax
    movl (%rbx,%rax,4), %edx
    leaq cnt(%rip), %rcx
    movslq %edx, %rdx
    movl (%rcx,%rdx,4), %eax
    testl %eax, %eax
    jnz .LsubarraysWithKDistinctnz
    incl %r14d
.LsubarraysWithKDistinctnz:
    incl (%rcx,%rdx,4)
.LsubarraysWithKDistinctsh:
    cmpl %r13d, %r14d
    jle .LsubarraysWithKDistinctshd
    movslq %ebp, %rax
    movl (%rbx,%rax,4), %edx
    leaq cnt(%rip), %rcx
    movslq %edx, %rdx
    decl (%rcx,%rdx,4)
    cmpl $0, (%rcx,%rdx,4)
    jne .LsubarraysWithKDistinctnz2
    decl %r14d
.LsubarraysWithKDistinctnz2:
    incl %ebp
    jmp .LsubarraysWithKDistinctsh
.LsubarraysWithKDistinctshd:
    movl %r8d, %eax
    subl %ebp, %eax
    incl %eax
    addl %eax, %r15d
    incl %r8d
    jmp .LsubarraysWithKDistinctloop
.LsubarraysWithKDistinctdone:
    movl %r15d, %eax
.LsubarraysWithKDistinctout:
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

