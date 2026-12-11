# LeetCode 2602. Minimum Operations to Make All Array Elements Equal
# long long *minOperations(int *nums, int numsSize, int *queries, int queriesSize)
# 排序 + 前缀和 + 每个查询二分。
# 对查询 q，设 idx 为第一个 >= q 的下标，则
#   cost = q*idx - pre[idx] + (pre[n] - pre[idx]) - (n - idx)*q
#
# System V AMD64 ABI: rdi = nums, esi = numsSize,
#                     rdx = queries, ecx = queriesSize，返回值 rax

    .text
    .globl  minOperations
    .type   minOperations, @function
minOperations:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp

    movq    %rdi, %r12              # nums
    movl    %esi, %r13d             # n
    movq    %rdx, %r14              # queries
    movl    %ecx, %r15d             # queriesSize

    # 复制到静态缓冲区后原地堆排序
    leaq    mo_arr(%rip), %rbx
    xorl    %eax, %eax
.Lmo_copy:
    cmpl    %r13d, %eax
    jge     .Lmo_sorted
    movl    (%r12,%rax,4), %edx
    movl    %edx, (%rbx,%rax,4)
    incl    %eax
    jmp     .Lmo_copy

.Lmo_sorted:
    movq    %rbx, %rdi
    movl    %r13d, %esi
    call    .Lmo_heap_sort

    # pre[0] = 0, pre[i+1] = pre[i] + arr[i]
    leaq    mo_pre(%rip), %rbp
    movq    $0, (%rbp)
    xorl    %eax, %eax
.Lmo_prefix:
    cmpl    %r13d, %eax
    jge     .Lmo_prefix_done
    movslq  (%rbx,%rax,4), %rcx
    addq    (%rbp,%rax,8), %rcx
    movq    %rcx, 8(%rbp,%rax,8)
    incl    %eax
    jmp     .Lmo_prefix

.Lmo_prefix_done:
    xorl    %r10d, %r10d            # 查询下标
.Lmo_query_loop:
    cmpl    %r15d, %r10d
    jge     .Lmo_done
    movslq  (%r14,%r10,4), %r8      # q

    # lower_bound：第一个 arr[idx] >= q
    xorl    %eax, %eax              # lo
    movl    %r13d, %r11d            # hi
.Lmo_bs:
    cmpl    %r11d, %eax
    jge     .Lmo_bs_done
    leal    (%rax,%r11), %ecx
    sarl    $1, %ecx
    movslq  (%rbx,%rcx,4), %rdx
    cmpq    %r8, %rdx
    jl      .Lmo_bs_right
    movl    %ecx, %r11d
    jmp     .Lmo_bs
.Lmo_bs_right:
    leal    1(%rcx), %eax
    jmp     .Lmo_bs

.Lmo_bs_done:
    movslq  %eax, %rcx              # idx
    movq    %r8, %rax
    imulq   %rcx, %rax              # q * idx
    subq    (%rbp,%rcx,8), %rax
    movq    (%rbp,%r13,8), %rdx
    subq    (%rbp,%rcx,8), %rdx
    addq    %rdx, %rax              # 右侧：sum - idx*q
    movq    %r13, %rdx
    subq    %rcx, %rdx
    imulq   %r8, %rdx
    subq    %rdx, %rax
    leaq    mo_res(%rip), %rdx
    movq    %rax, (%rdx,%r10,8)
    incl    %r10d
    jmp     .Lmo_query_loop

.Lmo_done:
    leaq    mo_res(%rip), %rax
    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   minOperations, .-minOperations

# void mo_heap_sort(int *a, int n) —— 升序堆排序
.Lmo_heap_sort:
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
.Lmo_build:
    cmpl    $0, %ecx
    jl      .Lmo_build_done
    movl    %ecx, %r14d
    movq    %rbx, %rdi
    movl    %ecx, %esi
    movl    %r12d, %edx
    call    .Lmo_sift
    movl    %r14d, %ecx
    decl    %ecx
    jmp     .Lmo_build
.Lmo_build_done:
    movl    %r12d, %r13d
    decl    %r13d
.Lmo_extract:
    cmpl    $0, %r13d
    jle     .Lmo_sort_done
    movl    (%rbx), %eax
    movl    (%rbx,%r13,4), %ecx
    movl    %ecx, (%rbx)
    movl    %eax, (%rbx,%r13,4)
    movq    %rbx, %rdi
    xorl    %esi, %esi
    movl    %r13d, %edx
    call    .Lmo_sift
    decl    %r13d
    jmp     .Lmo_extract
.Lmo_sort_done:
    addq    $8, %rsp
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret

# void mo_sift(int *a, int start, int end)，end 为开区间
.Lmo_sift:
    movl    %esi, %eax
    movl    (%rdi,%rax,4), %r8d
.Lmo_sift_loop:
    leal    1(%rax,%rax), %ecx
    cmpl    %edx, %ecx
    jge     .Lmo_place
    leal    1(%rcx), %r9d
    cmpl    %edx, %r9d
    jge     .Lmo_no_right
    movl    (%rdi,%rcx,4), %r10d
    movl    (%rdi,%r9,4), %r11d
    cmpl    %r10d, %r11d
    jle     .Lmo_no_right
    movl    %r9d, %ecx
.Lmo_no_right:
    movl    (%rdi,%rcx,4), %r9d
    cmpl    %r9d, %r8d
    jge     .Lmo_place
    movl    %r9d, (%rdi,%rax,4)
    movl    %ecx, %eax
    jmp     .Lmo_sift_loop
.Lmo_place:
    movl    %r8d, (%rdi,%rax,4)
    ret

    .bss
    .align  8
mo_arr:
    .zero   400004
mo_pre:
    .zero   800008
mo_res:
    .zero   800008

    .section .note.GNU-stack,"",@progbits