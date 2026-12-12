# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1049. Last Stone Weight II
    # int lastStoneWeightII(int* stones, int stonesSize)
    #
    # 等价于把石头分成两堆使差最小 = 0/1 背包。target = sum/2，
    # 用布尔可达数组做子集和，最后 sum - 2*maxReachable。
    .bss
    .balign 4
lsw_reach:
    .zero 3010 * 1
    .text
    .globl lastStoneWeightII
lastStoneWeightII:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    subq $8, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    xorl %r13d, %r13d
    xorl %ecx, %ecx
.LlastStoneWeightIIs:
    cmpl %r12d, %ecx
    jge .LlastStoneWeightIIsd
    movslq %ecx, %rax
    addl (%rbx,%rax,4), %r13d
    incl %ecx
    jmp .LlastStoneWeightIIs
.LlastStoneWeightIIsd:
    movl %r13d, %r14d
    shrl $1, %r14d
    leaq lsw_reach(%rip), %rdi
    xorl %eax, %eax
    movl %r14d, %ecx
    incl %ecx
    rep stosb
    leaq lsw_reach(%rip), %r10
    movb $1, (%r10)
    xorl %r8d, %r8d
.LlastStoneWeightIIi:
    cmpl %r12d, %r8d
    jge .LlastStoneWeightIIid
    movslq %r8d, %rax
    movl (%rbx,%rax,4), %r9d
    movl %r14d, %ecx
.LlastStoneWeightIIt:
    cmpl %r9d, %ecx
    jl .LlastStoneWeightIItd
    movl %ecx, %eax
    subl %r9d, %eax
    movslq %eax, %rax
    cmpb $0, (%r10,%rax,1)
    je .LlastStoneWeightIItn
    movslq %ecx, %rax
    movb $1, (%r10,%rax,1)
.LlastStoneWeightIItn:
    decl %ecx
    jmp .LlastStoneWeightIIt
.LlastStoneWeightIItd:
    incl %r8d
    jmp .LlastStoneWeightIIi
.LlastStoneWeightIIid:
    movl %r14d, %ecx
.LlastStoneWeightIIf:
    testl %ecx, %ecx
    js .LlastStoneWeightIIfd
    movslq %ecx, %rax
    cmpb $0, (%r10,%rax,1)
    jne .LlastStoneWeightIIfd
    decl %ecx
    jmp .LlastStoneWeightIIf
.LlastStoneWeightIIfd:
    addl %ecx, %ecx
    movl %r13d, %eax
    subl %ecx, %eax
    addq $8, %rsp
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

