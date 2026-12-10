# LeetCode 1609. Even Odd Tree
# bool isEvenOddTree(struct TreeNode *root)
# 按层 BFS：偶数层要求奇数且严格递增，奇数层要求偶数且严格递减。
#
# TreeNode: val 在偏移 0，left 在偏移 8，right 在偏移 16
# System V AMD64 ABI: rdi = root, 返回值 eax

    .text
    .globl  isEvenOddTree
    .type   isEvenOddTree, @function
isEvenOddTree:
    testq   %rdi, %rdi
    jz      .Leo_true

    leaq    eot_queue(%rip), %r11
    movq    %rdi, (%r11)            # 根节点入队
    xorl    %r8d, %r8d              # head = 0
    movl    $1, %r9d                # tail = 1
    xorl    %r10d, %r10d            # level = 0

.Leo_level:
    cmpl    %r9d, %r8d
    jge     .Leo_true
    movl    %r9d, %ecx              # 本层结束位置
    xorl    %esi, %esi              # prev
    xorl    %edi, %edi              # have_prev

.Leo_node:
    cmpl    %ecx, %r8d
    jge     .Leo_next_level
    movq    (%r11,%r8,8), %rax
    incl    %r8d
    movl    (%rax), %edx            # val

    testl   $1, %r10d
    jnz     .Leo_odd_level

    # 偶数层：val 必须为奇数，且严格递增
    testl   $1, %edx
    jz      .Leo_false
    testl   %edi, %edi
    jz      .Leo_even_set
    cmpl    %esi, %edx
    jle     .Leo_false
.Leo_even_set:
    movl    %edx, %esi
    movl    $1, %edi
    jmp     .Leo_enqueue

.Leo_odd_level:
    # 奇数层：val 必须为偶数，且严格递减
    testl   $1, %edx
    jnz     .Leo_false
    testl   %edi, %edi
    jz      .Leo_odd_set
    cmpl    %esi, %edx
    jge     .Leo_false
.Leo_odd_set:
    movl    %edx, %esi
    movl    $1, %edi

.Leo_enqueue:
    movq    8(%rax), %rdx           # left
    testq   %rdx, %rdx
    jz      .Leo_enqueue_right
    movq    %rdx, (%r11,%r9,8)
    incl    %r9d
.Leo_enqueue_right:
    movq    16(%rax), %rdx          # right
    testq   %rdx, %rdx
    jz      .Leo_node
    movq    %rdx, (%r11,%r9,8)
    incl    %r9d
    jmp     .Leo_node

.Leo_next_level:
    incl    %r10d
    jmp     .Leo_level

.Leo_true:
    movl    $1, %eax
    ret

.Leo_false:
    xorl    %eax, %eax
    ret
    .size   isEvenOddTree, .-isEvenOddTree

    .bss
    .align  8
eot_queue:
    .zero   1600000

    .section .note.GNU-stack,"",@progbits