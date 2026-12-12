# LeetCode 102. Binary Tree Level Order Traversal
# int **levelOrder(struct TreeNode *root, int *returnSize, int **returnColumnSizes)
# GAS (AT&T syntax) / System V AMD64 ABI
# TreeNode: val 0, left 8, right 16

    .text
    .globl  levelOrder
    .type   levelOrder, @function
levelOrder:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp
    movq    %rdi, %r14
    movq    %rsi, %r12
    movq    %rdx, %r13
    movl    $32768, %edi
    call    malloc@PLT
    movq    %rax, %rbx
    movl    $16384, %edi
    call    malloc@PLT
    movq    %rax, %rbp
    movl    $0, bfs_rc(%rip)
    testq   %r14, %r14
    jz      .LlevelOrder_done
    leaq    bfs_q1(%rip), %rax
    movq    %rax, bfs_cur(%rip)
    leaq    bfs_q2(%rip), %rax
    movq    %rax, bfs_nxt(%rip)
    movq    bfs_cur(%rip), %rax
    movq    %r14, (%rax)
    movl    $1, bfs_nc(%rip)

.LlevelOrder_level:
    movl    bfs_nc(%rip), %ecx
    testl   %ecx, %ecx
    jz      .LlevelOrder_done
    movl    %ecx, %edi
    shll    $2, %edi
    call    malloc@PLT
    movq    %rax, bfs_row(%rip)
    movl    bfs_rc(%rip), %edx
    movslq  %edx, %rdx
    movq    %rax, (%rbx,%rdx,8)
    movl    bfs_nc(%rip), %eax
    movl    %eax, (%rbp,%rdx,4)
    movq    bfs_row(%rip), %r15
    movq    bfs_cur(%rip), %r10
    movq    bfs_nxt(%rip), %r11
    xorl    %r8d, %r8d
    xorl    %r9d, %r9d
.LlevelOrder_child:
    cmpl    bfs_nc(%rip), %r8d
    jge     .LlevelOrder_cd
    movslq  %r8d, %rcx
    movq    (%r10,%rcx,8), %rax
    movl    (%rax), %edx
    movl    %edx, (%r15,%rcx,4)
    movq    8(%rax), %rdx
    testq   %rdx, %rdx
    jz      .LlevelOrder_nr
    movslq  %r9d, %rcx
    movq    %rdx, (%r11,%rcx,8)
    incl    %r9d
.LlevelOrder_nr:
    movq    16(%rax), %rdx
    testq   %rdx, %rdx
    jz      .LlevelOrder_nn
    movslq  %r9d, %rcx
    movq    %rdx, (%r11,%rcx,8)
    incl    %r9d
.LlevelOrder_nn:
    incl    %r8d
    jmp     .LlevelOrder_child
.LlevelOrder_cd:
    movq    bfs_cur(%rip), %rax
    movq    bfs_nxt(%rip), %rdx
    movq    %rdx, bfs_cur(%rip)
    movq    %rax, bfs_nxt(%rip)
    movl    %r9d, bfs_nc(%rip)
    incl    bfs_rc(%rip)
    jmp     .LlevelOrder_level

.LlevelOrder_done:    movl    bfs_rc(%rip), %eax
    movl    %eax, (%r12)
    movq    %rbp, (%r13)
    movq    %rbx, %rax
    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   levelOrder, .-levelOrder

    .bss
    .align  8
bfs_q1:
    .zero   8192*8
bfs_q2:
    .zero   8192*8
bfs_cur:
    .zero   8
bfs_nxt:
    .zero   8
bfs_nc:
    .zero   4
bfs_row:
    .zero   8
bfs_rc:
    .zero   4

    .section .note.GNU-stack,"",@progbits
