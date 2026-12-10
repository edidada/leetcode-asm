# LeetCode 1818. Minimum Absolute Sum Difference
# int minAbsoluteSumDiff(int *nums1, int *nums2, int n)
# 先计算原始绝对差之和，同时把 nums1 排序。对每个 i 在有序数组中二分
# 找到最接近 nums2[i] 的值，计算替换后能获得的最大收益，最后用总和减去收益。
#
# System V AMD64 ABI: rdi = nums1, rsi = nums2, edx = n

    .text
    .globl  minAbsoluteSumDiff
    .type   minAbsoluteSumDiff, @function
minAbsoluteSumDiff:
    testl   %edx, %edx
    jle     .Lasd_zero
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %r12              # nums1
    movq    %rsi, %r13              # nums2
    movl    %edx, %r14d             # n
    leaq    absdiff_sorted(%rip), %r15

    xorl    %ecx, %ecx
.Lasd_copy:
    cmpl    %r14d, %ecx
    jge     .Lasd_sorted
    movl    (%r12,%rcx,4), %eax
    movl    %eax, (%r15,%rcx,4)
    incl    %ecx
    jmp     .Lasd_copy

.Lasd_sorted:
    movq    %r15, %rdi
    movl    %r14d, %esi
    call    .Lheap_sort_i32

    xorl    %ebx, %ebx              # 原始总和
    xorl    %ebp, %ebp              # 最大收益
    xorl    %r8d, %r8d              # i
.Lasd_loop:
    cmpl    %r14d, %r8d
    jge     .Lasd_after

    movl    (%r12,%r8,4), %r9d      # a
    movl    (%r13,%r8,4), %r10d     # b
    movl    %r9d, %edx
    subl    %r10d, %edx
    movl    %edx, %esi
    sarl    $31, %esi
    xorl    %esi, %edx
    subl    %esi, %edx              # diff = |a - b|
    movl    %edx, %r11d
    addq    %r11, %rbx

    # 在有序 nums1 中找不小于 b 的第一个位置
    xorl    %eax, %eax              # lo
    movl    %r14d, %ecx
    decl    %ecx                    # hi
.Lasd_lower:
    cmpl    %ecx, %eax
    jg      .Lasd_pos
    leal    (%rax,%rcx), %edx
    shrl    $1, %edx
    cmpl    %r10d, (%r15,%rdx,4)
    jl      .Lasd_go_right
    leal    -1(%rdx), %ecx
    jmp     .Lasd_lower
.Lasd_go_right:
    leal    1(%rdx), %eax
    jmp     .Lasd_lower

.Lasd_pos:
    movl    $0x7fffffff, %r9d       # 最接近的距离
    cmpl    %r14d, %eax
    jge     .Lasd_skip_pos
    movl    (%r15,%rax,4), %edx
    subl    %r10d, %edx
    movl    %edx, %esi
    sarl    $31, %esi
    xorl    %esi, %edx
    subl    %esi, %edx
    movl    %edx, %r9d
.Lasd_skip_pos:
    testl   %eax, %eax
    jle     .Lasd_skip_prev
    movl    -4(%r15,%rax,4), %edx
    subl    %r10d, %edx
    movl    %edx, %esi
    sarl    $31, %esi
    xorl    %esi, %edx
    subl    %esi, %edx
    cmpl    %r9d, %edx
    jge     .Lasd_skip_prev
    movl    %edx, %r9d
.Lasd_skip_prev:
    subl    %r9d, %r11d             # 收益
    cmpl    %ebp, %r11d
    jle     .Lasd_next
    movl    %r11d, %ebp
.Lasd_next:
    incl    %r8d
    jmp     .Lasd_loop

.Lasd_after:
    movq    %rbx, %rax
    subq    %rbp, %rax
    xorl    %edx, %edx
    movq    $1000000007, %rcx
    divq    %rcx
    movl    %edx, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret

.Lasd_zero:
    xorl    %eax, %eax
    ret
    .size   minAbsoluteSumDiff, .-minAbsoluteSumDiff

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
absdiff_sorted:
    .zero   400000

    .section .note.GNU-stack,"",@progbits