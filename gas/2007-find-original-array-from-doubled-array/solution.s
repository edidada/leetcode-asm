# LeetCode 2007. Find Original Array From Doubled Array
# int *findOriginalArray(int *changed, int changedSize, int *returnSize)
# 排序后从小到大配对 x 与 2x；任一元素无法配对就返回空数组。
#
# System V AMD64 ABI: rdi = changed, esi = changedSize, rdx = returnSize

    .text
    .globl  findOriginalArray
    .type   findOriginalArray, @function
findOriginalArray:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %rbx              # changed
    movl    %esi, %r12d             # n
    movq    %rdx, %r13              # returnSize
    leaq    changed_counts(%rip), %r14
    leaq    original_array(%rip), %r15

    xorl    %ecx, %ecx
.Lfo_clear:
    cmpl    $100002, %ecx
    jge     .Lfo_cleared
    movl    $0, (%r14,%rcx,4)
    incl    %ecx
    jmp     .Lfo_clear
.Lfo_cleared:
    testl   %r12d, %r12d
    jz      .Lfo_empty
    testl   $1, %r12d
    jnz     .Lfo_empty

    movq    %rbx, %rdi
    movl    %r12d, %esi
    call    .Lint_sort

    xorl    %ecx, %ecx
.Lfo_count:
    cmpl    %r12d, %ecx
    jge     .Lfo_consume
    movl    (%rbx,%rcx,4), %eax
    incl    (%r14,%rax,4)
    incl    %ecx
    jmp     .Lfo_count

.Lfo_consume:
    xorl    %r8d, %r8d              # result length

    # 0 只能和 0 配对
    movl    (%r14), %eax
    testl   $1, %eax
    jnz     .Lfo_empty
    shrl    $1, %eax
    xorl    %ecx, %ecx
.Lfo_zero_loop:
    cmpl    %eax, %ecx
    jge     .Lfo_zero_done
    movl    $0, (%r15,%r8,4)
    incl    %r8d
    incl    %ecx
    jmp     .Lfo_zero_loop
.Lfo_zero_done:
    movl    $0, (%r14)

    movl    $1, %ecx                # x
.Lfo_loop_x:
    cmpl    $100001, %ecx
    jge     .Lfo_ok
    movl    (%r14,%rcx,4), %eax
    testl   %eax, %eax
    jz      .Lfo_next_x
    leal    (%rcx,%rcx), %edx
    cmpl    $100001, %edx
    jge     .Lfo_empty
    movl    (%r14,%rdx,4), %eax
    testl   %eax, %eax
    jz      .Lfo_empty
    decl    (%r14,%rcx,4)
    decl    (%r14,%rdx,4)
    movl    %ecx, (%r15,%r8,4)
    incl    %r8d
    jmp     .Lfo_loop_x
.Lfo_next_x:
    incl    %ecx
    jmp     .Lfo_loop_x

.Lfo_ok:
    movl    %r8d, (%r13)
    movq    %r15, %rax
    jmp     .Lfo_restore
.Lfo_empty:
    movl    $0, (%r13)
    movq    %r15, %rax

.Lfo_restore:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   findOriginalArray, .-findOriginalArray

# void int_sift(int *a, int start, int end)
.Lint_sift:
    movl    %esi, %eax
    movl    (%rdi,%rax,4), %r8d
.Lis_loop:
    leal    1(%rax,%rax), %ecx
    cmpl    %edx, %ecx
    jge     .Lis_place
    leal    1(%rcx), %r9d
    cmpl    %edx, %r9d
    jge     .Lis_no_right
    movl    (%rdi,%rcx,4), %r10d
    movl    (%rdi,%r9,4), %r11d
    cmpl    %r10d, %r11d
    jle     .Lis_no_right
    movl    %r9d, %ecx
.Lis_no_right:
    movl    (%rdi,%rcx,4), %r10d
    cmpl    %r10d, %r8d
    jge     .Lis_place
    movl    %r10d, (%rdi,%rax,4)
    movl    %ecx, %eax
    jmp     .Lis_loop
.Lis_place:
    movl    %r8d, (%rdi,%rax,4)
    ret

# void int_sort(int *a, int n)
.Lint_sort:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    movq    %rdi, %rbx
    movl    %esi, %r12d
    cmpl    $2, %r12d
    jl      .Lis_done
    movl    %r12d, %r13d
    shrl    $1, %r13d
    decl    %r13d
.Lis_build:
    movq    %rbx, %rdi
    movl    %r13d, %esi
    movl    %r12d, %edx
    call    .Lint_sift
    decl    %r13d
    jns     .Lis_build
    movl    %r12d, %r13d
    decl    %r13d
.Lis_extract:
    movl    (%rbx), %eax
    movl    (%rbx,%r13,4), %ecx
    movl    %ecx, (%rbx)
    movl    %eax, (%rbx,%r13,4)
    movq    %rbx, %rdi
    xorl    %esi, %esi
    movl    %r13d, %edx
    call    .Lint_sift
    decl    %r13d
    jnz     .Lis_extract
.Lis_done:
    popq    %r13
    popq    %r12
    popq    %rbx
    ret

    .bss
    .align  4
changed_counts:
    .zero   400008
original_array:
    .zero   200000

    .section .note.GNU-stack,"",@progbits