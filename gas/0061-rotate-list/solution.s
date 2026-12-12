# LeetCode 61. Rotate List
# struct ListNode *rotateRight(struct ListNode *head, int k)

    .text
    .globl rotateRight
    .type rotateRight, @function
rotateRight:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    subq    $8, %rsp

    movq    %rdi, %rbx
    movl    %esi, %r12d
    testq   %rbx, %rbx
    jz      .Lrt_head
    movq    8(%rbx), %rax
    testq   %rax, %rax
    jz      .Lrt_head

    movl    $1, %ecx
    movq    %rbx, %rdx
.Lrt_len:
    movq    8(%rdx), %rdx
    testq   %rdx, %rdx
    jz      .Lrt_len_done
    incl    %ecx
    jmp     .Lrt_len
.Lrt_len_done:
    movl    %ecx, %r13d
    movl    %r12d, %eax
    xorl    %edx, %edx
    divl    %r13d
    movl    %edx, %r12d
    testl   %r12d, %r12d
    jz      .Lrt_head

    movq    %rbx, %rdx
.Lrt_tail:
    movq    8(%rdx), %rax
    testq   %rax, %rax
    jz      .Lrt_tail_done
    movq    %rax, %rdx
    jmp     .Lrt_tail
.Lrt_tail_done:
    movq    %rbx, 8(%rdx)

    movl    %r13d, %ecx
    subl    %r12d, %ecx
    decl    %ecx
    movq    %rbx, %rax
.Lrt_step:
    testl   %ecx, %ecx
    jz      .Lrt_step_done
    movq    8(%rax), %rax
    decl    %ecx
    jmp     .Lrt_step
.Lrt_step_done:
    movq    8(%rax), %r14
    movq    $0, 8(%rax)
    movq    %r14, %rax
    jmp     .Lrt_done

.Lrt_head:
    movq    %rbx, %rax
.Lrt_done:
    addq    $8, %rsp
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size rotateRight, .-rotateRight

    .section .note.GNU-stack,"",@progbits
