# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1203. Sort Items by Groups Respecting Dependencies
    # int* sortItems(int n, int m, int* group, int groupSize, int** beforeItems,
    #                int beforeItemsSize, int* beforeItemsColSize, int* returnSize)
    #
    # 1) group[i] == -1 的项目各自单独成组；
    # 2) 跨组的先后关系提升为「组之间的边」，组内关系保留为「项目之间的边」；
    # 3) 先对组做拓扑排序，再按组的顺序，对每组内的项目做拓扑排序并依次输出；
    # 4) 任一拓扑排序发现环 -> 返回空数组。
    .bss
    .balign 8
sg_gid:
    .zero 30005 * 4
sg_cntg:
    .zero 30005 * 4
sg_gstart2:
    .zero 30006 * 4
sg_gitems:
    .zero 30005 * 4
sg_ideg:
    .zero 30005 * 4
sg_istart:
    .zero 30006 * 4
sg_ipos:
    .zero 30005 * 4
sg_iadj:
    .zero 300005 * 4
sg_igindeg:
    .zero 30005 * 4
sg_gdeg:
    .zero 30005 * 4
sg_gstart:
    .zero 30006 * 4
sg_gpos:
    .zero 30005 * 4
sg_gadj:
    .zero 300005 * 4
sg_gindeg:
    .zero 30005 * 4
sg_q:
    .zero 30005 * 4
sg_gorder:
    .zero 30005 * 4
sg_res:
    .zero 30005 * 4
    .text
    .globl sortItems
sortItems:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $56, %rsp
    movl %edi, %r12d  # n
    movl %esi, 16(%rsp)  # m
    movq %rdx, 8(%rsp)  # group
    movq %r8, %rbx  # beforeItems
    movq 112(%rsp), %r13  # beforeItemsColSize
    movq 120(%rsp), %rax  # returnSize
    movq %rax, (%rsp)
    # ---- 1. 分配组号 ----
    leaq sg_gid(%rip), %rdi
    movq 8(%rsp), %rsi
    xorl %ecx, %ecx
    movl 16(%rsp), %r10d
.LsortItemsa1:
    cmpl %r12d, %ecx
    jge .LsortItemsa1d
    movl (%rsi,%rcx,4), %eax
    cmpl $-1, %eax
    jne .LsortItemsa1k
    movl %r10d, %eax
    incl %r10d
.LsortItemsa1k:
    movl %eax, (%rdi,%rcx,4)
    incl %ecx
    jmp .LsortItemsa1
.LsortItemsa1d:
    movl %r10d, %r14d  # G
    movl %r14d, 24(%rsp)
    # ---- 2. 每组包含的项目（计数排序） ----
    leaq sg_cntg(%rip), %rdi
    movl %r14d, %ecx
    xorl %eax, %eax
    rep stosl
    leaq sg_gid(%rip), %rsi
    leaq sg_cntg(%rip), %rdi
    xorl %ecx, %ecx
.LsortItemsb1:
    cmpl %r12d, %ecx
    jge .LsortItemsb1d
    movl (%rsi,%rcx,4), %eax
    incl (%rdi,%rax,4)
    incl %ecx
    jmp .LsortItemsb1
.LsortItemsb1d:
    leaq sg_gstart2(%rip), %rdi
    xorl %ecx, %ecx
    xorl %eax, %eax
.LsortItemsp2:
    cmpl %r14d, %ecx
    jge .LsortItemsp2d
    movl %eax, (%rdi,%rcx,4)
    leaq sg_cntg(%rip), %rdx
    addl (%rdx,%rcx,4), %eax
    incl %ecx
    jmp .LsortItemsp2
.LsortItemsp2d:
    movl %eax, (%rdi,%rcx,4)
    # 游标复位
    leaq sg_cntg(%rip), %rdi
    movl %r14d, %ecx
    xorl %eax, %eax
    rep stosl
    leaq sg_gid(%rip), %rsi
    leaq sg_gitems(%rip), %rdi
    leaq sg_gstart2(%rip), %r8
    leaq sg_cntg(%rip), %r9
    xorl %ecx, %ecx
