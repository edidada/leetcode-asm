# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3604. Minimum Time to Reach Destination in Directed Graph
    # int *minTime(int n, int **edges, int edgesSize, int *edgesColSize, int *returnSize)
    # 边上带有可用时间窗口 [start, end]：在时刻 t 可等待到 max(t, start) 再出发，
    # 若 max(t, start) > end 则该边暂时不可用。用 Dijkstra 求最短路。
    #
    # 返回单元素静态数组（returnSize = 1），不可达时为 -1。
    #
    # System V AMD64 ABI: rdi = n, rsi = edges, edx = edgesSize,
    #                     rcx = edgesColSize, r8 = returnSize
    .bss
    .balign 8
head:
    .zero 100005 * 4
dest:
    .zero 100005 * 4
tstart:
    .zero 100005 * 4
tend:
    .zero 100005 * 4
enxt:
    .zero 100005 * 4
dist:
    .zero 100005 * 8
heap:
    .zero 200020 * 8
hsize:
    .zero 1 * 4
out:
    .zero 1 * 4
    .text
    # 把 rax 压入最小堆
heap_push:
    leaq heap(%rip), %rdx
    movl hsize(%rip), %ecx
    movq %rax, (%rdx,%rcx,8)
    movl %ecx, %r8d
.Lheap_pushup:
    testl %r8d, %r8d
    jz .Lheap_pushdone
    movl %r8d, %r9d
    decl %r9d
    shrl $1, %r9d
    movq (%rdx,%r9,8), %r10
    movq (%rdx,%r8,8), %r11
    cmpq %r11, %r10
    jle .Lheap_pushdone
    movq %r11, (%rdx,%r9,8)
    movq %r10, (%rdx,%r8,8)
    movl %r9d, %r8d
    jmp .Lheap_pushup
.Lheap_pushdone:
    incl %ecx
    movl %ecx, hsize(%rip)
    ret
    # 弹出堆顶到 rax
heap_pop:
    leaq heap(%rip), %rdx
    movl hsize(%rip), %ecx
    movq (%rdx), %rax
    decl %ecx
    movl %ecx, hsize(%rip)
    testl %ecx, %ecx
    jz .Lheap_popdone
    movq (%rdx,%rcx,8), %r10
    movq %r10, (%rdx)
    xorl %r8d, %r8d
.Lheap_popdown:
    leal 1(%r8,%r8,1), %r9d
    cmpl %ecx, %r9d
    jge .Lheap_popdone
    movl %r9d, %r11d
    incl %r11d
    cmpl %ecx, %r11d
    jge .Lheap_popno_right
    movq (%rdx,%r9,8), %rsi
    movq (%rdx,%r11,8), %rdi
    cmpq %rdi, %rsi
    jle .Lheap_popno_right
    movl %r11d, %r9d
.Lheap_popno_right:
    movq (%rdx,%r8,8), %rsi
    movq (%rdx,%r9,8), %rdi
    cmpq %rdi, %rsi
    jle .Lheap_popdone
    movq %rdi, (%rdx,%r8,8)
    movq %rsi, (%rdx,%r9,8)
    movl %r9d, %r8d
    jmp .Lheap_popdown
.Lheap_popdone:
    ret
    .globl minTime
minTime:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $16, %rsp
    movl %edi, %r12d  # n
    movq %rsi, %r13  # edges
    movl %edx, %r14d  # edgesSize
    movq %r8, (%rsp)  # returnSize
    # head[0..n-1] = -1
    leaq head(%rip), %rbx
    movq %rbx, %rdi
    movl %r12d, %ecx
    movl $-1, %eax
    rep stosl
    # 建邻接表
    xorl %ebp, %ebp
.LminTimebuild:
    cmpl %r14d, %ebp
    jge .LminTimebuilt
    movq (%r13,%rbp,8), %rax
    movl (%rax), %ecx  # u
    movl 4(%rax), %edx  # v
    movl 8(%rax), %esi  # start
    movl 12(%rax), %edi  # end
    leaq dest(%rip), %r8
    movl %edx, (%r8,%rbp,4)
    leaq tstart(%rip), %r8
    movl %esi, (%r8,%rbp,4)
    leaq tend(%rip), %r8
    movl %edi, (%r8,%rbp,4)
    leaq enxt(%rip), %r8
    movl (%rbx,%rcx,4), %eax
    movl %eax, (%r8,%rbp,4)
    movl %ebp, (%rbx,%rcx,4)
    incl %ebp
    jmp .LminTimebuild
.LminTimebuilt:
    # dist[] = INF, dist[0] = 0
    leaq dist(%rip), %rdi
    movq $9223372036854775807, %rax
    movl %r12d, %ecx
    rep stosq
    leaq dist(%rip), %rdx
    movq $0, (%rdx)
    movl $0, hsize(%rip)
    xorl %eax, %eax
    call heap_push
.LminTimeouter:
    movl hsize(%rip), %eax
    testl %eax, %eax
    jz .LminTimeunreach
    call heap_pop
    movl %eax, %ecx
    andl $131071, %ecx  # u
    shrq $17, %rax  # d
    movl %ecx, %ebp
    movq %rax, %r15
    leaq dist(%rip), %rdx
    cmpq (%rdx,%rbp,8), %r15
    jne .LminTimeouter  # 过期条目
    leal -1(%r12), %eax
    cmpl %eax, %ebp
    je .LminTimefound
    movl (%rbx,%rbp,4), %ecx  # 第一条出边
.LminTimeedge:
    cmpl $-1, %ecx
    je .LminTimeouter
    leaq dest(%rip), %r8
    movl (%r8,%rcx,4), %r9d  # v
    leaq tstart(%rip), %r8
    movl (%r8,%rcx,4), %eax  # start
    leaq tend(%rip), %r8
    movl (%r8,%rcx,4), %edi  # end
    # depart = max(d, start)
    movq %r15, %rsi
    movslq %eax, %r8
    cmpq %r8, %rsi
    jge .LminTimedep_ok
    movq %r8, %rsi
.LminTimedep_ok:
    movslq %edi, %r8
    cmpq %r8, %rsi
    jg .LminTimeedge_next
    incq %rsi  # nd = depart + 1
    leaq dist(%rip), %r8
    movq (%r8,%r9,8), %r10
    cmpq %r10, %rsi
    jge .LminTimeedge_next
    movq %rsi, (%r8,%r9,8)
    movq %rsi, %rax
    shlq $17, %rax
    movslq %r9d, %r9
    addq %r9, %rax
    movl %ecx, 8(%rsp)
    call heap_push
    movl 8(%rsp), %ecx
.LminTimeedge_next:
    leaq enxt(%rip), %r8
    movl (%r8,%rcx,4), %ecx
    jmp .LminTimeedge
.LminTimefound:
    leaq dist(%rip), %rdx
    movq (%rdx,%rbp,8), %rax
    leaq out(%rip), %r8
    movl %eax, (%r8)
    movq (%rsp), %rdx
    movl $1, (%rdx)
    movq %r8, %rax
    jmp .LminTimeret
.LminTimeunreach:
    leaq out(%rip), %r8
    movl $-1, (%r8)
    movq (%rsp), %rdx
    movl $1, (%rdx)
    movq %r8, %rax
.LminTimeret:
    addq $16, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

