# LeetCode 200. Number of Islands
# int numIslands(char **grid, int rows, int cols)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = grid, esi = rows, edx = cols
# 显式栈洪水填充，原地把 '1' 改成 '0'

    .text
    .globl  numIslands
    .type   numIslands, @function
numIslands:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %r13              # grid
    movl    %esi, %r14d             # rows
    movl    %edx, %ebp              # cols
    xorl    %r15d, %r15d            # 岛屿数
    leaq    ni_stack(%rip), %r12
    xorl    %ebx, %ebx              # i
.Lni_i:
    cmpl    %r14d, %ebx
    jge     .Lni_done
    xorl    %ecx, %ecx              # j
.Lni_j:
    cmpl    %ebp, %ecx
    jge     .Lni_next_i
    movq    (%r13,%rbx,8), %rax
    cmpb    $49, (%rax,%rcx)        # '1'
    jne     .Lni_j_next
    incl    %r15d
    movl    %ebx, %r11d
    imull   %ebp, %r11d
    addl    %ecx, %r11d             # i * cols + j
    movl    %r11d, (%r12)
    movl    $1, %r10d               # 栈深
.Lni_flood:
    testl   %r10d, %r10d
    jz      .Lni_j_next
    decl    %r10d
    movl    (%r12,%r10,4), %r11d
    movl    %r11d, %eax
    xorl    %edx, %edx
    divl    %ebp                    # eax = r, edx = c
    movl    %eax, %r8d
    movl    %edx, %r9d
    movq    (%r13,%r8,8), %rax
    cmpb    $49, (%rax,%r9)
    jne     .Lni_flood
    movb    $48, (%rax,%r9)         # 标记已访问
    testl   %r8d, %r8d
    jz      .Lni_no_up
    movl    %r8d, %eax
    decl    %eax
    movq    (%r13,%rax,8), %rdx
    cmpb    $49, (%rdx,%r9)
    jne     .Lni_no_up
    imull   %ebp, %eax
    addl    %r9d, %eax
    movl    %eax, (%r12,%r10,4)
    incl    %r10d
.Lni_no_up:
    movl    %r8d, %eax
    incl    %eax
    cmpl    %r14d, %eax
    jge     .Lni_no_down
    movq    (%r13,%rax,8), %rdx
    cmpb    $49, (%rdx,%r9)
    jne     .Lni_no_down
    imull   %ebp, %eax
    addl    %r9d, %eax
    movl    %eax, (%r12,%r10,4)
    incl    %r10d
.Lni_no_down:
    testl   %r9d, %r9d
    jz      .Lni_no_left
    movl    %r9d, %eax
    decl    %eax
    movq    (%r13,%r8,8), %rdx
    cmpb    $49, (%rdx,%rax)
    jne     .Lni_no_left
    movl    %r8d, %edx
    imull   %ebp, %edx
    addl    %eax, %edx
    movl    %edx, (%r12,%r10,4)
    incl    %r10d
.Lni_no_left:
    movl    %r9d, %eax
    incl    %eax
    cmpl    %ebp, %eax
    jge     .Lni_no_right
    movq    (%r13,%r8,8), %rdx
    cmpb    $49, (%rdx,%rax)
    jne     .Lni_no_right
    movl    %r8d, %edx
    imull   %ebp, %edx
    addl    %eax, %edx
    movl    %edx, (%r12,%r10,4)
    incl    %r10d
.Lni_no_right:
    jmp     .Lni_flood
.Lni_j_next:
    incl    %ecx
    jmp     .Lni_j
.Lni_next_i:
    incl    %ebx
    jmp     .Lni_i
.Lni_done:
    movl    %r15d, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   numIslands, .-numIslands

    .bss
    .align  8
ni_stack:
    .zero   400000

    .section .note.GNU-stack,"",@progbits