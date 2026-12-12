# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2121. Intervals Between Identical Elements
    # long long* getDistances(int* arr, int arrSize, int* returnSize)
    #
    # 用开放寻址哈希把相同值的下标串成链表（天然下标升序），
    # 再对每组求下标前缀和，逐元素算左右两侧距离之和。
    .bss
hk21:
    .zero 262144 * 4
hgd21:
    .zero 262144 * 4
ghead21:
    .zero 100005 * 4
gtail21:
    .zero 100005 * 4
gcnt21:
    .zero 100005 * 4
nxt21:
    .zero 100005 * 4
res21:
    .zero 100005 * 8
tot21:
    .zero 1 * 8
suml21:
    .zero 1 * 8
    .text
    .globl getDistances
getDistances:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    pushq %rbp
    movq %rdi, %rbx  # arr
    movl %esi, %r12d  # n
    movq %rdx, %r13  # returnSize
    movl %r12d, (%r13)
    # 清哈希表
    leaq hgd21(%rip), %rcx
    xorl %edx, %edx
.LgetDistancesz1:
    cmpl $262144, %edx
    jge .LgetDistancesz1d
    movslq %edx, %rax
    movl $0, (%rcx,%rax,4)
    incl %edx
    jmp .LgetDistancesz1
.LgetDistancesz1d:
    xorl %r14d, %r14d  # 组数
    xorl %r15d, %r15d  # i
.LgetDistancesins:
    cmpl %r12d, %r15d
    jge .LgetDistancesinsd
    movslq %r15d, %rax
    movl (%rbx,%rax,4), %r8d  # val
    movl %r8d, %eax
    imull $2654435761, %eax, %eax
    shrl $8, %eax
    andl $262143, %eax
.LgetDistancesslot:
    movslq %eax, %rcx
    leaq hgd21(%rip), %rdx
    movl (%rdx,%rcx,4), %r10d  # gid+1，0 表示空槽
    testl %r10d, %r10d
    jz .LgetDistancesnewgrp
    leaq hk21(%rip), %rdx
    cmpl %r8d, (%rdx,%rcx,4)
    je .LgetDistancesfound
    incl %eax
    andl $262143, %eax
    jmp .LgetDistancesslot
.LgetDistancesnewgrp:
    leaq hk21(%rip), %rdx
    movl %r8d, (%rdx,%rcx,4)
    leaq hgd21(%rip), %rdx
    leal 1(%r14d), %r10d
    movl %r10d, (%rdx,%rcx,4)
    leaq ghead21(%rip), %rdx
    movslq %r14d, %rcx
    movl $-1, (%rdx,%rcx,4)
    leaq gtail21(%rip), %rdx
    movl $-1, (%rdx,%rcx,4)
    leaq gcnt21(%rip), %rdx
    movl $0, (%rdx,%rcx,4)
    movl %r14d, %eax
    incl %r14d
    jmp .LgetDistancesappend
.LgetDistancesfound:
    movl %r10d, %eax
    decl %eax
.LgetDistancesappend:
    leaq nxt21(%rip), %rdx
    movslq %r15d, %rcx
    movl $-1, (%rdx,%rcx,4)
    leaq ghead21(%rip), %rdx
    movslq %eax, %r10
    cmpl $-1, (%rdx,%r10,4)
    jne .LgetDistanceshashead
    movl %r15d, (%rdx,%r10,4)
    jmp .LgetDistancessettail
.LgetDistanceshashead:
    leaq gtail21(%rip), %rdx
    movslq (%rdx,%r10,4), %rcx
    leaq nxt21(%rip), %rdx
    movl %r15d, (%rdx,%rcx,4)
.LgetDistancessettail:
    leaq gtail21(%rip), %rdx
    movl %r15d, (%rdx,%r10,4)
    leaq gcnt21(%rip), %rdx
    incl (%rdx,%r10,4)
    incl %r15d
    jmp .LgetDistancesins
.LgetDistancesinsd:
    xorl %ebp, %ebp  # gid
.LgetDistancesgloop:
    cmpl %r14d, %ebp
    jge .LgetDistancesdone
    leaq gcnt21(%rip), %rdx
    movslq %ebp, %rcx
    movl (%rdx,%rcx,4), %r8d  # cnt
    # 组内下标总和
    movq $0, tot21(%rip)
    leaq ghead21(%rip), %rdx
    movslq %ebp, %rcx
    movslq (%rdx,%rcx,4), %rax
.LgetDistancesgs:
    cmpl $-1, %eax
    je .LgetDistancesgsd
    movslq %eax, %r9
    movq tot21(%rip), %r10
    addq %r9, %r10
    movq %r10, tot21(%rip)
    leaq nxt21(%rip), %rdx
    movslq (%rdx,%r9,4), %rax
    jmp .LgetDistancesgs
.LgetDistancesgsd:
    movq $0, suml21(%rip)
    leaq ghead21(%rip), %rdx
    movslq %ebp, %rcx
    movslq (%rdx,%rcx,4), %r9
    xorl %r10d, %r10d  # p
.LgetDistancesgw:
    cmpl $-1, %r9d
    je .LgetDistancesgwd
    movslq %r9d, %r11  # idx
    movq suml21(%rip), %rax
    movq %r11, %rcx
    imulq %r10, %rcx
    subq %rax, %rcx  # left = p*idx - sumLeft
    movq tot21(%rip), %rdx
    subq %rax, %rdx
    subq %r11, %rdx  # total - sumLeft - idx
    movl %r8d, %eax
    decl %eax
    subl %r10d, %eax
    movslq %eax, %rax
    imulq %r11, %rax
    subq %rax, %rdx  # right
    addq %rdx, %rcx
    leaq res21(%rip), %rax
    movq %rcx, (%rax,%r11,8)
    movq suml21(%rip), %rax
    addq %r11, %rax
    movq %rax, suml21(%rip)
    incl %r10d
    leaq nxt21(%rip), %rdx
    movslq (%rdx,%r11,4), %r9
    jmp .LgetDistancesgw
.LgetDistancesgwd:
    incl %ebp
    jmp .LgetDistancesgloop
.LgetDistancesdone:
    leaq res21(%rip), %rax
    popq %rbp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

