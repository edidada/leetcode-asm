# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3532. Path Existence Queries in a Graph I
    # bool *pathQueries(int n, int **edges, int edgesSize, int *edgesColSize,
    #                   int **queries, int queriesSize, int *queriesColSize,
    #                   int *returnSize)
    #
    # 每条边带有权重 edges[i][2]（若只有 2 列则权重为 0），
    # 每个查询 queries[i] = [u, v, limit]（若只有 2 列则 limit = INT_MAX），
    # 问只使用权重 <= limit 的边时 u、v 是否连通。
    #
    # 做法：边按权重排序，查询按 limit 排序，按阈值逐步并查集合并。
    #
    # System V AMD64 ABI:
    #   rdi = n, rsi = edges, edx = edgesSize, rcx = edgesColSize,
    #   r8 = queries, r9d = queriesSize, [rsp+8] = queriesColSize,
    #   [rsp+16] = returnSize
    .bss
    .balign 4
pq_parent:
    .zero 100005 * 4
pq_size:
    .zero 100005 * 4
pq_eidx:
    .zero 100005 * 4
pq_etmp:
    .zero 100005 * 4
pq_qidx:
    .zero 100005 * 4
pq_qtmp:
    .zero 100005 * 4
    .balign 1
pq_ans:
    .zero 100005 * 1
    .text
    .globl pathQueries
pathQueries:
    movq 8(%rsp), %r10  # queriesColSize
    movq 16(%rsp), %r11  # returnSize
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $96, %rsp
    movq %rcx, (%rsp)  # edgesColSize
    movq %r10, 8(%rsp)  # queriesColSize
    movq %r11, 16(%rsp)  # returnSize
    movl %edi, %r12d  # n
    movq %rsi, %r13  # edges
    movl %edx, %r14d  # edgesSize
    movq %r8, %r15  # queries
    movl %r9d, %ebx  # queriesSize
    leaq pq_eidx(%rip), %rax
    movq %rax, 32(%rsp)
    leaq pq_etmp(%rip), %rax
    movq %rax, 40(%rsp)
    leaq pq_qidx(%rip), %rax
    movq %rax, 48(%rsp)
    leaq pq_qtmp(%rip), %rax
    movq %rax, 56(%rsp)
    # 并查集初始化
    leaq pq_parent(%rip), %r8
    leaq pq_size(%rip), %r9
    xorl %ecx, %ecx
.LpathQueriesdsu_init:
    cmpl %r12d, %ecx
    jge .LpathQueriesdsu_done
    movl %ecx, (%r8,%rcx,4)
    movl $1, (%r9,%rcx,4)
    incl %ecx
    jmp .LpathQueriesdsu_init
.LpathQueriesdsu_done:
    # 边下标初始化
    movq 32(%rsp), %r8
    xorl %ecx, %ecx
.LpathQueriesei_init:
    cmpl %r14d, %ecx
    jge .LpathQueriesesort
    movl %ecx, (%r8,%rcx,4)
    incl %ecx
    jmp .LpathQueriesei_init
    # 按权重归并排序边下标
.LpathQueriesesort:
    movl $1, 24(%rsp)
.LpathQuerieses_outer:
    movl 24(%rsp), %r10d
    cmpl %r14d, %r10d
    jge .LpathQuerieses_done
    xorl %r11d, %r11d
.LpathQuerieses_seg:
    movl 24(%rsp), %r10d
    cmpl %r14d, %r11d
    jge .LpathQuerieses_pass
    leal (%r11d,%r10d,1), %esi
    cmpl %r14d, %esi
    jle .LpathQuerieses_mid
    movl %r14d, %esi
.LpathQuerieses_mid:
    leal (%esi,%r10d,1), %edi
    cmpl %r14d, %edi
    jle .LpathQuerieses_right
    movl %r14d, %edi
.LpathQuerieses_right:
    movl %r11d, %edx  # i
    movl %esi, %ebp  # j
    movl %r11d, %r8d  # k
.LpathQuerieses_merge:
    cmpl %esi, %edx
    jge .LpathQuerieses_copy_j
    cmpl %edi, %ebp
    jge .LpathQuerieses_copy_i
    movq 32(%rsp), %r9
    movl (%r9,%rdx,4), %eax
    movl (%r9,%rbp,4), %ecx
    xorl %r10d, %r10d
    movq (%rsp), %r9
    movl (%r9,%rax,4), %r9d
    cmpl $3, %r9d
    jl .LpathQuerieses_wa_done
    movslq %eax, %r9
    movq (%r13,%r9,8), %r9
    movl 8(%r9), %r10d
