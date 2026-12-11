# LeetCode 2747. Count Zero Request Servers
# int *countServers(int n, int **logs, int logsSize, int *logsColSize,
#                   int x, int *queries, int queriesSize, int *returnSize)
# 离线处理：把 logs 和 queries 分别按时间/查询值排序，再用滑动窗口维护
# 当前时间区间内收到过请求的服务器数量，答案为 n - 活跃服务器数。
#
# System V AMD64 ABI: edi = n, rsi = logs, edx = logsSize, rcx = logsColSize,
#                     r8d = x, r9 = queries, [rsp+8] = queriesSize,
#                     [rsp+16] = returnSize

    .text
    .globl  countServers
    .type   countServers, @function
countServers:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp

    movl    %edi, %r12d             # n
    movq    %rsi, %r13              # logs
    movl    %edx, %r14d             # logsSize
    movl    %r8d, %r15d             # x
    movq    %r9, %rbx               # queries
    movl    64(%rsp), %ebp          # queriesSize
    movq    72(%rsp), %r10          # returnSize
    movq    %r10, (%rsp)

    # 复制 logs 到并行数组
    leaq    cs_server(%rip), %r8
    leaq    cs_time(%rip), %r9
    xorl    %ecx, %ecx
.Lcs_copy_logs:
    cmpl    %r14d, %ecx
    jge     .Lcs_copy_queries
    movq    (%r13,%rcx,8), %rax
    movl    (%rax), %edx
    movl    %edx, (%r8,%rcx,4)
    movl    4(%rax), %edx
    movl    %edx, (%r9,%rcx,4)
    incl    %ecx
    jmp     .Lcs_copy_logs

.Lcs_copy_queries:
    leaq    cs_qval(%rip), %r8
    leaq    cs_qidx(%rip), %r9
    xorl    %ecx, %ecx
.Lcs_copy_q:
    cmpl    %ebp, %ecx
    jge     .Lcs_sort
    movl    (%rbx,%rcx,4), %edx
    movl    %edx, (%r8,%rcx,4)
    movl    %ecx, (%r9,%rcx,4)
    incl    %ecx
    jmp     .Lcs_copy_q

.Lcs_sort:
    leaq    cs_time(%rip), %rdi
    leaq    cs_server(%rip), %rsi
    movl    %r14d, %edx
    call    .Lhsort
    leaq    cs_qval(%rip), %rdi
    leaq    cs_qidx(%rip), %rsi
    movl    %ebp, %edx
    call    .Lhsort

    # 清零每个服务器的计数
    leaq    cs_count(%rip), %r8
    xorl    %ecx, %ecx
.Lcs_zero_count:
    cmpl    %r12d, %ecx
    jg      .Lcs_slide_init
    movl    $0, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Lcs_zero_count

.Lcs_slide_init:
    leaq    cs_time(%rip), %rbx
    leaq    cs_server(%rip), %r13
    xorl    %r8d, %r8d              # left
    xorl    %r9d, %r9d              # right
    xorl    %r10d, %r10d            # 活跃服务器数
    xorl    %ecx, %ecx              # 查询下标

.Lcs_qloop:
    cmpl    %ebp, %ecx
    jge     .Lcs_finish
    leaq    cs_qval(%rip), %rax
    movl    (%rax,%rcx,4), %r11d    # 当前查询值

    # 把时间 <= q 的日志加入窗口
.Lcs_expand:
    cmpl    %r14d, %r9d
    jge     .Lcs_shrink
    movl    (%rbx,%r9,4), %eax
    cmpl    %r11d, %eax
    jg      .Lcs_shrink
    movl    (%r13,%r9,4), %edx
    leaq    cs_count(%rip), %rax
    movl    (%rax,%rdx,4), %esi
    testl   %esi, %esi
    jnz     .Lcs_exp_inc
    incl    %r10d
.Lcs_exp_inc:
    incl    %esi
    movl    %esi, (%rax,%rdx,4)
    incl    %r9d
    jmp     .Lcs_expand

    # 把时间 < q - x 的日志移出窗口
