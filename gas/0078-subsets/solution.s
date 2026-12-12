# LeetCode 78. Subsets
# int **subsets(int *nums, int numsSize, int *returnSize, int **returnColumnSizes)

    .bss
    .align 8
.Lsb_nums:
    .zero 40
.Lsb_buf:
    .zero 40960
.Lsb_out:
    .zero 8192
.Lsb_cols:
    .zero 4096

    .text
    .globl subsets
    .type subsets, @function
subsets:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp

    movq    %rdi, %r12
    movl    %esi, %r13d
    movq    %rdx, %r14
    movq    %rcx, %r15

    leaq    .Lsb_nums(%rip), %rbx
    xorl    %ecx, %ecx
.Lsb_cp:
    cmpl    %r13d, %ecx
    jge     .Lsb_cp_done
    movslq  %ecx, %rax
    movl    (%r12,%rax,4), %edx
    movl    %edx, (%rbx,%rax,4)
    incl    %ecx
    jmp     .Lsb_cp
.Lsb_cp_done:
    movl    %r13d, %ecx
    movl    $1, %eax
    shll    %cl, %eax
    movl    %eax, %r8d
    xorl    %r9d, %r9d
.Lsb_mask:
    cmpl    %r8d, %r9d
    jge     .Lsb_done
    xorl    %r10d, %r10d
    xorl    %r11d, %r11d
.Lsb_elem:
    cmpl    %r13d, %r11d
    jge     .Lsb_elem_done
    movl    %r11d, %ecx
    movl    $1, %eax
    shll    %cl, %eax
    testl   %r9d, %eax
    jz      .Lsb_elem_next
    movl    %r9d, %eax
    imull   $10, %eax, %eax
    addl    %r10d, %eax
    movslq  %eax, %rax
    leaq    .Lsb_buf(%rip), %rdx
    movslq  %r11d, %rcx
    movl    (%rbx,%rcx,4), %esi
    movl    %esi, (%rdx,%rax,4)
    incl    %r10d
.Lsb_elem_next:
    incl    %r11d
    jmp     .Lsb_elem
.Lsb_elem_done:
    movl    %r9d, %eax
    imull   $10, %eax, %eax
    movslq  %eax, %rax
    leaq    .Lsb_buf(%rip), %rdx
    leaq    (%rdx,%rax,4), %rdx
    leaq    .Lsb_out(%rip), %rax
    movslq  %r9d, %rcx
    movq    %rdx, (%rax,%rcx,8)
    leaq    .Lsb_cols(%rip), %rax
    movl    %r10d, (%rax,%rcx,4)
    incl    %r9d
    jmp     .Lsb_mask

.Lsb_done:
    movl    %r13d, %ecx
    movl    $1, %eax
    shll    %cl, %eax
    movl    %eax, (%r14)
    leaq    .Lsb_cols(%rip), %rax
    movq    %rax, (%r15)
    leaq    .Lsb_out(%rip), %rax

    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size subsets, .-subsets

    .section .note.GNU-stack,"",@progbits
