# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 969. Pancake Sorting
    # int* pancakeSort(int* arr, int arrSize, int* returnSize)
    #
    # 从大到小归位：把当前最大值翻到最前（若不在首位），再连翻到末尾位置。
    .equ MAXN, 1024
    .bss
    .balign 4
ops:
    .zero 1024 * 4
    .text
    .globl pancakeSort
pancakeSort:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movq %rdx, %r13
    leaq ops(%rip), %r14
    xorl %r15d, %r15d  # 操作个数
    movl %r12d, %ebp  # 当前待排序规模
.LpancakeSortsize:
    cmpl $1, %ebp
    jle .LpancakeSortsized
    # 找 [0, ebp) 内最大值下标
    xorl %r8d, %r8d  # 最大下标
    movl (%rbx), %r9d  # 最大值
    movl $1, %ecx
.LpancakeSortfind:
    cmpl %ebp, %ecx
    jge .LpancakeSortfindd
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %edx
    cmpl %r9d, %edx
    jle .LpancakeSortfn
    movl %edx, %r9d
    movl %ecx, %r8d
.LpancakeSortfn:
    incl %ecx
    jmp .LpancakeSortfind
.LpancakeSortfindd:
    # 已经在末尾就跳过
    movl %ebp, %eax
    decl %eax
    cmpl %eax, %r8d
    je .LpancakeSortnextsize
    testl %r8d, %r8d
    jz .LpancakeSortnoflip1
    # 记录 r8+1 并翻转前缀
    movl %r8d, %eax
    incl %eax
    movslq %r15d, %rcx
    movl %eax, (%r14,%rcx,4)
    incl %r15d
    movl %r8d, %edx  # 翻转区间 [0, r8]
.LpancakeSortflip1:
    xorl %ecx, %ecx
.LpancakeSortf1:
    cmpl %edx, %ecx
    jge .LpancakeSortnoflip1
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %r9d
    movslq %edx, %rax
    movl (%rbx,%rax,4), %r10d
    movslq %ecx, %rax
    movl %r10d, (%rbx,%rax,4)
    movslq %edx, %rax
    movl %r9d, (%rbx,%rax,4)
    incl %ecx
    decl %edx
    jmp .LpancakeSortf1
.LpancakeSortnoflip1:
    # 记录 ebp 并翻转 [0, ebp-1]
    movslq %r15d, %rcx
    movl %ebp, (%r14,%rcx,4)
    incl %r15d
    xorl %ecx, %ecx
    movl %ebp, %edx
    decl %edx
.LpancakeSortf2:
    cmpl %edx, %ecx
    jge .LpancakeSortnextsize
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %r9d
    movslq %edx, %rax
    movl (%rbx,%rax,4), %r10d
    movslq %ecx, %rax
    movl %r10d, (%rbx,%rax,4)
    movslq %edx, %rax
    movl %r9d, (%rbx,%rax,4)
    incl %ecx
    decl %edx
    jmp .LpancakeSortf2
.LpancakeSortnextsize:
    decl %ebp
    jmp .LpancakeSortsize
.LpancakeSortsized:
    movl %r15d, (%r13)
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