.LpathQuerieses_wa_done:
    xorl %r11d, %r11d
    movq (%rsp), %r9
    movl (%r9,%rcx,4), %r9d
    cmpl $3, %r9d
    jl .LpathQuerieses_wb_done
    movslq %ecx, %r9
    movq (%r13,%r9,8), %r9
    movl 8(%r9), %r11d
.LpathQuerieses_wb_done:
    cmpl %r11d, %r10d
    jl .LpathQuerieses_take_i
    jg .LpathQuerieses_take_j
    cmpl %ecx, %eax
    jl .LpathQuerieses_take_i
.LpathQuerieses_take_j:
    movq 40(%rsp), %r9
    movl %ecx, (%r9,%r8,4)
    incl %ebp
    jmp .LpathQuerieses_mnext
.LpathQuerieses_take_i:
    movq 40(%rsp), %r9
    movl %eax, (%r9,%r8,4)
    incl %edx
.LpathQuerieses_mnext:
    incl %r8d
    jmp .LpathQuerieses_merge
.LpathQuerieses_copy_i:
    cmpl %esi, %edx
    jge .LpathQuerieses_seg_done
    movq 32(%rsp), %r9
    movl (%r9,%rdx,4), %eax
    movq 40(%rsp), %r9
    movl %eax, (%r9,%r8,4)
    incl %edx
    incl %r8d
    jmp .LpathQuerieses_copy_i
.LpathQuerieses_copy_j:
    cmpl %edi, %ebp
    jge .LpathQuerieses_seg_done
    movq 32(%rsp), %r9
    movl (%r9,%rbp,4), %eax
    movq 40(%rsp), %r9
    movl %eax, (%r9,%r8,4)
    incl %ebp
    incl %r8d
    jmp .LpathQuerieses_copy_j
.LpathQuerieses_seg_done:
    movl %edi, %r11d
    jmp .LpathQuerieses_seg
.LpathQuerieses_pass:
    movq 32(%rsp), %r8
    movq 40(%rsp), %r9
    xorl %ecx, %ecx
.LpathQuerieses_cp:
    cmpl %r14d, %ecx
    jge .LpathQuerieses_cpd
    movl (%r9,%rcx,4), %eax
    movl %eax, (%r8,%rcx,4)
    incl %ecx
    jmp .LpathQuerieses_cp
.LpathQuerieses_cpd:
    movl 24(%rsp), %eax
    shll $1, %eax
    movl %eax, 24(%rsp)
    jmp .LpathQuerieses_outer
.LpathQuerieses_done:
    # 查询下标初始化
    movq 48(%rsp), %r8
    xorl %ecx, %ecx
.LpathQueriesqi_init:
    cmpl %ebx, %ecx
    jge .LpathQueriesqsort
    movl %ecx, (%r8,%rcx,4)
    incl %ecx
    jmp .LpathQueriesqi_init
    # 按 limit 归并排序查询下标
.LpathQueriesqsort:
    movl $1, 24(%rsp)
.LpathQueriesqs_outer:
    movl 24(%rsp), %r10d
    cmpl %ebx, %r10d
    jge .LpathQueriesqs_done
    xorl %r11d, %r11d
.LpathQueriesqs_seg:
    movl 24(%rsp), %r10d
    cmpl %ebx, %r11d
    jge .LpathQueriesqs_pass
    leal (%r11d,%r10d,1), %esi
    cmpl %ebx, %esi
    jle .LpathQueriesqs_mid
    movl %ebx, %esi
.LpathQueriesqs_mid:
    leal (%esi,%r10d,1), %edi
    cmpl %ebx, %edi
    jle .LpathQueriesqs_right
    movl %ebx, %edi
.LpathQueriesqs_right:
    movl %r11d, %edx
    movl %esi, %ebp
    movl %r11d, %r8d
