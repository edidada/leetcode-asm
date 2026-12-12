# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3367. Maximize Sum of Weights after Edge Removals
    # long long maximizeSumOfWeights(int **edges, int edgesSize,
    #                                int *edgesColSize, long long k)
    # 树形 DP。对结点 u：
    #   dp0[u] = 不保留父边时，子树内最大权值和（u 最多保留 k 条子边）
    #   dp1[u] = 保留父边时，子树内最大权值和（u 最多保留 k-1 条子边）
    # 先令所有子边断开，累加 dp0[child]；保留子边 (u,v,w) 的额外收益为
    # w + dp1[v] - dp0[v]。取收益最大的前 k（或 k-1）条正值即可。
    #
    # System V AMD64 ABI: rdi = edges, esi = edgesSize, rdx = edgesColSize,
    #                     rcx = k
    .bss
    .balign 4
gw_head:
    .zero 100005 * 4
gw_to:
    .zero 200010 * 4
gw_nxt:
    .zero 200010 * 4
gw_wt:
    .zero 200010 * 4
gw_parent:
    .zero 100005 * 4
gw_order:
    .zero 100005 * 4
gw_queue:
    .zero 100005 * 4
    .balign 8
gw_dp0:
    .zero 100005 * 8
gw_dp1:
    .zero 100005 * 8
gw_gains:
    .zero 100005 * 8
    .text
    .globl maximizeSumOfWeights
maximizeSumOfWeights:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $32, %rsp
    movl %esi, %r12d
    incl %r12d  # n = edgesSize + 1
    movq %rdi, %r13  # edges
    movq %rcx, %r14  # k
    # head 初始化为 -1
    leaq gw_head(%rip), %rdi
    movl $-1, %eax
    movl %r12d, %ecx
    rep stosl
    # 清空 DP / 收益缓冲区
    leaq gw_dp0(%rip), %rdi
    xorl %eax, %eax
    movl $100005, %ecx
    rep stosq
    leaq gw_dp1(%rip), %rdi
    movl $100005, %ecx
    rep stosq
    leaq gw_gains(%rip), %rdi
    movl $100005, %ecx
    rep stosq
    # 建邻接表
    xorl %r8d, %r8d
    movl %r12d, %r9d
    decl %r9d  # edgesSize
.LmaximizeSumOfWeightsbuild:
    cmpl %r9d, %r8d
    jge .LmaximizeSumOfWeightsbuild_done
    movq (%r13,%r8,8), %rax
    movl (%rax), %edx  # u
    movl 4(%rax), %ebx  # v
    movl 8(%rax), %r10d  # w
    leal (%r8,%r8,1), %eax  # idx1 = 2e
    leaq gw_to(%rip), %rdi
    movl %ebx, (%rdi,%rax,4)
    leaq gw_wt(%rip), %rdi
    movl %r10d, (%rdi,%rax,4)
    leaq gw_head(%rip), %rdi
    movl (%rdi,%rdx,4), %ecx
    leaq gw_nxt(%rip), %rsi
    movl %ecx, (%rsi,%rax,4)
    movl %eax, (%rdi,%rdx,4)
    incl %eax
    leaq gw_to(%rip), %rdi
    movl %edx, (%rdi,%rax,4)
    leaq gw_wt(%rip), %rdi
    movl %r10d, (%rdi,%rax,4)
    leaq gw_head(%rip), %rdi
    movl (%rdi,%rbx,4), %ecx
    leaq gw_nxt(%rip), %rsi
    movl %ecx, (%rsi,%rax,4)
    movl %eax, (%rdi,%rbx,4)
    incl %r8d
    jmp .LmaximizeSumOfWeightsbuild
.LmaximizeSumOfWeightsbuild_done:
    # BFS 得到从根 0 开始的顺序
    leaq gw_parent(%rip), %rdi
    movl $-1, (%rdi)
    leaq gw_queue(%rip), %rsi
    movl $0, (%rsi)
    xorl %r8d, %r8d  # head
    movl $1, %r9d  # tail
    xorl %r10d, %r10d  # order count