.Lcs_shrink:
    movl    %r11d, %eax
    subl    %r15d, %eax             # low = q - x
    cmpl    %r9d, %r8d
    jge     .Lcs_record
    movl    (%rbx,%r8,4), %edx
    cmpl    %eax, %edx
    jge     .Lcs_record
    movl    (%r13,%r8,4), %edx
    leaq    cs_count(%rip), %rsi
    movl    (%rsi,%rdx,4), %edi
    decl    %edi
    movl    %edi, (%rsi,%rdx,4)
    testl   %edi, %edi
    jnz     .Lcs_shr_next
    decl    %r10d
.Lcs_shr_next:
    incl    %r8d
    jmp     .Lcs_shrink

.Lcs_record:
    movl    %r12d, %eax
    subl    %r10d, %eax             # n - 活跃数
    leaq    cs_qidx(%rip), %rdx
    movl    (%rdx,%rcx,4), %esi
    leaq    cs_answer(%rip), %rdx
    movl    %eax, (%rdx,%rsi,4)
    incl    %ecx
    jmp     .Lcs_qloop

.Lcs_finish:
    movq    (%rsp), %rdx
    movl    %ebp, (%rdx)
    leaq    cs_answer(%rip), %rax
    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   countServers, .-countServers

# void hsort(int *keys, int *vals, int n)
# 对 keys 升序排序，同时同步移动 vals。
.Lhsort:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %rbx
    movq    %rsi, %r12
    movl    %edx, %r13d
    cmpl    $2, %r13d
    jl      .Lhs_done

    movl    %r13d, %r14d
    shrl    $1, %r14d
    decl    %r14d
.Lhs_build:
    movq    %rbx, %rdi
    movq    %r12, %rsi
    movl    %r14d, %edx
    movl    %r13d, %ecx
    call    .Lsift
    decl    %r14d
    jns     .Lhs_build

    movl    %r13d, %r14d
    decl    %r14d
.Lhs_extract:
    movl    (%rbx), %eax
    movl    (%rbx,%r14,4), %edx
    movl    %edx, (%rbx)
    movl    %eax, (%rbx,%r14,4)
    movl    (%r12), %eax
    movl    (%r12,%r14,4), %edx
    movl    %edx, (%r12)
    movl    %eax, (%r12,%r14,4)
    movq    %rbx, %rdi
    movq    %r12, %rsi
    xorl    %edx, %edx
    movl    %r14d, %ecx
    call    .Lsift
    decl    %r14d
    jnz     .Lhs_extract

.Lhs_done:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret

# void sift(int *keys, int *vals, int root, int end)；end 为开区间。
.Lsift:
    movl    %edx, %eax
    movl    (%rdi,%rax,4), %r8d
    movl    (%rsi,%rax,4), %r9d
.Lsift_loop:
    leal    1(%rax,%rax), %r10d
    cmpl    %ecx, %r10d
    jge     .Lsift_place
    leal    1(%r10), %r11d
    cmpl    %ecx, %r11d
    jge     .Lsift_no_right
    movl    (%rdi,%r10,4), %edx
    cmpl    %edx, (%rdi,%r11,4)
    jle     .Lsift_no_right
    movl    %r11d, %r10d
.Lsift_no_right:
    movl    (%rdi,%r10,4), %edx
    cmpl    %edx, %r8d
    jge     .Lsift_place
    movl    %edx, (%rdi,%rax,4)
    movl    (%rsi,%r10,4), %edx
    movl    %edx, (%rsi,%rax,4)
    movl    %r10d, %eax
    jmp     .Lsift_loop
.Lsift_place:
    movl    %r8d, (%rdi,%rax,4)
    movl    %r9d, (%rsi,%rax,4)
    ret

    .bss
    .align  4
cs_server:
    .zero   400000
cs_time:
    .zero   400000
cs_qval:
    .zero   400000
cs_qidx:
    .zero   400000
cs_count:
    .zero   400004
cs_answer:
    .zero   400000

    .section .note.GNU-stack,"",@progbits