.LpathQueriesqs_merge:
    cmpl %esi, %edx
    jge .LpathQueriesqs_copy_j
    cmpl %edi, %ebp
    jge .LpathQueriesqs_copy_i
    movq 48(%rsp), %r9
    movl (%r9,%rdx,4), %eax
    movl (%r9,%rbp,4), %ecx
    movq 8(%rsp), %r9
    movl (%r9,%rax,4), %r9d
    cmpl $3, %r9d
    jl .LpathQueriesqs_la_inf
    movslq %eax, %r9
    movq (%r15,%r9,8), %r9
    movl 8(%r9), %r10d
    jmp .LpathQueriesqs_la_done
.LpathQueriesqs_la_inf:
    movl $2147483647, %r10d
.LpathQueriesqs_la_done:
    movq 8(%rsp), %r9
    movl (%r9,%rcx,4), %r9d
    cmpl $3, %r9d
    jl .LpathQueriesqs_lb_inf
    movslq %ecx, %r9
    movq (%r15,%r9,8), %r9
    movl 8(%r9), %r11d
    jmp .LpathQueriesqs_lb_done
.LpathQueriesqs_lb_inf:
    movl $2147483647, %r11d
.LpathQueriesqs_lb_done:
    cmpl %r11d, %r10d
    jl .LpathQueriesqs_take_i
    jg .LpathQueriesqs_take_j
    cmpl %ecx, %eax
    jl .LpathQueriesqs_take_i
.LpathQueriesqs_take_j:
    movq 56(%rsp), %r9
    movl %ecx, (%r9,%r8,4)
    incl %ebp
    jmp .LpathQueriesqs_mnext
.LpathQueriesqs_take_i:
    movq 56(%rsp), %r9
    movl %eax, (%r9,%r8,4)
    incl %edx
.LpathQueriesqs_mnext:
    incl %r8d
    jmp .LpathQueriesqs_merge
.LpathQueriesqs_copy_i:
    cmpl %esi, %edx
    jge .LpathQueriesqs_seg_done
    movq 48(%rsp), %r9
    movl (%r9,%rdx,4), %eax
    movq 56(%rsp), %r9
    movl %eax, (%r9,%r8,4)
    incl %edx
    incl %r8d
    jmp .LpathQueriesqs_copy_i
.LpathQueriesqs_copy_j:
    cmpl %edi, %ebp
    jge .LpathQueriesqs_seg_done
    movq 48(%rsp), %r9
    movl (%r9,%rbp,4), %eax
    movq 56(%rsp), %r9
    movl %eax, (%r9,%r8,4)
    incl %ebp
    incl %r8d
    jmp .LpathQueriesqs_copy_j
.LpathQueriesqs_seg_done:
    movl %edi, %r11d
    jmp .LpathQueriesqs_seg
.LpathQueriesqs_pass:
    movq 48(%rsp), %r8
    movq 56(%rsp), %r9
    xorl %ecx, %ecx
.LpathQueriesqs_cp:
    cmpl %ebx, %ecx
    jge .LpathQueriesqs_cpd
    movl (%r9,%rcx,4), %eax
    movl %eax, (%r8,%rcx,4)
    incl %ecx
    jmp .LpathQueriesqs_cp
.LpathQueriesqs_cpd:
    movl 24(%rsp), %eax
    shll $1, %eax
    movl %eax, 24(%rsp)
    jmp .LpathQueriesqs_outer
.LpathQueriesqs_done:
    # 清空答案数组
    leaq pq_ans(%rip), %r8
    xorl %ecx, %ecx
.LpathQueriesans_clr:
    cmpl %ebx, %ecx
    jge .LpathQueriesproc
    movb $0, (%r8,%rcx,1)
    incl %ecx
    jmp .LpathQueriesans_clr
.LpathQueriesproc:
    xorl %r11d, %r11d  # 已加入的边数
    xorl %ebp, %ebp  # 排序后查询位置
.LpathQueriesqp:
    cmpl %ebx, %ebp
    jge .LpathQueriesfinish
    movq 48(%rsp), %r8
    movslq %ebp, %rax
    movl (%r8,%rax,4), %eax  # 原查询下标
    movl %eax, 72(%rsp)
    movq (%r15,%rax,8), %r9  # 查询行
    movl (%r9), %ecx
    movl 4(%r9), %edx
    movl %ecx, 64(%rsp)  # u
    movl %edx, 68(%rsp)  # v
    movq 8(%rsp), %r10
    movl (%r10,%rax,4), %r10d
    cmpl $3, %r10d
    jl .LpathQuerieslim_inf
    movl 8(%r9), %r10d
    jmp .LpathQuerieslim_ok
