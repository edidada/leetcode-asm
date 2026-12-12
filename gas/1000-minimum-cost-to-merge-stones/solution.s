# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1000. Minimum Cost to Merge Stones
    # int mergeStones(int* stones, int stonesSize, int k)
    #
    # 区间 DP：dp[i][j] 为把 i..j 合并成尽量少的堆的最小代价，
    # 每次先按步长 k-1 枚举分割点，若区间长度满足 (len-1)%(k-1)==0 再加整段石子总和。
    .bss
    .balign 4
dp:
    .zero 1024 * 4
pre:
    .zero 32 * 4
    .text
    .globl mergeStones
mergeStones:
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
    cmpl $1, %r13d
    jne .LmergeStonesk2
    xorl %eax, %eax
    jmp .LmergeStonesout
.LmergeStonesk2:
    movl %r12d, %eax
    decl %eax
    movl %r13d, %ecx
    decl %ecx
    xorl %edx, %edx
    divl %ecx
    testl %edx, %edx
    jz .LmergeStonesok
    movl $-1, %eax
    jmp .LmergeStonesout
.LmergeStonesok:
    movl $0, pre(%rip)
    xorl %ecx, %ecx
.LmergeStonespf:
    cmpl %r12d, %ecx
    jge .LmergeStonespfd
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %edx
    leaq pre(%rip), %rsi
    addl (%rsi,%rax,4), %edx
    movl %edx, 4(%rsi,%rax,4)
    incl %ecx
    jmp .LmergeStonespf
.LmergeStonespfd:
    xorl %ecx, %ecx
.LmergeStonesdi:
    cmpl %r12d, %ecx
    jge .LmergeStonesdid
    xorl %r8d, %r8d
.LmergeStonesdj:
    cmpl %r12d, %r8d
    jge .LmergeStonesdjd
    movl %ecx, %eax
    imull $31, %eax
    addl %r8d, %eax
    movslq %eax, %rax
    leaq dp(%rip), %rsi
    cmpl %r8d, %ecx
    jne .LmergeStonesinf
    movl $0, (%rsi,%rax,4)
    jmp .LmergeStonesdjn
.LmergeStonesinf:
    movl $1073741823, (%rsi,%rax,4)
.LmergeStonesdjn:
    incl %r8d
    jmp .LmergeStonesdj
.LmergeStonesdjd:
    incl %ecx
    jmp .LmergeStonesdi
.LmergeStonesdid:
    movl $2, %r14d
.LmergeStoneslen:
    cmpl %r12d, %r14d
    jg .LmergeStoneslend
    xorl %r15d, %r15d
.LmergeStonesii:
    movl %r12d, %eax
    subl %r14d, %eax
    cmpl %eax, %r15d
    jg .LmergeStonesiid
    movl %r15d, %ebp
    addl %r14d, %ebp
    decl %ebp
    movl $1073741823, %r8d
    movl %r15d, %r9d
.LmergeStonesmm:
    cmpl %ebp, %r9d
    jge .LmergeStonesmmd
    movl %r15d, %eax
    imull $31, %eax
    addl %r9d, %eax
    movslq %eax, %rax
    leaq dp(%rip), %rsi
    movl (%rsi,%rax,4), %edx
    movl %r9d, %eax
    incl %eax
    imull $31, %eax
    addl %ebp, %eax
    movslq %eax, %rax
    addl (%rsi,%rax,4), %edx
    cmpl %r8d, %edx
    jge .LmergeStonesmmn
    movl %edx, %r8d
.LmergeStonesmmn:
    movl %r13d, %eax
    decl %eax
    addl %eax, %r9d
    jmp .LmergeStonesmm
.LmergeStonesmmd:
    movl %r14d, %eax
    decl %eax
    movl %r13d, %ecx
    decl %ecx
    xorl %edx, %edx
    divl %ecx
    testl %edx, %edx
    jnz .LmergeStonesst
    leaq pre(%rip), %rsi
    movl %ebp, %eax
    incl %eax
    movslq %eax, %rax
    movl (%rsi,%rax,4), %edx
    movslq %r15d, %rax
    subl (%rsi,%rax,4), %edx
    addl %edx, %r8d
.LmergeStonesst:
    movl %r15d, %eax
    imull $31, %eax
    addl %ebp, %eax
    movslq %eax, %rax
    leaq dp(%rip), %rsi
    movl %r8d, (%rsi,%rax,4)
    incl %r15d
    jmp .LmergeStonesii
.LmergeStonesiid:
    incl %r14d
    jmp .LmergeStoneslen
.LmergeStoneslend:
    leaq dp(%rip), %rsi
    movl %r12d, %eax
    decl %eax
    movslq %eax, %rax
    movl (%rsi,%rax,4), %eax
.LmergeStonesout:
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

