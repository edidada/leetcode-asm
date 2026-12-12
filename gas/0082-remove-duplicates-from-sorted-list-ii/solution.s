# LeetCode 82. Remove Duplicates from Sorted List II
# struct ListNode *deleteDuplicates(struct ListNode *head)

    .text
    .globl deleteDuplicates
    .type deleteDuplicates, @function
deleteDuplicates:
    pushq   %rbx
    pushq   %r12
    subq    $16, %rsp

    leaq    (%rsp), %rbx
    movq    %rdi, 8(%rbx)
    movq    %rbx, %r12
    movq    %rdi, %rcx
.Ld2_loop:
    testq   %rcx, %rcx
    jz      .Ld2_done
    movq    8(%rcx), %r8
    testq   %r8, %r8
    jz      .Ld2_advance
    movl    (%rcx), %eax
    cmpl    %eax, (%r8)
    jne     .Ld2_advance
.Ld2_run:
    testq   %rcx, %rcx
    jz      .Ld2_run_done
    cmpl    %eax, (%rcx)
    jne     .Ld2_run_done
    movq    8(%rcx), %rcx
    jmp     .Ld2_run
.Ld2_run_done:
    movq    %rcx, 8(%r12)
    jmp     .Ld2_loop
.Ld2_advance:
    movq    %rcx, %r12
    movq    %r8, %rcx
    jmp     .Ld2_loop

.Ld2_done:
    movq    8(%rbx), %rax
    addq    $16, %rsp
    popq    %r12
    popq    %rbx
    ret
    .size deleteDuplicates, .-deleteDuplicates

    .section .note.GNU-stack,"",@progbits
