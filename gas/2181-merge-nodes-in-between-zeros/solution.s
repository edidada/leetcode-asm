# LeetCode 2181. Merge Nodes in Between Zeros
# struct ListNode *mergeNodes(struct ListNode *head)
# 跳过开头的 0，把每段非零节点的和写回该段第一个节点，
# 再把各段首节点依次连接起来。
#
# ListNode: val 在偏移 0，next 在偏移 8

    .text
    .globl  mergeNodes
    .type   mergeNodes, @function
mergeNodes:
    movq    8(%rdi), %rdi           # cur = head->next
    testq   %rdi, %rdi
    jz      .Lmn_null
    cmpl    $0, (%rdi)
    je      .Lmn_null               # 只有末尾的 0

    xorl    %r8d, %r8d              # 新链表头
    xorl    %r9d, %r9d              # 新链表尾
    movq    %rdi, %r10              # cur

.Lmn_loop:
    testq   %r10, %r10
    jz      .Lmn_done
    movq    %r10, %r11              # 当前段首节点
    xorl    %eax, %eax              # 段内和

.Lmn_sum:
    movl    (%r10), %ecx
    testl   %ecx, %ecx
    jz      .Lmn_segment_end
    addl    %ecx, %eax
    movq    8(%r10), %r10
    jmp     .Lmn_sum

.Lmn_segment_end:
    movl    %eax, (%r11)            # 段首写入和
    movq    8(%r10), %rdx           # 下一个 0 之后的节点
    movq    %rdx, 8(%r11)
    testq   %r8, %r8
    jnz     .Lmn_link_tail
    movq    %r11, %r8
    jmp     .Lmn_set_tail
.Lmn_link_tail:
    movq    %r11, 8(%r9)
.Lmn_set_tail:
    movq    %r11, %r9
    movq    %rdx, %r10
    jmp     .Lmn_loop

.Lmn_done:
    movq    %r8, %rax
    ret

.Lmn_null:
    xorl    %eax, %eax
    ret
    .size   mergeNodes, .-mergeNodes

    .section .note.GNU-stack,"",@progbits