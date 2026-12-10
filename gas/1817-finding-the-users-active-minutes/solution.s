# LeetCode 1817. Finding the Users Active Minutes
# int *findingUsersActiveMinutes(int **logs, int logsSize, int *logsColSize,
#                                int k, int *returnSize)
# 把 (用户 id, 分钟) 编码成 64 位整数并排序，统计每个用户的唯一分钟数，
# 再按“活跃分钟数”分桶计数。返回静态数组。
#
# System V AMD64 ABI: rdi = logs, esi = logsSize, rdx = logsColSize,
#                     ecx = k, r8 = returnSize

    .text
    .globl  findingUsersActiveMinutes
    .type   findingUsersActiveMinutes, @function
findingUsersActiveMinutes:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %r12              # logs
    movl    %esi, %r13d             # logsSize
    movl    %ecx, %r14d             # k
    movq    %r8, %rbx               # returnSize
    leaq    active_keys(%rip), %r15

    # 清空桶 0..k
    leaq    active_counts(%rip), %rdx
    xorl    %ecx, %ecx
.Lfa_zero:
    cmpl    %r14d, %ecx
    jg      .Lfa_zero_done
    movl    $0, (%rdx,%rcx,4)
    incl    %ecx
    jmp     .Lfa_zero
.Lfa_zero_done:

    # 构造 key = (id << 32) | minute
    xorl    %ecx, %ecx
.Lfa_build:
    cmpl    %r13d, %ecx
    jge     .Lfa_sorted
    movq    (%r12,%rcx,8), %rax
    movl    (%rax), %edx            # id
    movl    4(%rax), %esi           # minute
    movq    %rdx, %rax
    shlq    $32, %rax
    orq     %rsi, %rax
    movq    %rax, (%r15,%rcx,8)
    incl    %ecx
    jmp     .Lfa_build

.Lfa_sorted:
    movq    %r15, %rdi
    movl    %r13d, %esi
    call    .Lheap_sort_i64

    xorl    %r8d, %r8d              # 索引
    xorl    %r9d, %r9d              # 上一个用户 id
    xorl    %r10d, %r10d            # 当前用户唯一分钟数
    xorl    %r11d, %r11d            # 上一分钟
.Lfa_scan:
    cmpl    %r13d, %r8d
    jge     .Lfa_scan_done
    movq    (%r15,%r8,8), %rax
    movq    %rax, %rcx
    shrq    $32, %rcx               # id
    testl   %r8d, %r8d
    jz      .Lfa_new_user
    cmpl    %r9d, %ecx
    jne     .Lfa_close_user
    cmpl    %r11d, %eax
    je      .Lfa_next
    incl    %r10d
    movl    %eax, %r11d
    jmp     .Lfa_next

.Lfa_close_user:
    cmpl    %r14d, %r10d
    jg      .Lfa_new_user           # 超过 k 的用户没有对应桶
    leaq    active_counts(%rip), %rdx
    incl    (%rdx,%r10,4)
.Lfa_new_user:
    movl    %ecx, %r9d
    movl    %eax, %r11d
    movl    $1, %r10d
.Lfa_next:
    incl    %r8d
    jmp     .Lfa_scan

.Lfa_scan_done:
    testl   %r13d, %r13d
    jz      .Lfa_build_ans
    cmpl    %r14d, %r10d
    jg      .Lfa_build_ans
    leaq    active_counts(%rip), %rdx
    incl    (%rdx,%r10,4)

.Lfa_build_ans:
    leaq    active_counts(%rip), %rdx
    leaq    active_ans(%rip), %rsi
    xorl    %ecx, %ecx
.Lfa_ans_loop:
    cmpl    %r14d, %ecx
    jge     .Lfa_done
    movl    4(%rdx,%rcx,4), %eax    # 唯一分钟数 = j+1 的用户数
    movl    %eax, (%rsi,%rcx,4)
    incl    %ecx
    jmp     .Lfa_ans_loop

.Lfa_done:
    movl    %r14d, (%rbx)
    movq    %rsi, %rax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   findingUsersActiveMinutes, .-findingUsersActiveMinutes

# void heap_sort_i64(long *a, int n)
.Lheap_sort_i64:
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
    call    .Lsift_down_i64
    decl    %r13d
    jns     .Lhs_build

    movl    %r12d, %r13d
    decl    %r13d
.Lhs_extract:
    movq    (%rbx), %rax
    movq    (%rbx,%r13,8), %rcx
    movq    %rcx, (%rbx)
    movq    %rax, (%rbx,%r13,8)
    movq    %rbx, %rdi
    xorl    %esi, %esi
    movl    %r13d, %edx
    call    .Lsift_down_i64
    decl    %r13d
    jnz     .Lhs_extract

    popq    %r13
    popq    %r12
    popq    %rbx
.Lhs_ret:
    ret

# void sift_down_i64(long *a, int start, int end)  end 为开区间
.Lsift_down_i64:
    movl    %esi, %eax
    movq    (%rdi,%rax,8), %r8
.Lsd_loop:
    leal    1(%rax,%rax), %ecx
    cmpl    %edx, %ecx
    jge     .Lsd_place
    leal    1(%rcx), %r9d
    cmpl    %edx, %r9d
    jge     .Lsd_no_right
    movq    (%rdi,%rcx,8), %r10
    movq    (%rdi,%r9,8), %r11
    cmpq    %r10, %r11
    jle     .Lsd_no_right
    movl    %r9d, %ecx
.Lsd_no_right:
    movq    (%rdi,%rcx,8), %r9
    cmpq    %r9, %r8
    jge     .Lsd_place
    movq    %r9, (%rdi,%rax,8)
    movl    %ecx, %eax
    jmp     .Lsd_loop
.Lsd_place:
    movq    %r8, (%rdi,%rax,8)
    ret

    .bss
    .align  8
active_keys:
    .zero   800040
    .align  4
active_counts:
    .zero   400020
active_ans:
    .zero   400020

    .section .note.GNU-stack,"",@progbits