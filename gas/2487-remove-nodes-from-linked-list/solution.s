# LeetCode 2487. Remove Nodes From Linked List
# struct ListNode *removeNodes(struct ListNode *head)
# 先反转链表，再从头扫描并保留不小于已见最大值的节点，最后再反转回来。
# 效果等同于保留每个「右侧没有更大值」的节点。
#
# ListNode：val 在偏移 0，next 在偏移 8
# System V AMD64 ABI: rdi = head, 返回值 rax

    .text
    .globl  removeNodes
    .type   removeNodes, @function
removeNodes:
    # 第一次反转
    xorl    %eax, %eax              # prev
    movq    %rdi, %rdx              # cur
.Lrn_rev1:
    testq   %rdx, %rdx
    jz      .Lrn_rev1_done
    movq    8(%rdx), %rcx
    movq    %rax, 8(%rdx)
    movq    %rdx, %rax
    movq    %rcx, %rdx
    jmp     .Lrn_rev1
.Lrn_rev1_done:
    movq    %rax, %rdx              # cur
    xorl    %r8d, %r8d              # result head
    xorl    %r10d, %r10d            # result tail
    movl    $0x80000000, %r9d       # max seen
.Lrn_filt:
    testq   %rdx, %rdx
    jz      .Lrn_filt_done
    movq    8(%rdx), %r11           # next
    movl    (%rdx), %ecx
    cmpl    %r9d, %ecx
    jl      .Lrn_next
    movl    %ecx, %r9d
    movq    $0, 8(%rdx)
    testq   %r10, %r10
    jz      .Lrn_first
    movq    %rdx, 8(%r10)
    movq    %rdx, %r10
    jmp     .Lrn_next
.Lrn_first:
    movq    %rdx, %r8
    movq    %rdx, %r10
.Lrn_next:
    movq    %r11, %rdx
    jmp     .Lrn_filt
.Lrn_filt_done:
    # 第二次反转
    xorl    %eax, %eax
    movq    %r8, %rdx
.Lrn_rev2:
    testq   %rdx, %rdx
    jz      .Lrn_rev2_done
    movq    8(%rdx), %rcx
    movq    %rax, 8(%rdx)
    movq    %rdx, %rax
    movq    %rcx, %rdx
    jmp     .Lrn_rev2
.Lrn_rev2_done:
    ret
    .size   removeNodes, .-removeNodes

    .section .note.GNU-stack,"",@progbits