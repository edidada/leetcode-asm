# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1424. Diagonal Traverse II
    # int* findDiagonalOrder(int** nums, int numsSize, int* numsColSize, int* returnSize)
    #
    # 按 i+j 从小到大、同一对角线上 i 从大到小遍历，越界列跳过。
    .bss
dgout:
    .zero 100005 * 4
    .text
    .globl findDiagonalOrder
findDiagonalOrder:
    pushq %rbp
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %rbx
    movl %esi, %r12d
    movq %rdx, %r13
    movq %rcx, %rbp  # returnSize
    xorl %r14d, %r14d  # maxcol
    xorl %ecx, %ecx
.LfindDiagonalOrdermc:
    cmpl %r12d, %ecx
    jge .LfindDiagonalOrdermcd
    movslq %ecx, %rax
    movl (%r13,%rax,4), %eax
    cmpl %r14d, %eax
    jle .LfindDiagonalOrdermcn
    movl %eax, %r14d
.LfindDiagonalOrdermcn:
    incl %ecx
    jmp .LfindDiagonalOrdermc
.LfindDiagonalOrdermcd:
    leaq dgout(%rip), %r15
    xorl %r9d, %r9d  # 输出计数
    movl %r12d, %r10d
    addl %r14d, %r10d
    decl %r10d  # 对角线条数
    xorl %r11d, %r11d  # d
.LfindDiagonalOrderdl:
    cmpl %r10d, %r11d
    jge .LfindDiagonalOrderdn
    movl %r11d, %ecx  # i 上界
    movl %r12d, %eax
    decl %eax
    cmpl %eax, %ecx
    jle .LfindDiagonalOrderiok
    movl %eax, %ecx
.LfindDiagonalOrderiok:
    movl %r11d, %edx  # i 下界
    subl %r14d, %edx
    incl %edx
    testl %edx, %edx
    jns .LfindDiagonalOrderlok
    xorl %edx, %edx
.LfindDiagonalOrderlok:
.LfindDiagonalOrderil:
    cmpl %edx, %ecx
    jl .LfindDiagonalOrderdnext
    movl %r11d, %esi
    subl %ecx, %esi  # j = d - i
    movslq %ecx, %rax
    movl (%r13,%rax,4), %eax
    cmpl %eax, %esi
    jge .LfindDiagonalOrderinext
    movslq %ecx, %rax
    movq (%rbx,%rax,8), %rdi
    movslq %esi, %rax
    movl (%rdi,%rax,4), %eax
    movslq %r9d, %rdi
    movl %eax, (%r15,%rdi,4)
    incl %r9d
.LfindDiagonalOrderinext:
    decl %ecx
    jmp .LfindDiagonalOrderil
.LfindDiagonalOrderdnext:
    incl %r11d
    jmp .LfindDiagonalOrderdl
.LfindDiagonalOrderdn:
    movl %r9d, (%rbp)
    leaq dgout(%rip), %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
    .section .note.GNU-stack,"",@progbits

