# LeetCode 174. Dungeon Game
# int calculateMinimumHP(int **dungeon, int dungeonSize, int *dungeonColSize)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 逆向 DP，单行滚动，越界处预置极大值。

    .bss
    .align 4
dp174:  .zero 820

    .text
    .globl  calculateMinimumHP
    .type   calculateMinimumHP, @function
calculateMinimumHP:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12
    movl    %esi, %r13d
    movl    (%rdx), %r14d
    leaq    dp174(%rip), %r15

    xorl    %ecx, %ecx
.Ldg_init:
    cmpl    %r14d, %ecx
    jg      .Ldg_init_done
    movl    $0x3f3f3f3f, (%r15,%rcx,4)
    incl    %ecx
    jmp     .Ldg_init
.Ldg_init_done:
    movl    %r13d, %ebx
    decl    %ebx
.Ldg_row:
    cmpl    $0, %ebx
    jl      .Ldg_done
    movl    %r14d, %ebp
    decl    %ebp
.Ldg_col:
    cmpl    $0, %ebp
    jl      .Ldg_row_done
    movl    %r13d, %ecx
    decl    %ecx
    cmpl    %ecx, %ebx
    jne     .Ldg_cell
    movl    %r14d, %ecx
    decl    %ecx
    cmpl    %ecx, %ebp
    jne     .Ldg_cell
    movl    $1, %eax
    jmp     .Ldg_min_ok
.Ldg_cell:
    movl    4(%r15,%rbp,4), %eax
    movl    (%r15,%rbp,4), %edx
    cmpl    %edx, %eax
    jle     .Ldg_min_ok
    movl    %edx, %eax
.Ldg_min_ok:
    movq    (%r12,%rbx,8), %rcx
    subl    (%rcx,%rbp,4), %eax
    cmpl    $1, %eax
    jge     .Ldg_store
    movl    $1, %eax
.Ldg_store:
    movl    %eax, (%r15,%rbp,4)
    decl    %ebp
    jmp     .Ldg_col
.Ldg_row_done:
    decl    %ebx
    jmp     .Ldg_row
.Ldg_done:
    movl    (%r15), %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   calculateMinimumHP, .-calculateMinimumHP

    .section .note.GNU-stack,"",@progbits