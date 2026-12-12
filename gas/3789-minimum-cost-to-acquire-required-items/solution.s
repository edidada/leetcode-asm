# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3789. Minimum Cost to Acquire Required Items
    # long long minimumCost(int cost1, int cost2, int costBoth, int need1, int need2)
    # 枚举买多少个「双用」道具 t3（0..max(need1, need2)），
    # 剩余需求分别用单项道具补齐，取总花费最小值。
    #
    # System V AMD64 ABI: edi = cost1, esi = cost2, edx = costBoth, ecx = need1, r8d = need2
    .text
    .globl minimumCost
minimumCost:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movslq %edi, %r12  # cost1
    movslq %esi, %r13  # cost2
    movslq %edx, %r14  # costBoth
    movl %ecx, %r15d  # need1
    movl %r8d, %ebx  # need2
    movl %r15d, %r10d
    cmpl %ebx, %r10d
    jge .LminimumCostgo
    movl %ebx, %r10d
.LminimumCostgo:
    movq $9223372036854775807, %r9  # 最优花费
    xorl %r11d, %r11d  # t3
.LminimumCostloop:
    cmpl %r10d, %r11d
    jg .LminimumCostfin
    movq %r11, %rax
    imulq %r14, %rax  # t3 * costBoth
    movl %r15d, %ecx
    subl %r11d, %ecx
    jns .LminimumCostr1
    xorl %ecx, %ecx
.LminimumCostr1:
    movl %ecx, %esi
    movl %ebx, %ecx
    subl %r11d, %ecx
    jns .LminimumCostr2
    xorl %ecx, %ecx
.LminimumCostr2:
    movslq %esi, %rdx
    movq %r12, %rdi
    imulq %rdx, %rdi
    addq %rdi, %rax
    movslq %ecx, %rdx
    movq %r13, %rdi
    imulq %rdx, %rdi
    addq %rdi, %rax
    cmpq %r9, %rax
    jge .LminimumCostnext
    movq %rax, %r9
.LminimumCostnext:
    incl %r11d
    jmp .LminimumCostloop
.LminimumCostfin:
    movq %r9, %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

