# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 973. K Closest Points to Origin
    # int **kClosest(int **points, int pointsSize, int *pointsColSize, int k,
    #                int *returnSize, int **returnColumnSizes)
    # 平方距离排序的 k 次选择：每轮挑出当前最近且未被选中的点。
    #
    # System V AMD64 ABI:
    #   rdi = points, esi = n, rdx = colSize, ecx = k, r8 = returnSize, r9 = returnColumnSizes
    .bss
    .balign 8
kc_data:
    .zero 4000 * 4
kc_cols:
    .zero 1000 * 4
kc_ptrs:
    .zero 1000 * 8
kc_used:
    .zero 1000 * 1
    .text
    .globl kClosest
kClosest:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # points
    movl %esi, %r13d  # n
    movl %ecx, %r14d  # k
    movq %r8, %r15  # returnSize
    movq %r9, %rbx  # returnColumnSizes
    leaq kc_data(%rip), %rbp
    leaq kc_ptrs(%rip), %rdi
    leaq kc_cols(%rip), %rsi
    leaq kc_used(%rip), %rdx
    xorl %ecx, %ecx
.LkClosestclear:
    cmpl %r13d, %ecx
    jge .LkClosestpickinit
    movslq %ecx, %rax
    movb $0, (%rdx,%rax,1)
    incl %ecx
    jmp .LkClosestclear
.LkClosestpickinit:
    xorl %r8d, %r8d  # 已选出个数
.LkClosestpick:
    cmpl %r14d, %r8d
    jge .LkClosestdone
    xorl %r9d, %r9d  # 最佳下标
    movl $2147483647, %r10d  # 最佳距离
    xorl %ecx, %ecx
.LkClosestscan:
    cmpl %r13d, %ecx
    jge .LkClosestfound
    movslq %ecx, %rax
    cmpb $0, (%rdx,%rax,1)
    jne .LkClosestscannext
    movq (%r12,%rax,8), %r11  # 点坐标
    movslq (%r11), %rax
    imulq %rax, %rax
    movslq 4(%r11), %r11
    imulq %r11, %r11
    addq %r11, %rax  # 平方距离
    cmpl %r10d, %eax
    jge .LkClosestscannext
    movl %eax, %r10d
    movl %ecx, %r9d
.LkClosestscannext:
    incl %ecx
    jmp .LkClosestscan
.LkClosestfound:
    movslq %r9d, %rax
    movb $1, (%rdx,%rax,1)
    movq (%r12,%rax,8), %r11  # 选中的点
    movslq %r8d, %rcx
    leaq (%rbp,%rcx,8), %r10  # kc_data 每行两个 int
    movl (%r11), %eax
    movl %eax, (%r10)
    movl 4(%r11), %eax
    movl %eax, 4(%r10)
    movq %r10, (%rdi,%rcx,8)
    movl $2, (%rsi,%rcx,4)
    incl %r8d
    jmp .LkClosestpick
.LkClosestdone:
    movl %r14d, (%r15)
    leaq kc_cols(%rip), %rax
    movq %rax, (%rbx)
    leaq kc_ptrs(%rip), %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