.LpathQuerieslim_inf:
    movl $2147483647, %r10d
.LpathQuerieslim_ok:
    movl %r10d, 76(%rsp)
.LpathQueriesunion_loop:
    cmpl %r14d, %r11d
    jge .LpathQueriesdispatch
    movq 32(%rsp), %r8
    movslq %r11d, %rax
    movl (%r8,%rax,4), %eax  # 原边下标
    movq (%rsp), %r9
    movl (%r9,%rax,4), %r9d
    cmpl $3, %r9d
    jl .LpathQueriesew_zero
    movslq %eax, %r9
    movq (%r13,%r9,8), %r9
    movl 8(%r9), %r9d
    jmp .LpathQueriesew_done
.LpathQueriesew_zero:
    xorl %r9d, %r9d
.LpathQueriesew_done:
    cmpl 76(%rsp), %r9d
    jg .LpathQueriesdispatch
    movslq %eax, %r9
    movq (%r13,%r9,8), %r10
    movl (%r10), %ecx  # u
    movl 4(%r10), %edx  # v
    leaq pq_parent(%rip), %r8
    leaq pq_size(%rip), %r9
    movl %ecx, %eax
.LpathQueriesfind_u:
    movl (%r8,%rax,4), %r10d
    cmpl %eax, %r10d
    je .LpathQueriesfind_u_done
    movl (%r8,%r10,4), %esi
    movl %esi, (%r8,%rax,4)
    movl %r10d, %eax
    jmp .LpathQueriesfind_u
.LpathQueriesfind_u_done:
    movl %eax, %edi
    movl %edx, %eax
.LpathQueriesfind_v:
    movl (%r8,%rax,4), %r10d
    cmpl %eax, %r10d
    je .LpathQueriesfind_v_done
    movl (%r8,%r10,4), %esi
    movl %esi, (%r8,%rax,4)
    movl %r10d, %eax
    jmp .LpathQueriesfind_v
.LpathQueriesfind_v_done:
    cmpl %eax, %edi
    je .LpathQueriesunion_next
    movl (%r9,%rdi,4), %ecx
    movl (%r9,%rax,4), %edx
    cmpl %edx, %ecx
    jl .LpathQueriesattach_i
    movl %edi, (%r8,%rax,4)
    je .LpathQueriesinc_size
    jmp .LpathQueriesunion_next
.LpathQueriesattach_i:
    movl %eax, (%r8,%rdi,4)
    jmp .LpathQueriesunion_next
.LpathQueriesinc_size:
    addl %edx, %ecx
    movl %ecx, (%r9,%rdi,4)
.LpathQueriesunion_next:
    incl %r11d
    jmp .LpathQueriesunion_loop
.LpathQueriesdispatch:
    leaq pq_parent(%rip), %r8
    movl 64(%rsp), %eax
.LpathQueriesfind_du:
    movl (%r8,%rax,4), %r10d
    cmpl %eax, %r10d
    je .LpathQueriesfind_du_done
    movl (%r8,%r10,4), %esi
    movl %esi, (%r8,%rax,4)
    movl %r10d, %eax
    jmp .LpathQueriesfind_du
.LpathQueriesfind_du_done:
    movl %eax, %edi
    movl 68(%rsp), %eax
.LpathQueriesfind_dv:
    movl (%r8,%rax,4), %r10d
    cmpl %eax, %r10d
    je .LpathQueriesfind_dv_done
    movl (%r8,%r10,4), %esi
    movl %esi, (%r8,%rax,4)
    movl %r10d, %eax
    jmp .LpathQueriesfind_dv
.LpathQueriesfind_dv_done:
    cmpl %eax, %edi
    jne .LpathQueriesanswer_next
    leaq pq_ans(%rip), %r9
    movl 72(%rsp), %ecx
    movslq %ecx, %rcx
    movb $1, (%r9,%rcx,1)
.LpathQueriesanswer_next:
    incl %ebp
    jmp .LpathQueriesqp
.LpathQueriesfinish:
    movq 16(%rsp), %rax
    movl %ebx, (%rax)
    leaq pq_ans(%rip), %rax
    addq $96, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

