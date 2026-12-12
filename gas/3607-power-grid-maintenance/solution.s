# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3607. Power Grid Maintenance
    # int *processQueries(int c, int **connections, int connectionsSize,
    #                     int *connectionsColSize, int **queries, int queriesSize,
    #                     int *queriesColSize, int *returnSize)
    # 先用并查集求出每个电站所属的连通分量（电网结构不变）。
    # 查询只有“下线”操作，因此离线倒序处理：
    #   - 正序的 type 2（下线）在倒序中变成“重新上线”，连通分量内的最小在线编号只会变小；
    #   - 正序的 type 1（查询）在倒序中直接读当前状态。
    #
    # System V AMD64 ABI:
    #   rdi = c, rsi = connections, edx = connectionsSize, rcx = connectionsColSize,
    #   r8 = queries, r9d = queriesSize, [rsp+8] = queriesColSize,
    #   [rsp+16] = returnSize
    .bss
    .balign 8
parent:
    .zero 100005 * 4
rank:
    .zero 100005 * 4
comp:
    .zero 100005 * 4
compmin:
    .zero 100005 * 4
online:
    .zero 100005 * 1
out:
    .zero 200005 * 4
    .text
    # edi = 结点，返回 eax = 根
dsu_find:
    movl %edi, %eax
.Ldsu_findf:
    movl (%rbx,%rax,4), %edx
    cmpl %eax, %edx
    je .Ldsu_finddone
    movl %edx, %eax
    jmp .Ldsu_findf
.Ldsu_finddone:
    ret
    .globl processQueries
processQueries:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movl %edi, %r12d  # c
    movq %rsi, %r13  # connections
    movl %edx, %r14d  # connectionsSize
    movq %r8, %r15  # queries
    movl %r9d, %ebp  # queriesSize
    leaq parent(%rip), %rbx
    # 清空输出缓冲区
    leaq out(%rip), %rdi
    xorl %eax, %eax
    movl $200005, %ecx
    rep stosl
    # 初始化
    movl $1, %ecx
.LprocessQueriesinit:
    cmpl %r12d, %ecx
    jg .LprocessQueriesinit_done
    movl %ecx, (%rbx,%rcx,4)
    leaq rank(%rip), %rax
    movl $0, (%rax,%rcx,4)
    leaq online(%rip), %rax
    movb $1, (%rax,%rcx,1)
    leaq compmin(%rip), %rax
    leal 1(%r12), %edx
    movl %edx, (%rax,%rcx,4)
    incl %ecx
    jmp .LprocessQueriesinit
.LprocessQueriesinit_done:
    # 合并所有连接
    xorl %ecx, %ecx
.LprocessQueriesunion_loop:
    cmpl %r14d, %ecx
    jge .LprocessQueriesunion_done
    movq (%r13,%rcx,8), %rax
    movl (%rax), %r10d
    movl 4(%rax), %r11d
    movl %r10d, %edi
    call dsu_find
    movl %eax, %r10d
    movl %r11d, %edi
    call dsu_find
    movl %eax, %r11d
    cmpl %r11d, %r10d
    je .LprocessQueriesunion_next
    leaq rank(%rip), %rax
    movl (%rax,%r10,4), %edx
    cmpl (%rax,%r11,4), %edx
    jge .LprocessQueriesno_swap
    xchgl %r11d, %r10d
.LprocessQueriesno_swap:
    movl %r10d, (%rbx,%r11,4)
    leaq rank(%rip), %rax
    movl (%rax,%r10,4), %edx
    cmpl (%rax,%r11,4), %edx
    jne .LprocessQueriesunion_next
    incl %edx
    movl %edx, (%rax,%r10,4)
.LprocessQueriesunion_next:
    incl %ecx
    jmp .LprocessQueriesunion_loop
.LprocessQueriesunion_done:
    # comp[i] = find(i)
    movl $1, %ecx
