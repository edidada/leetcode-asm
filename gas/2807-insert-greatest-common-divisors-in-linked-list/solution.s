# LeetCode 2807. Insert Greatest Common Divisors in Linked List
# struct ListNode *insertGreatestCommonDivisors(struct ListNode *head)
# 遍历相邻节点，在它们之间插入一个值为二者 gcd 的新节点。
# 为不依赖 libc，新节点来自静态节点池。
#
# System V AMD64 ABI: rdi = head, 返回值 rax

    .text
    .globl  insertGreatestCommonDivisors
    .type   insertGreatestCommonDivisors, @function
insertGreatestCommonDivisors:
    pushq   %rbx
    movq    %rdi, %rbx
    testq   %rdi, %rdi
    jz      .Ligc_done

    leaq    gcd_node_pool(%rip), %r8
    xorl    %r9d, %r9d              # 已使用节点数
    movq    %rdi, %r10              # 当前节点

.Ligc_loop:
    movq    8(%r10), %r11           # 后继节点
    testq   %r11, %r11
    jz      .Ligc_done

    movl    (%r10), %eax
    movl    (%r11), %ecx
.Ligc_gcd:
    testl   %ecx, %ecx
    jz      .Ligc_gcd_done
    xorl    %edx, %edx
    divl    %ecx
    movl    %ecx, %eax
    movl    %edx, %ecx
    jmp     .Ligc_gcd
.Ligc_gcd_done:
    movl    %r9d, %edx
    shll    $4, %edx
    addq    %r8, %rdx               # 新节点地址
    movl    %eax, (%rdx)
    movq    %r11, 8(%rdx)
    movq    %rdx, 8(%r10)
    incl    %r9d

    movq    %r11, %r10
    jmp     .Ligc_loop

.Ligc_done:
    movq    %rbx, %rax
    popq    %rbx
    ret
    .size   insertGreatestCommonDivisors, .-insertGreatestCommonDivisors

    .bss
    .align  8
gcd_node_pool:
    .zero   160000                  # 10000 个 {int val; struct ListNode *next;}

    .section .note.GNU-stack,"",@progbits