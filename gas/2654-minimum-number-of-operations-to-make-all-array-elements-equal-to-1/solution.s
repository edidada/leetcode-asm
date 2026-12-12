# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2654. Minimum Number of Operations to Make All Array Elements Equal to 1
    # int minOperations(int* nums, int numsSize)
    #
    # 有 1 时，其余元素各需一次操作。没有 1 时，先找到最短的 gcd 为 1 的连续子数组，
    # 用它造出一个 1（长度-1 次操作），再把这个 1 扩散到其它位置。
    .text
    .globl minOperations
minOperations:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    movq %rdi, %rbx
    movl %esi, %r12d  # n
    xorl %r13d, %r13d  # 1 的个数
    xorl %ecx, %ecx
.LminOperationsc1:
    cmpl %r12d, %ecx
    jge .LminOperationsc1d
    movslq %ecx, %rax
    cmpl $1, (%rbx,%rax,4)
    jne .LminOperationssk1
    incl %r13d
.LminOperationssk1:
    incl %ecx
    jmp .LminOperationsc1
.LminOperationsc1d:
    testl %r13d, %r13d
    jz .LminOperationsnosone
    movl %r12d, %eax
    subl %r13d, %eax
    jmp .LminOperationsret
.LminOperationsnosone:
    movl %r12d, %r14d  # 最短长度，初始 n+1 语义
    incl %r14d
    xorl %r8d, %r8d  # i
.LminOperationsoi:
    cmpl %r12d, %r8d
    jge .LminOperationsoid
    movslq %r8d, %rax
    movl (%rbx,%rax,4), %r9d  # g
    movl %r8d, %r10d
    incl %r10d  # j
.LminOperationsoj:
    cmpl %r12d, %r10d
    jge .LminOperationsojd
    # g = gcd(g, nums[j])
    movl %r9d, %eax
    movslq %r10d, %rdx
    movl (%rbx,%rdx,4), %ecx
.LminOperationsgg:
    testl %ecx, %ecx
    jz .LminOperationsggd
    xorl %edx, %edx
    divl %ecx
    movl %ecx, %eax
    movl %edx, %ecx
    jmp .LminOperationsgg
.LminOperationsggd:
    movl %eax, %r9d
    cmpl $1, %r9d
    jne .LminOperationsojn
    # 找到 gcd 1 的窗口
    movl %r10d, %eax
    subl %r8d, %eax
    incl %eax  # 长度
    cmpl %r14d, %eax
    jge .LminOperationsojd
    movl %eax, %r14d
    jmp .LminOperationsojd
.LminOperationsojn:
    incl %r10d
    jmp .LminOperationsoj
.LminOperationsojd:
    incl %r8d
    jmp .LminOperationsoi
.LminOperationsoid:
    cmpl %r12d, %r14d
    jle .LminOperationsoklen
    movl $-1, %eax
    jmp .LminOperationsret
.LminOperationsoklen:
    movl %r14d, %eax
    decl %eax  # 造一个 1
    addl %r12d, %eax
    decl %eax  # 再扩散到其余 n-1 个
.LminOperationsret:
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