.LsortItemsb2:
    cmpl %r12d, %ecx
    jge .LsortItemsb2d
    movl (%rsi,%rcx,4), %eax
    movl (%r8,%rax,4), %edx
    addl (%r9,%rax,4), %edx
    incl (%r9,%rax,4)
    movslq %edx, %rdx
    movl %ecx, (%rdi,%rdx,4)
    incl %ecx
    jmp .LsortItemsb2
.LsortItemsb2d:
    # ---- 3. 统计出度 ----
    leaq sg_ideg(%rip), %rdi
    movl %r12d, %ecx
    xorl %eax, %eax
    rep stosl
    leaq sg_gdeg(%rip), %rdi
    movl %r14d, %ecx
    xorl %eax, %eax
    rep stosl
    leaq sg_gid(%rip), %r11
    xorl %ebp, %ebp  # i
.LsortItemsc1:
    cmpl %r12d, %ebp
    jge .LsortItemsc1d
    movslq %ebp, %rax
    movq (%rbx,%rax,8), %rsi  # beforeItems[i]
    movl (%r13,%rbp,4), %eax  # 个数
    movq %rax, 32(%rsp)
    xorl %r15d, %r15d  # k
.LsortItemsc2:
    cmpl 32(%rsp), %r15d
    jge .LsortItemsc2d
    movslq %r15d, %rax
    movl (%rsi,%rax,4), %eax  # b
    movl (%r11,%rax,4), %ecx  # gid[b]
    movl (%r11,%rbp,4), %edx  # gid[i]
    cmpl %edx, %ecx
    jne .LsortItemscross
    leaq sg_ideg(%rip), %rdi
    incl (%rdi,%rax,4)
    jmp .LsortItemsc2n
.LsortItemscross:
    leaq sg_gdeg(%rip), %rdi
    movslq %ecx, %rcx
    incl (%rdi,%rcx,4)
.LsortItemsc2n:
    incl %r15d
    jmp .LsortItemsc2
.LsortItemsc2d:
    incl %ebp
    jmp .LsortItemsc1
.LsortItemsc1d:
    # ---- 4. 前缀和 ----
    leaq sg_istart(%rip), %rdi
    leaq sg_ideg(%rip), %rsi
    xorl %ecx, %ecx
    xorl %eax, %eax
.LsortItemsp3:
    cmpl %r12d, %ecx
    jge .LsortItemsp3d
    movl %eax, (%rdi,%rcx,4)
    addl (%rsi,%rcx,4), %eax
    incl %ecx
    jmp .LsortItemsp3
.LsortItemsp3d:
    movl %eax, (%rdi,%rcx,4)
    leaq sg_gstart(%rip), %rdi
    leaq sg_gdeg(%rip), %rsi
    xorl %ecx, %ecx
    xorl %eax, %eax
.LsortItemsp4:
    cmpl %r14d, %ecx
    jge .LsortItemsp4d
    movl %eax, (%rdi,%rcx,4)
    addl (%rsi,%rcx,4), %eax
    incl %ecx
    jmp .LsortItemsp4
.LsortItemsp4d:
    movl %eax, (%rdi,%rcx,4)
    # 游标 = start
    leaq sg_ipos(%rip), %rdi
    leaq sg_istart(%rip), %rsi
    movl %r12d, %ecx
    xorl %edx, %edx
.LsortItemsq1:
    cmpl %ecx, %edx
    jge .LsortItemsq1d
    movl (%rsi,%rdx,4), %eax
    movl %eax, (%rdi,%rdx,4)
    incl %edx
    jmp .LsortItemsq1
.LsortItemsq1d:
    leaq sg_gpos(%rip), %rdi
    leaq sg_gstart(%rip), %rsi
    movl %r14d, %ecx
    xorl %edx, %edx
.LsortItemsq2:
    cmpl %ecx, %edx
    jge .LsortItemsq2d
    movl (%rsi,%rdx,4), %eax
    movl %eax, (%rdi,%rdx,4)
    incl %edx
    jmp .LsortItemsq2
.LsortItemsq2d:
    # 入度清零
    leaq sg_igindeg(%rip), %rdi
    movl %r12d, %ecx
    xorl %eax, %eax
    rep stosl
    leaq sg_gindeg(%rip), %rdi
    movl %r14d, %ecx
    xorl %eax, %eax
    rep stosl
    # ---- 5. 填邻接表 ----
    leaq sg_gid(%rip), %r11
    xorl %ebp, %ebp
