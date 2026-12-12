# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3376. Minimum Time to Break Locks I
    # int findMinimumTime(int *strength, int strengthSize, int k)
    # 位掩码 DP：dp[mask] 表示已打碎 mask 中锁的最小总时间。
    # 当前倍率 X = 1 + k * popcount(mask)，打破锁 i 需要 ceil(strength[i] / X) 秒。
    #
    # System V AMD64 ABI: rdi = strength, esi = strengthSize, edx = k, 返回值 eax
    .text
    .globl findMinimumTime
findMinimumTime:
    pushq %rbp
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r13  # strength
    movl %esi, %r12d  # n
    movl %edx, %r14d  # k
    movl $1, %ebx
    movl %r12d, %ecx
    shll %cl, %ebx  # full = 1 << n
    movl %ebx, %eax
    shlq $3, %rax  # 字节数
    movq %rax, %r15
    subq %rax, %rsp
    movq $4611686018427387904, %rax
    movq %rsp, %rdi
    movl %ebx, %ecx
    rep stosq
    movq $0, (%rsp)
    xorl %r10d, %r10d
.LfindMinimumTimemask:
    cmpl %ebx, %r10d
    jge .LfindMinimumTimedone
    movq (%rsp,%r10,8), %r9
    movq $4611686018427387904, %rax
    cmpq %rax, %r9
    je .LfindMinimumTimenext_mask
    # X = 1 + k * popcount(mask)
    movl %r10d, %eax
    xorl %ecx, %ecx
.LfindMinimumTimepop:
    testl %eax, %eax
    jz .LfindMinimumTimepop_done
    movl %eax, %edx
    andl $1, %edx
    addl %edx, %ecx
    shrl $1, %eax
    jmp .LfindMinimumTimepop
.LfindMinimumTimepop_done:
    imull %r14d, %ecx
    incl %ecx
    movl %ecx, %r11d  # X
    xorl %r8d, %r8d
.LfindMinimumTimep_loop:
    cmpl %r12d, %r8d
    jge .LfindMinimumTimenext_mask
    btl %r8d, %r10d
    jc .LfindMinimumTimep_next
    movslq (%r13,%r8,4), %rax
    movslq %r11d, %rcx
    addq %rcx, %rax
    decq %rax
    xorl %edx, %edx
    divq %rcx  # ceil(strength / X)
    addq %r9, %rax
    movl %r8d, %ecx
    movl $1, %edx
    shll %cl, %edx
    orl %r10d, %edx
    movslq %edx, %rdx
    cmpq (%rsp,%rdx,8), %rax
    jge .LfindMinimumTimep_next
    movq %rax, (%rsp,%rdx,8)
.LfindMinimumTimep_next:
    incl %r8d
    jmp .LfindMinimumTimep_loop
.LfindMinimumTimenext_mask:
    incl %r10d
    jmp .LfindMinimumTimemask
.LfindMinimumTimedone:
    leal -1(%rbx), %eax
    movslq %eax, %rax
    movq (%rsp,%rax,8), %rax
    addq %r15, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
    .section .note.GNU-stack,"",@progbits