.LprocessQueriescomp_loop:
    cmpl %r12d, %ecx
    jg .LprocessQueriescomp_done
    movl %ecx, %edi
    call dsu_find
    leaq comp(%rip), %rdx
    movl %eax, (%rdx,%rcx,4)
    incl %ecx
    jmp .LprocessQueriescomp_loop
.LprocessQueriescomp_done:
    # 根据所有 type 2 查询确定最终在线状态
    xorl %ecx, %ecx
.LprocessQueriesoff_loop:
    cmpl %ebp, %ecx
    jge .LprocessQueriesoff_done
    movq (%r15,%rcx,8), %rax
    cmpl $2, (%rax)
    jne .LprocessQueriesoff_next
    movl 4(%rax), %edx
    leaq online(%rip), %rax
    movb $0, (%rax,%rdx,1)
.LprocessQueriesoff_next:
    incl %ecx
    jmp .LprocessQueriesoff_loop
.LprocessQueriesoff_done:
    # 每个连通分量的最小在线编号
    movl $1, %ecx
.LprocessQueriesmin_loop:
    cmpl %r12d, %ecx
    jg .LprocessQueriesmin_done
    leaq online(%rip), %rax
    cmpb $0, (%rax,%rcx,1)
    je .LprocessQueriesmin_next
    leaq comp(%rip), %rax
    movl (%rax,%rcx,4), %edx
    leaq compmin(%rip), %rax
    cmpl (%rax,%rdx,4), %ecx
    jge .LprocessQueriesmin_next
    movl %ecx, (%rax,%rdx,4)
.LprocessQueriesmin_next:
    incl %ecx
    jmp .LprocessQueriesmin_loop
.LprocessQueriesmin_done:
    # 统计 type 1 数量
    xorl %r14d, %r14d
    xorl %ecx, %ecx
.LprocessQueriescnt_loop:
    cmpl %ebp, %ecx
    jge .LprocessQueriescnt_done
    movq (%r15,%rcx,8), %rax
    cmpl $1, (%rax)
    jne .LprocessQueriescnt_next
    incl %r14d
.LprocessQueriescnt_next:
    incl %ecx
    jmp .LprocessQueriescnt_loop
.LprocessQueriescnt_done:
    # 倒序处理
    movl %r14d, %r10d  # 写入位置
    movl %ebp, %ecx
    decl %ecx
.LprocessQueriesback_loop:
    testl %ecx, %ecx
    js .LprocessQueriesback_done
    movq (%r15,%rcx,8), %rax
    movl (%rax), %edx
    movl 4(%rax), %esi
    cmpl $2, %edx
    je .LprocessQueriesundo_off
    # type 1
    leaq online(%rip), %rdi
    cmpb $0, (%rdi,%rsi,1)
    je .LprocessQueriesuse_comp_min
    movl %esi, %r8d
    jmp .LprocessQueriesstore
.LprocessQueriesuse_comp_min:
    leaq comp(%rip), %rdi
    movl (%rdi,%rsi,4), %edi
    leaq compmin(%rip), %r8
    movl (%r8,%rdi,4), %r8d
    leal 1(%r12), %r9d
    cmpl %r9d, %r8d
    jl .LprocessQueriesstore
    movl $-1, %r8d
    jmp .LprocessQueriesstore
.LprocessQueriesundo_off:
    leaq online(%rip), %rdi
    movb $1, (%rdi,%rsi,1)
    leaq comp(%rip), %rdi
    movl (%rdi,%rsi,4), %edi
    leaq compmin(%rip), %r8
    cmpl (%r8,%rdi,4), %esi
    jge .LprocessQueriesstore_skip
    movl %esi, (%r8,%rdi,4)
    jmp .LprocessQueriesstore_skip
.LprocessQueriesstore:
    decl %r10d
    leaq out(%rip), %rdi
    movl %r8d, (%rdi,%r10,4)
.LprocessQueriesstore_skip:
    decl %ecx
    jmp .LprocessQueriesback_loop
.LprocessQueriesback_done:
    movq 64(%rsp), %rax  # returnSize
    movl %r14d, (%rax)
    leaq out(%rip), %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