.LmaximizeSumOfWeightsbfs:
    cmpl %r9d, %r8d
    jge .LmaximizeSumOfWeightsbfs_done
    movl (%rsi,%r8,4), %eax
    incl %r8d
    leaq gw_order(%rip), %rdi
    movl %eax, (%rdi,%r10,4)
    incl %r10d
    leaq gw_head(%rip), %r11
    movl (%r11,%rax,4), %ecx
.LmaximizeSumOfWeightsnbr:
    cmpl $-1, %ecx
    je .LmaximizeSumOfWeightsbfs
    leaq gw_to(%rip), %rdi
    movl (%rdi,%rcx,4), %edx
    leaq gw_parent(%rip), %rdi
    cmpl (%rdi,%rax,4), %edx
    je .LmaximizeSumOfWeightsnbr_next
    movl %eax, (%rdi,%rdx,4)
    movl %edx, (%rsi,%r9,4)
    incl %r9d
.LmaximizeSumOfWeightsnbr_next:
    leaq gw_nxt(%rip), %rdi
    movl (%rdi,%rcx,4), %ecx
    jmp .LmaximizeSumOfWeightsnbr
.LmaximizeSumOfWeightsbfs_done:
    movl %r10d, %r15d  # orderCount
    # 按逆序处理每个结点
    movl %r15d, (%rsp)  # oi
.LmaximizeSumOfWeightsproc:
    decl (%rsp)
    cmpl $0, (%rsp)
    jl .LmaximizeSumOfWeightsproc_done
    movl (%rsp), %ecx
    leaq gw_order(%rip), %rdi
    movl (%rdi,%rcx,4), %eax
    movl %eax, 24(%rsp)  # u
    movq $0, 8(%rsp)  # base
    movl $0, 16(%rsp)  # gain count
    leaq gw_head(%rip), %rdi
    movl (%rdi,%rax,4), %ecx
.LmaximizeSumOfWeightspedge:
    cmpl $-1, %ecx
    je .LmaximizeSumOfWeightspedged
    leaq gw_to(%rip), %rdi
    movl (%rdi,%rcx,4), %edx  # v
    leaq gw_parent(%rip), %rdi
    movl 24(%rsp), %esi
    cmpl (%rdi,%rsi,4), %edx
    je .LmaximizeSumOfWeightspnext
    # base += dp0[v]
    leaq gw_dp0(%rip), %rdi
    movq (%rdi,%rdx,8), %r8
    addq %r8, 8(%rsp)
    # gain = w + dp1[v] - dp0[v]
    leaq gw_wt(%rip), %rdi
    movslq (%rdi,%rcx,4), %r9
    leaq gw_dp1(%rip), %rdi
    addq (%rdi,%rdx,8), %r9
    leaq gw_dp0(%rip), %rdi
    subq (%rdi,%rdx,8), %r9
    testq %r9, %r9
    jle .LmaximizeSumOfWeightspnext
    movl 16(%rsp), %r10d
    leaq gw_gains(%rip), %rdi
    movq %r9, (%rdi,%r10,8)
    incl %r10d
    movl %r10d, 16(%rsp)
.LmaximizeSumOfWeightspnext:
    leaq gw_nxt(%rip), %rdi
    movl (%rdi,%rcx,4), %ecx
    jmp .LmaximizeSumOfWeightspedge
.LmaximizeSumOfWeightspedged:
    leaq gw_gains(%rip), %rdi
    movl 16(%rsp), %esi
    call sort_q
    # dp0[u] = base + 前 k 大收益之和
    movq 8(%rsp), %rax
    movl 16(%rsp), %ecx
    movq %r14, %r8
    cmpq %rcx, %r8
    jle .LmaximizeSumOfWeightsk0_ok
    movq %rcx, %r8
.LmaximizeSumOfWeightsk0_ok:
    movq %rcx, %rdx
    subq %r8, %rdx
    leaq gw_gains(%rip), %rdi
