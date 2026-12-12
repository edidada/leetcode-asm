# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3542. Minimum Operations to Convert All Elements to Zero
    # int minimumOperations(int *nums, int numsSize)
    # 维护一个单调不减的“层”栈：遇到更小的值弹栈，遇到与栈顶相同的值无需新操作，
    # 遇到更大的值或空栈则需要一次新操作。0 会清空栈。
    #
    # System V AMD64 ABI
    .bss
    .balign 4
mo_stack:
    .zero 100002 * 4
    .text
    .globl minimumOperations
minimumOperations:
    leaq mo_stack(%rip), %r8
    xorl %eax, %eax
    xorl %r9d, %r9d
    xorl %ecx, %ecx
.LminimumOperationsloop:
    cmpl %esi, %ecx
    jge .LminimumOperationsdone
    movl (%rdi,%rcx,4), %edx
    cmpl $0, %edx
    jne .LminimumOperationspop_loop
    xorl %r9d, %r9d
    jmp .LminimumOperationsnext
.LminimumOperationspop_loop:
    testl %r9d, %r9d
    jz .LminimumOperationspush
    movl -4(%r8,%r9,4), %r10d
    cmpl %edx, %r10d
    jl .LminimumOperationspush
    je .LminimumOperationsnext
    decl %r9d
    jmp .LminimumOperationspop_loop
.LminimumOperationspush:
    movl %edx, (%r8,%r9,4)
    incl %r9d
    incl %eax
.LminimumOperationsnext:
    incl %ecx
    jmp .LminimumOperationsloop
.LminimumOperationsdone:
    ret
    .section .note.GNU-stack,"",@progbits

