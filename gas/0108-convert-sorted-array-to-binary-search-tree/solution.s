# LeetCode 108. Convert Sorted Array to Binary Search Tree
# struct TreeNode *sortedArrayToBST(int *nums, int numsSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums, esi = numsSize, 返回值 rax
# 取中点作根递归建树，天然平衡；结点取自静态对象池

    .text
    .globl  sortedArrayToBST
    .type   sortedArrayToBST, @function
sortedArrayToBST:
    movq    $0, bst_next(%rip)      # 池指针归零
    movl    %esi, %edx
    decl    %edx                    # hi = n - 1
    xorl    %esi, %esi              # lo = 0
    jmp     .Lbst_build
    .size   sortedArrayToBST, .-sortedArrayToBST

.Lbst_build:
    cmpl    %edx, %esi
    jg      .Lbst_none
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %rbx              # nums
    movl    %esi, %r12d             # lo
    movl    %edx, %r13d             # hi
    movl    %r12d, %r14d
    addl    %r13d, %r14d
    sarl    $1, %r14d               # mid
    movq    bst_next(%rip), %rax
    incq    bst_next(%rip)
    imulq   $24, %rax, %rax         # 每个结点 24 字节
    leaq    bst_pool(%rip), %r15
    addq    %rax, %r15
    movslq  %r14d, %rcx
    movl    (%rbx,%rcx,4), %edx
    movl    %edx, (%r15)            # node->val
    movq    $0, 8(%r15)             # node->left = NULL
    movq    $0, 16(%r15)            # node->right = NULL
    movq    %rbx, %rdi
    movl    %r12d, %esi
    movl    %r14d, %edx
    decl    %edx
    call    .Lbst_build             # 左子树 [lo, mid-1]
    movq    %rax, 8(%r15)
    movq    %rbx, %rdi
    movl    %r14d, %esi
    incl    %esi
    movl    %r13d, %edx
    call    .Lbst_build             # 右子树 [mid+1, hi]
    movq    %rax, 16(%r15)
    movq    %r15, %rax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
.Lbst_none:
    xorl    %eax, %eax
    ret

    .bss
    .align  8
bst_next:
    .zero   8
bst_pool:
    .zero   240024

    .section .note.GNU-stack,"",@progbits