.LmaximizeSumOfWeightssum0:
    cmpq %rdx, %rcx
    jle .LmaximizeSumOfWeightssum0_done
    decq %rcx
    addq (%rdi,%rcx,8), %rax
    jmp .LmaximizeSumOfWeightssum0
.LmaximizeSumOfWeightssum0_done:
    leaq gw_dp0(%rip), %rdi
    movl 24(%rsp), %ecx
    movq %rax, (%rdi,%rcx,8)
    # dp1[u] = base + 前 k-1 大收益之和
    movq 8(%rsp), %rax
    movl 16(%rsp), %ecx
    movq %r14, %r8
    decq %r8
    jns .LmaximizeSumOfWeightsk1_pos
    xorl %r8d, %r8d
.LmaximizeSumOfWeightsk1_pos:
    cmpq %rcx, %r8
    jle .LmaximizeSumOfWeightsk1_ok
    movq %rcx, %r8
.LmaximizeSumOfWeightsk1_ok:
    movq %rcx, %rdx
    subq %r8, %rdx
    leaq gw_gains(%rip), %rdi
.LmaximizeSumOfWeightssum1:
    cmpq %rdx, %rcx
    jle .LmaximizeSumOfWeightssum1_done
    decq %rcx
    addq (%rdi,%rcx,8), %rax
    jmp .LmaximizeSumOfWeightssum1
.LmaximizeSumOfWeightssum1_done:
    leaq gw_dp1(%rip), %rdi
    movl 24(%rsp), %ecx
    movq %rax, (%rdi,%rcx,8)
    jmp .LmaximizeSumOfWeightsproc
.LmaximizeSumOfWeightsproc_done:
    leaq gw_dp0(%rip), %rdi
    movq (%rdi), %rax
    addq $32, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    # void sort_q(long long *a, int n)：升序堆排序
sort_q:
    pushq %rbx
    pushq %r12
    pushq %r13
    movq %rdi, %r12
    movl %esi, %r13d
    cmpl $2, %r13d
    jl .Lsort_qret
    movl %r13d, %ebx
    shrl $1, %ebx
    decl %ebx
.Lsort_qbuild:
    cmpl $0, %ebx
    jl .Lsort_qbuild_done
    movq %r12, %rdi
    movl %ebx, %esi
    movl %r13d, %edx
    call sift_q
    decl %ebx
    jmp .Lsort_qbuild
.Lsort_qbuild_done:
    movl %r13d, %ebx
    decl %ebx
.Lsort_qextract:
    cmpl $0, %ebx
    jle .Lsort_qret
    movq (%r12), %rax
    movq (%r12,%rbx,8), %rcx
    movq %rcx, (%r12)
    movq %rax, (%r12,%rbx,8)
    movq %r12, %rdi
    xorl %esi, %esi
    movl %ebx, %edx
    call sift_q
    decl %ebx
    jmp .Lsort_qextract
.Lsort_qret:
    popq %r13
    popq %r12
    popq %rbx
    ret
    # void sift_q(long long *a, int start, int end)：end 为开区间
sift_q:
    movl %esi, %eax
    movq (%rdi,%rax,8), %r8
.Lsift_qloop:
    leal 1(,%rax,2), %ecx
    cmpl %edx, %ecx
    jge .Lsift_qplace
    leal 1(%rcx), %r9d
    cmpl %edx, %r9d
    jge .Lsift_qno_right
    movq (%rdi,%rcx,8), %r10
    movq (%rdi,%r9,8), %r11
    cmpq %r10, %r11
    jle .Lsift_qno_right
    movl %r9d, %ecx
.Lsift_qno_right:
    movq (%rdi,%rcx,8), %r9
    cmpq %r9, %r8
    jge .Lsift_qplace
    movq %r9, (%rdi,%rax,8)
    movl %ecx, %eax
    jmp .Lsift_qloop
.Lsift_qplace:
    movq %r8, (%rdi,%rax,8)
    ret
    .section .note.GNU-stack,"",@progbits

