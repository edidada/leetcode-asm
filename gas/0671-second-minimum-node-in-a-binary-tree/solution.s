# LeetCode 671. Second Minimum Node In a Binary Tree
# int findSecondMinimumValue(struct TreeNode *root)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = root, 返回值 eax
# 显式栈遍历所有结点，找严格大于根值的最小值

    .text
    .globl  findSecondMinimumValue
    .type   findSecondMinimumValue, @function
findSecondMinimumValue:
    testq   %rdi, %rdi
    jz      .Lsmv_none
    leaq    second_min_stack(%rip), %r8
    movq    %rdi, (%r8)
    movl    $1, %ecx                # 栈深
    movl    (%rdi), %r9d            # 根值即最小值
    movabsq $0x7FFFFFFFFFFFFFFF, %r12
    movq    %r12, %r11              # 次小值
.Lsmv_loop:
    testl   %ecx, %ecx
    jz      .Lsmv_check
    decl    %ecx
    movq    (%r8,%rcx,8), %rdi
    movl    (%rdi), %eax
    cmpl    %r9d, %eax
    jle     .Lsmv_push_children
    cmpq    %r11, %rax
    jge     .Lsmv_push_children
    movq    %rax, %r11
.Lsmv_push_children:
    movq    8(%rdi), %rdx
    testq   %rdx, %rdx
    jz      .Lsmv_right
    movq    %rdx, (%r8,%rcx,8)
    incl    %ecx
.Lsmv_right:
    movq    16(%rdi), %rdx
    testq   %rdx, %rdx
    jz      .Lsmv_loop
    movq    %rdx, (%r8,%rcx,8)
    incl    %ecx
    jmp     .Lsmv_loop
.Lsmv_check:
    cmpq    %r12, %r11
    je      .Lsmv_none
    movl    %r11d, %eax
    ret
.Lsmv_none:
    movl    $-1, %eax
    ret
    .size   findSecondMinimumValue, .-findSecondMinimumValue

    .bss
second_min_stack:
    .zero   80000

    .section .note.GNU-stack,"",@progbits