# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3769. Sort Integers by Binary Reflection
    # int *sortByReflection(int *nums, int numsSize, int *returnSize)
    # 先算出每个数的二进制反射值，再按 (反射值, 原值) 升序插入排序。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize
    .bss
    .balign 4
refl_val:
    .zero 105 * 4
refl_orig:
    .zero 105 * 4
    .text
    .globl sortByReflection
sortByReflection:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # nums
    movl %esi, %r13d  # n
    movq %rdx, %r15  # returnSize
    leaq refl_val(%rip), %r11
    leaq refl_orig(%rip), %rbx
    xorl %ecx, %ecx
.LsortByReflectionbuild:
    cmpl %r13d, %ecx
    jge .LsortByReflectionsort
    movl (%r12,%rcx,4), %eax
    movl %eax, (%rbx,%rcx,4)
    xorl %r9d, %r9d
    movl %eax, %edx
.LsortByReflectionrev:
    testl %edx, %edx
    jz .LsortByReflectionrev_done
    shll $1, %r9d
    movl %edx, %r8d
    andl $1, %r8d
    orl %r8d, %r9d
    shrl $1, %edx
    jmp .LsortByReflectionrev
.LsortByReflectionrev_done:
    movl %r9d, (%r11,%rcx,4)
    incl %ecx
    jmp .LsortByReflectionbuild
.LsortByReflectionsort:
    movl $1, %ecx
.LsortByReflectionins:
    cmpl %r13d, %ecx
    jge .LsortByReflectionfin
    movl (%r11,%rcx,4), %r14d
    movl (%rbx,%rcx,4), %r10d
    movl %ecx, %edx
    decl %edx
.LsortByReflectionshift:
    js .LsortByReflectionplace
    movl (%r11,%rdx,4), %eax
    cmpl %r14d, %eax
    jl .LsortByReflectionplace
    jg .LsortByReflectionmove
    movl (%rbx,%rdx,4), %eax
    cmpl %r10d, %eax
    jle .LsortByReflectionplace
.LsortByReflectionmove:
    movl (%r11,%rdx,4), %eax
    movl %eax, 4(%r11,%rdx,4)
    movl (%rbx,%rdx,4), %eax
    movl %eax, 4(%rbx,%rdx,4)
    decl %edx
    jmp .LsortByReflectionshift
.LsortByReflectionplace:
    incl %edx
    movslq %edx, %rax
    movl %r14d, (%r11,%rax,4)
    movl %r10d, (%rbx,%rax,4)
    incl %ecx
    jmp .LsortByReflectionins
.LsortByReflectionfin:
    movl %r13d, (%r15)
    movq %rbx, %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

