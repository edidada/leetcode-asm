# LeetCode 2616. Minimize the Maximum Difference of Pairs
# int minimizeMax(int *nums, int numsSize, int p)
# 排序后二分答案 d，贪心检查能否选出 p 对相邻元素使差 <= d。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, edx = p

    .text
    .globl  minimizeMax
    .type   minimizeMax, @function
minimizeMax:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp

    movq    %rdi, %r12              # nums
    movl    %esi, %r13d             # n
    movl    %edx, %r14d             # p

    leaq    md_arr(%rip), %rbx
    xorl    %eax, %eax
.Lmd_copy:
    cmpl    %r13d, %eax
    jge     .Lmd_sorted
    movl    (%r12,%rax,4), %ecx
    movl    %ecx, (%rbx,%rax,4)
    incl    %eax
    jmp     .Lmd_copy

.Lmd_sorted:
    movq    %rbx, %rdi
    movl    %r13d, %esi
    call    .Lmd_heap_sort

    testl   %r14d, %r14d
    jz      .Lmd_zero

    xorl    %r15d, %r15d            # lo = 0
    movslq  -4(%rbx,%r13,4), %rbp
    movslq  (%rbx), %rax
    subq    %rax, %rbp              # hi = max - min

.Lmd_bs:
    cmpl    %ebp, %r15d
    jge     .Lmd_result
    leal    (%r15,%rbp), %r10d
    sarl    $1, %r10d               # mid

    # 贪心计数
    xorl    %eax, %eax              # i
    xorl    %ecx, %ecx              # pairs
.Lmd_pair:
    movl    %r13d, %edx
    decl    %edx
    cmpl    %edx, %eax
    jge     .Lmd_pair_done
    movslq  4(%rbx,%rax,4), %rdx
    movslq  (%rbx,%rax,4), %r11
    subq    %r11, %rdx
    cmpq    %r10, %rdx
    jg      .Lmd_skip
    incl    %ecx
    addl    $2, %eax
    jmp     .Lmd_pair
.Lmd_skip:
    incl    %eax
    jmp     .Lmd_pair

.Lmd_pair_done:
    cmpl    %r14d, %ecx
    jge     .Lmd_feasible
    leal    1(%r10), %r15d          # lo = mid + 1
    jmp     .Lmd_bs
.Lmd_feasible:
    movl    %r10d, %ebp             # hi = mid
    jmp     .Lmd_bs

.Lmd_result:
    movl    %r15d, %eax
    jmp     .Lmd_ret
.Lmd_zero:
    xorl    %eax, %eax
.Lmd_ret:
    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   minimizeMax, .-minimizeMax

# void md_heap_sort(int *a, int n) —— 升序堆排序
.Lmd_heap_sort:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    subq    $8, %rsp
    movq    %rdi, %rbx
    movl    %esi, %r12d

    movl    %r12d, %ecx
    shrl    $1, %ecx
    decl    %ecx
.Lmd_build_heap:
    cmpl    $0, %ecx
    jl      .Lmd_build_done
    movl    %ecx, %r14d
    movq    %rbx, %rdi
    movl    %ecx, %esi
    movl    %r12d, %edx
    call    .Lmd_sift
    movl    %r14d, %ecx
    decl    %ecx
    jmp     .Lmd_build_heap
.Lmd_build_done:
    movl    %r12d, %r13d
    decl    %r13d
.Lmd_extract:
    cmpl    $0, %r13d
    jle     .Lmd_sort_done
    movl    (%rbx), %eax
    movl    (%rbx,%r13,4), %ecx
    movl    %ecx, (%rbx)
    movl    %eax, (%rbx,%r13,4)
    movq    %rbx, %rdi
    xorl    %esi, %esi
    movl    %r13d, %edx
    call    .Lmd_sift
    decl    %r13d
    jmp     .Lmd_extract
.Lmd_sort_done:
    addq    $8, %rsp
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret

# void md_sift(int *a, int start, int end)
.Lmd_sift:
    movl    %esi, %eax
    movl    (%rdi,%rax,4), %r8d
.Lmd_sift_loop:
    leal    1(%rax,%rax), %ecx
    cmpl    %edx, %ecx
    jge     .Lmd_place
    leal    1(%rcx), %r9d
    cmpl    %edx, %r9d
    jge     .Lmd_no_right
    movl    (%rdi,%rcx,4), %r10d
    movl    (%rdi,%r9,4), %r11d
    cmpl    %r10d, %r11d
    jle     .Lmd_no_right
    movl    %r9d, %ecx
.Lmd_no_right:
    movl    (%rdi,%rcx,4), %r9d
    cmpl    %r9d, %r8d
    jge     .Lmd_place
    movl    %r9d, (%rdi,%rax,4)
    movl    %ecx, %eax
    jmp     .Lmd_sift_loop
.Lmd_place:
    movl    %r8d, (%rdi,%rax,4)
    ret

    .bss
    .align  8
md_arr:
    .zero   400004

    .section .note.GNU-stack,"",@progbits