.LsortItemsd1:
    cmpl %r12d, %ebp
    jge .LsortItemsd1d
    movslq %ebp, %rax
    movq (%rbx,%rax,8), %rsi
    movl (%r13,%rbp,4), %eax
    movq %rax, 32(%rsp)
    xorl %r15d, %r15d
.LsortItemsd2:
    cmpl 32(%rsp), %r15d
    jge .LsortItemsd2d
    movslq %r15d, %rax
    movl (%rsi,%rax,4), %eax  # b
    movl (%r11,%rax,4), %ecx  # gid[b]
    movl (%r11,%rbp,4), %edx  # gid[i]
    cmpl %edx, %ecx
    jne .LsortItemsdcross
    # 组内：b -> i（邻接表挂在 b 上）
    leaq sg_ipos(%rip), %rdi
    movl (%rdi,%rax,4), %r10d
    incl (%rdi,%rax,4)
    leaq sg_iadj(%rip), %rdi
    movslq %r10d, %r10
    movl %ebp, (%rdi,%r10,4)
    leaq sg_igindeg(%rip), %rdi
    incl (%rdi,%rbp,4)
    jmp .LsortItemsd2n
.LsortItemsdcross:
    # 跨组：gid[b] -> gid[i]（邻接表挂在 gid[b] 上）
    leaq sg_gpos(%rip), %rdi
    movl (%rdi,%rcx,4), %r10d
    incl (%rdi,%rcx,4)
    leaq sg_gadj(%rip), %rdi
    movslq %r10d, %r10
    movl %edx, (%rdi,%r10,4)
    leaq sg_gindeg(%rip), %rdi
    movslq %edx, %rdx
    incl (%rdi,%rdx,4)
.LsortItemsd2n:
    incl %r15d
    jmp .LsortItemsd2
.LsortItemsd2d:
    incl %ebp
    jmp .LsortItemsd1
.LsortItemsd1d:
    # ---- 6. 组拓扑排序 ----
    leaq sg_q(%rip), %rdi
    leaq sg_gindeg(%rip), %rsi
    xorl %ecx, %ecx
    xorl %edx, %edx  # tail
.LsortItemse1:
    cmpl %r14d, %ecx
    jge .LsortItemse1d
    cmpl $0, (%rsi,%rcx,4)
    jne .LsortItemse1n
    movslq %edx, %rax
    movl %ecx, (%rdi,%rax,4)
    incl %edx
.LsortItemse1n:
    incl %ecx
    jmp .LsortItemse1
.LsortItemse1d:
    movq %rdx, 8(%rsp)  # tail（group ptr 已不再需要）
    xorl %ebp, %ebp  # head
    xorl %r15d, %r15d  # 已排序组数
    leaq sg_gorder(%rip), %r11
.LsortItemse2:
    cmpl 8(%rsp), %ebp
    jge .LsortItemse2d
    movslq %ebp, %rax
    leaq sg_q(%rip), %rdi
    movl (%rdi,%rax,4), %eax  # g
    movslq %r15d, %rcx
    movl %eax, (%r11,%rcx,4)
    incl %r15d
    # 遍历 g 的后继
    leaq sg_gstart(%rip), %rdi
    movl (%rdi,%rax,4), %ecx
    movl 4(%rdi,%rax,4), %edx
.LsortItemsf1:
    cmpl %edx, %ecx
    jge .LsortItemsf1d
    leaq sg_gadj(%rip), %rdi
    movslq %ecx, %rsi
    movl (%rdi,%rsi,4), %esi  # 后继组
    leaq sg_gindeg(%rip), %rdi
    movslq %esi, %rsi
    decl (%rdi,%rsi,4)
    jne .LsortItemsf1n
    movq 8(%rsp), %rdi  # tail
    leaq sg_q(%rip), %r8
    movslq %edi, %rdi
    movl %esi, (%r8,%rdi,4)
    incl 8(%rsp)
.LsortItemsf1n:
    incl %ecx
    jmp .LsortItemsf1
.LsortItemsf1d:
    incl %ebp
    jmp .LsortItemse2
.LsortItemse2d:
    cmpl %r14d, %r15d
    je .LsortItemsok
    jmp .LsortItemsfail
