# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1053. Previous Permutation With One Swap
    # int* prevPermOpt1(int* arr, int arrSize, int* returnSize)
    #
    # 从右往左找第一个 a[i] > a[i+1]；再往右找小于 a[i] 的最大值（跳过相等取最左），
    # 交换这两个位置即可得到字典序上一个排列。
    .text
    .globl prevPermOpt1
prevPermOpt1:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    subq $8, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movq %rdx, (%rsp)
    movslq %r12d, %rdi
    shlq $2, %rdi
    call malloc@PLT
    movq %rax, %r13
    xorl %ecx, %ecx
.LprevPermOpt1cp:
    cmpl %r12d, %ecx
    jge .LprevPermOpt1cpd
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %edx
    movl %edx, (%r13,%rax,4)
    incl %ecx
    jmp .LprevPermOpt1cp
.LprevPermOpt1cpd:
    movl %r12d, %r14d
    subl $2, %r14d
.LprevPermOpt1i:
    testl %r14d, %r14d
    js .LprevPermOpt1done
    movslq %r14d, %rax
    movl (%r13,%rax,4), %edx
    movl %r14d, %ecx
    incl %ecx
    movslq %ecx, %rcx
    cmpl (%r13,%rcx,4), %edx
    jg .LprevPermOpt1found
    decl %r14d
    jmp .LprevPermOpt1i
.LprevPermOpt1found:
    movl %r12d, %ecx
    decl %ecx
.LprevPermOpt1j:
    movslq %ecx, %rax
    movl (%r13,%rax,4), %edx
    movslq %r14d, %rax
    cmpl (%r13,%rax,4), %edx
    jl .LprevPermOpt1jd
    decl %ecx
    jmp .LprevPermOpt1j
.LprevPermOpt1jd:
    movl %ecx, %eax
    decl %eax
    cmpl %r14d, %eax
    jle .LprevPermOpt1dd
    movslq %eax, %rax
    movl (%r13,%rax,4), %edx
    movslq %ecx, %rax
    cmpl (%r13,%rax,4), %edx
    jne .LprevPermOpt1dd
    decl %ecx
    jmp .LprevPermOpt1jd
.LprevPermOpt1dd:
    movslq %r14d, %rax
    movslq %ecx, %rdx
    movl (%r13,%rax,4), %r8d
    movl (%r13,%rdx,4), %r9d
    movl %r9d, (%r13,%rax,4)
    movl %r8d, (%r13,%rdx,4)
.LprevPermOpt1done:
    movq (%rsp), %rcx
    movl %r12d, (%rcx)
    movq %r13, %rax
    addq $8, %rsp
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

