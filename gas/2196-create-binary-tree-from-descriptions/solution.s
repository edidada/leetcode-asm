# LeetCode 2196. Create Binary Tree From Descriptions
# struct TreeNode *createBinaryTree(int **descriptions, int descriptionsSize,
#                                  int *descriptionsColSize)
# 节点值不超过 100000，用静态数组当节点池：直接按下标建立父子指针，
# 同时记录哪些值出现过、哪些值当过孩子，最后没当过孩子的就是根。
#
# TreeNode: val 偏移 0，left 偏移 8，right 偏移 16
# descriptions[i] = [parent, child, isLeft]

    .text
    .globl  createBinaryTree
    .type   createBinaryTree, @function
createBinaryTree:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14

    movq    %rdi, %r12              # descriptions
    movl    %esi, %r13d             # descriptionsSize

    # 清空节点池与标记数组
    leaq    bt_nodes(%rip), %rdi
    movl    $300003, %ecx
    xorl    %eax, %eax
    cld
    rep stosq

    leaq    bt_seen(%rip), %rdi
    movl    $100001, %ecx
    rep stosb

    leaq    bt_haspar(%rip), %rdi
    movl    $100001, %ecx
    rep stosb

    leaq    bt_nodes(%rip), %rbx
    xorl    %r14d, %r14d            # i = 0

.Lbt_loop:
    cmpl    %r13d, %r14d
    jge     .Lbt_find_root

    movq    (%r12,%r14,8), %rax     # 当前三元组
    movl    (%rax), %ecx            # parent
    movl    4(%rax), %edx           # child
    movl    8(%rax), %r8d           # isLeft

    leaq    bt_seen(%rip), %r9
    movb    $1, (%r9,%rcx)
    movb    $1, (%r9,%rdx)
    leaq    bt_haspar(%rip), %r10
    movb    $1, (%r10,%rdx)

    # 孩子节点
    imulq   $24, %rdx, %r11
    addq    %rbx, %r11
    movl    %edx, (%r11)

    # 父亲节点
    imulq   $24, %rcx, %rax
    addq    %rbx, %rax
    movl    %ecx, (%rax)
    testl   %r8d, %r8d
    jz      .Lbt_set_right
    movq    %r11, 8(%rax)
    jmp     .Lbt_next
.Lbt_set_right:
    movq    %r11, 16(%rax)
.Lbt_next:
    incl    %r14d
    jmp     .Lbt_loop

.Lbt_find_root:
    movl    $1, %ecx
.Lbt_fr:
    cmpl    $100001, %ecx
    jge     .Lbt_none
    leaq    bt_seen(%rip), %r9
    cmpb    $0, (%r9,%rcx)
    je      .Lbt_next_v
    leaq    bt_haspar(%rip), %r10
    cmpb    $0, (%r10,%rcx)
    jne     .Lbt_next_v
    imulq   $24, %rcx, %rax
    addq    %rbx, %rax
    jmp     .Lbt_out
.Lbt_next_v:
    incl    %ecx
    jmp     .Lbt_fr
.Lbt_none:
    xorl    %eax, %eax
.Lbt_out:
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   createBinaryTree, .-createBinaryTree

    .bss
    .align  8
bt_nodes:
    .zero   2400024
bt_seen:
    .zero   100001
bt_haspar:
    .zero   100001

    .section .note.GNU-stack,"",@progbits