.LsortItemsok:
    # ---- 7. 逐组处理组内项目 ----
    xorl %ebp, %ebp  # 组序号
    xorl %r12d, %r12d  # 结果长度（n 已不再需要）
.LsortItemsg2:
    cmpl %r15d, %ebp
    jge .LsortItemsg2d
    leaq sg_gorder(%rip), %rdi
    movslq %ebp, %rax
    movl (%rdi,%rax,4), %eax  # g
    leaq sg_gstart2(%rip), %rdi
    movl (%rdi,%rax,4), %ecx  # 起
    movl 4(%rdi,%rax,4), %edx  # 止
    movq %rcx, 32(%rsp)
    movq %rdx, 40(%rsp)
    # 该组内入度为 0 的项目入队
    xorl %r9d, %r9d  # tail
    leaq sg_q(%rip), %r11
.LsortItemsh1:
    cmpl %edx, %ecx
    jge .LsortItemsh1d
    leaq sg_gitems(%rip), %rdi
    movslq %ecx, %rax
    movl (%rdi,%rax,4), %eax  # item
    leaq sg_igindeg(%rip), %rdi
    movslq %eax, %rsi
    cmpl $0, (%rdi,%rsi,4)
    jne .LsortItemsh1n
    movslq %r9d, %rsi
    movl %eax, (%r11,%rsi,4)
    incl %r9d
.LsortItemsh1n:
    incl %ecx
    jmp .LsortItemsh1
.LsortItemsh1d:
    movq %r9, 48(%rsp)  # tail
    xorl %r8d, %r8d  # head
.LsortItemsh2:
    movl 48(%rsp), %eax
    cmpl %eax, %r8d
    jge .LsortItemsh2d
    movslq %r8d, %rax
    leaq sg_q(%rip), %rdi
    movl (%rdi,%rax,4), %eax  # item
    leaq sg_res(%rip), %rdi
    movslq %r12d, %rsi
    movl %eax, (%rdi,%rsi,4)
    incl %r12d
    # 后继
    leaq sg_istart(%rip), %rdi
    movl (%rdi,%rax,4), %ecx
    movl 4(%rdi,%rax,4), %edx
.LsortItemsi1:
    cmpl %edx, %ecx
    jge .LsortItemsi1d
    leaq sg_iadj(%rip), %rdi
    movslq %ecx, %rsi
    movl (%rdi,%rsi,4), %esi
    leaq sg_igindeg(%rip), %rdi
    movslq %esi, %rsi
    decl (%rdi,%rsi,4)
    jne .LsortItemsi1n
    movl 48(%rsp), %edi
    leaq sg_q(%rip), %r10
    movslq %edi, %rdi
    movl %esi, (%r10,%rdi,4)
    incl 48(%rsp)
.LsortItemsi1n:
    incl %ecx
    jmp .LsortItemsi1
.LsortItemsi1d:
    incl %r8d
    jmp .LsortItemsh2
.LsortItemsh2d:
    # 组内项目全部排完吗
    movl 40(%rsp), %eax
    subl 32(%rsp), %eax
    movl 48(%rsp), %ecx
    cmpl %eax, %ecx
    jb .LsortItemsfail
    incl %ebp
    jmp .LsortItemsg2
.LsortItemsg2d:
    # ---- 8. 输出 ----
    movl %r12d, %edi
    shll $2, %edi
    call malloc@PLT
    movq %rax, %rbx
    xorl %ecx, %ecx
.LsortItemsk1:
    cmpl %r12d, %ecx
    jge .LsortItemsk1d
    leaq sg_res(%rip), %rsi
    movslq %ecx, %rdx
    movl (%rsi,%rdx,4), %edx
    movslq %ecx, %rsi
    movl %edx, (%rbx,%rsi,4)
    incl %ecx
    jmp .LsortItemsk1
.LsortItemsk1d:
    movq (%rsp), %rcx
    movl %r12d, (%rcx)
    movq %rbx, %rax
    jmp .LsortItemsret
.LsortItemsfail:
    movq (%rsp), %rcx
    movl $0, (%rcx)
    movl $4, %edi
    call malloc@PLT
    jmp .LsortItemsret
.LsortItemsret:
    addq $56, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

