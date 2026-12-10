# LeetCode 98. Validate Binary Search Tree
# int isValidBST(struct TreeNode *root)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = root, 返回值 eax
# 递归 + 64 位开区间上下界（TreeNode: val 0, left 8, right 16）

    .text
    .globl  isValidBST
    .type   isValidBST, @function
isValidBST:
    movabsq $0x8000000000000000, %rsi   # lo = INT64_MIN
    movabsq $0x7fffffffffffffff, %rdx   # hi = INT64_MAX
    jmp     .Lbst_check
    .size   isValidBST, .-isValidBST

.Lbst_check:
    testq   %rdi, %rdi
    jz      .Lbst_good
    movslq  (%rdi), %r8             # 当前结点值
    cmpq    %rsi, %r8
    jle     .Lbst_bad               # val <= lo
    cmpq    %rdx, %r8
    jge     .Lbst_bad               # val >= hi
    pushq   %rbx
    movq    %rdi, %rbx
    movq    %rsi, %r9
    movq    8(%rbx), %rdi
    movq    %r8, %rdx               # 左子树上界 = val
    call    .Lbst_check
    testl   %eax, %eax
    jz      .Lbst_left_bad
    movq    16(%rbx), %rdi
    movslq  (%rbx), %rsi            # 右子树下界 = val
    movabsq $0x7fffffffffffffff, %rdx
    call    .Lbst_check
    popq    %rbx
    ret
.Lbst_left_bad:
    popq    %rbx
    xorl    %eax, %eax
    ret
.Lbst_good:
    movl    $1, %eax
    ret
.Lbst_bad:
    xorl    %eax, %eax
    ret

    .section .note.GNU-stack,"",@progbits