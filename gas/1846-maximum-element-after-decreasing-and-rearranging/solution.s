# LeetCode 1846. Maximum Element After Decreasing and Rearranging
# int maximumElementAfterDecrementingAndRearranging(int *arr, int arrSize)
# 排序后令第一个元素为 1，之后每个元素最多取前一个元素加 1，
# 即 cur = min(arr[i], cur + 1)。
#
# System V AMD64 ABI: rdi = arr, esi = arrSize

    .text
    .globl  maximumElementAfterDecrementingAndRearranging
    .type   maximumElementAfterDecrementingAndRearranging, @function
maximumElementAfterDecrementingAndRearranging:
    cmpl    $0, %esi
    jle     .Lme_zero
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    movq    %rdi, %r12              # arr
    movl    %esi, %r13d             # n
    leaq    rearrange_sorted(%rip), %r14

    xorl    %ecx, %ecx
.Lme_copy:
    cmpl    %r13d, %ecx
    jge     .Lme_sorted
    movl    (%r12,%rcx,4), %eax
    movl    %eax, (%r14,%rcx,4)
    incl    %ecx
    jmp     .Lme_copy

.Lme_sorted:
    movq    %r14, %rdi
    movl    %r13d, %esi
    call    .Lheap_sort_i32

    movl    $1, %eax                # cur
    movl    $1, %ecx
.Lme_loop:
    cmpl    %r13d, %ecx
    jge     .Lme_done
    movl    (%r14,%rcx,4), %edx
    leal    1(%rax), %r8d
    cmpl    %r8d, %edx
    jle     .Lme_set
    movl    %r8d, %edx
.Lme_set:
    movl    %edx, %eax
    incl    %ecx
    jmp     .Lme_loop

.Lme_done:
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret

.Lme_zero:
    xorl    %eax, %eax
    ret
    .size   maximumElementAfterDecrementingAndRearranging, .-maximumElementAfterDecrementingAndRearranging

# void heap_sort_i32(int *a, int n)
.Lheap_sort_i32:
    cmpl    $2, %esi
    jl      .Lhs_ret
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    movq    %rdi, %rbx
    movl    %esi, %r12d
    movl    %esi, %r13d
    shrl    $1, %r13d
    decl    %r13d
.Lhs_build:
    movq    %rbx, %rdi
    movl    %r13d, %esi
    movl    %r12d, %edx
    call    .Lsift_down_i32
    decl    %r13d
    jns     .Lhs_build
    movl    %r12d, %r13d
    decl    %r13d
.Lhs_extract:
    movl    (%rbx), %eax
    movl    (%rbx,%r13,4), %ecx
    movl    %ecx, (%rbx)
    movl    %eax, (%rbx,%r13,4)
    movq    %rbx, %rdi
    xorl    %esi, %esi
    movl    %r13d, %edx
    call    .Lsift_down_i32
    decl    %r13d
    jnz     .Lhs_extract
    popq    %r13
    popq    %r12
    popq    %rbx
.Lhs_ret:
    ret

# void sift_down_i32(int *a, int start, int end)
.Lsift_down_i32:
    movl    %esi, %eax
    movl    (%rdi,%rax,4), %r8d
.Lsd_loop:
    leal    1(%rax,%rax), %ecx
    cmpl    %edx, %ecx
    jge     .Lsd_place
    leal    1(%rcx), %r9d
    cmpl    %edx, %r9d
    jge     .Lsd_no_right
    movl    (%rdi,%rcx,4), %r10d
    movl    (%rdi,%r9,4), %r11d
    cmpl    %r10d, %r11d
    jle     .Lsd_no_right
    movl    %r9d, %ecx
.Lsd_no_right:
    movl    (%rdi,%rcx,4), %r9d
    cmpl    %r9d, %r8d
    jge     .Lsd_place
    movl    %r9d, (%rdi,%rax,4)
    movl    %ecx, %eax
    jmp     .Lsd_loop
.Lsd_place:
    movl    %r8d, (%rdi,%rax,4)
    ret

    .bss
    .align  4
rearrange_sorted:
    .zero   400000

    .section .note.GNU-stack,"",@progbits