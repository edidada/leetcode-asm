# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3529. Count Cells in Overlapping Horizontal and Vertical Substrings
    # int countCells(char **grid, int gridSize, int *gridColSize, char *pattern)
    # 水平子串按行优先连续读取（行末接下一行行首，但不从最后一行绕回）；
    # 竖直子串按列优先连续读取。分别用 KMP 求所有匹配区间，用差分数组标记覆盖，
    # 最后统计同时被水平和竖直匹配覆盖的格子数。
    #
    # System V AMD64 ABI:
    #   rdi = grid, esi = gridSize, rdx = gridColSize, rcx = pattern
    .bss
    .balign 1
co_h:
    .zero 100005 * 1
co_v:
    .zero 100005 * 1
    .balign 4
co_diff:
    .zero 100005 * 4
co_lps:
    .zero 100005 * 4
    .text
    .globl countCells
countCells:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $24, %rsp
    movq %rdi, %r12  # grid
    movl %esi, %r13d  # m
    movl (%rdx), %r15d  # 列数
    movq %rcx, %r14  # pattern
    movslq %r13d, %rax
    imulq %r15, %rax
    movq %rax, (%rsp)  # total = m * n
    # pattern 长度
    xorl %ecx, %ecx
.LcountCellsplen:
    cmpb $0, (%r14,%rcx,1)
    je .LcountCellsplen_done
    incl %ecx
    jmp .LcountCellsplen
.LcountCellsplen_done:
    movl %ecx, 8(%rsp)  # L
    leaq co_lps(%rip), %rbx
    movl $0, (%rbx)  # lps[0] = 0
    # 清空静态数组
    leaq co_h(%rip), %r8
    leaq co_v(%rip), %r9
    leaq co_diff(%rip), %r10
    xorl %ecx, %ecx
.LcountCellsclr:
    cmpq (%rsp), %rcx
    jg .LcountCellsclr_done
    movb $0, (%r8,%rcx,1)
    movb $0, (%r9,%rcx,1)
    movl $0, (%r10,%rcx,4)
    incl %ecx
    jmp .LcountCellsclr
.LcountCellsclr_done:
    # 计算 pattern 的 lps
    xorl %eax, %eax  # len
    movl $1, %ecx
    movl 8(%rsp), %r8d
.LcountCellslps_loop:
    cmpl %r8d, %ecx
    jge .LcountCellslps_done
    movb (%r14,%rcx,1), %dl
    cmpb (%r14,%rax,1), %dl
    je .LcountCellslps_match
    testl %eax, %eax
    jz .LcountCellslps_zero
    movl -4(%rbx,%rax,4), %eax
    jmp .LcountCellslps_loop
.LcountCellslps_match:
    incl %eax
    movl %eax, (%rbx,%rcx,4)
    incl %ecx
    jmp .LcountCellslps_loop
.LcountCellslps_zero:
    movl $0, (%rbx,%rcx,4)
    incl %ecx
    jmp .LcountCellslps_loop
.LcountCellslps_done:
    # 水平 KMP：行优先连续扫描
    xorl %ebp, %ebp  # q
    xorl %r8d, %r8d  # r
.LcountCellsh_row:
    cmpl %r13d, %r8d
    jge .LcountCellsh_done
    movslq %r8d, %rax
    movq (%r12,%rax,8), %r10
    movslq %r8d, %rdi
    imulq %r15, %rdi  # r * width
    xorl %r9d, %r9d  # c
.LcountCellsh_col:
    cmpl %r15d, %r9d
    jge .LcountCellsh_next_row
    movslq %r9d, %rax
    movb (%r10,%rax,1), %dl
.LcountCellsh_kmp:
    cmpb (%r14,%rbp,1), %dl
    je .LcountCellsh_match
    testl %ebp, %ebp
    jz .LcountCellsh_nomatch
    movl %ebp, %eax
    decl %eax
    movl (%rbx,%rax,4), %ebp
    jmp .LcountCellsh_kmp
.LcountCellsh_match:
    incl %ebp
    cmpl 8(%rsp), %ebp
    jl .LcountCellsh_nomatch
    leaq (%rdi,%r9,1), %rsi  # 匹配结束位置
    movslq %ebp, %rcx
    subq %rcx, %rsi
    incq %rsi  # 起始位置
    leaq co_diff(%rip), %rax
    addl $1, (%rax,%rsi,4)
    leaq (%rdi,%r9,1), %rsi
    incq %rsi
    addl $-1, (%rax,%rsi,4)
    movl %ebp, %eax
    decl %eax
    movl (%rbx,%rax,4), %ebp
.LcountCellsh_nomatch:
    incl %r9d
    jmp .LcountCellsh_col
.LcountCellsh_next_row:
    incl %r8d
    jmp .LcountCellsh_row
.LcountCellsh_done:
    # 前缀和生成水平覆盖
    leaq co_h(%rip), %r8
    leaq co_diff(%rip), %r9
    xorl %ecx, %ecx
    xorl %edx, %edx
.LcountCellsh_pref:
    cmpq (%rsp), %rcx
    jge .LcountCellsh_pref_done
    addl (%r9,%rcx,4), %edx
    testl %edx, %edx
    jle .LcountCellsh_pref_next
    movb $1, (%r8,%rcx,1)
.LcountCellsh_pref_next:
    incl %ecx
    jmp .LcountCellsh_pref
.LcountCellsh_pref_done:
    # 重置差分数组
    leaq co_diff(%rip), %r9
    xorl %ecx, %ecx
.LcountCellsrd:
    cmpq (%rsp), %rcx
    jg .LcountCellsrd_done
    movl $0, (%r9,%rcx,4)
    incl %ecx
    jmp .LcountCellsrd
.LcountCellsrd_done:
    # 竖直 KMP：列优先连续扫描
    xorl %ebp, %ebp
    xorl %r8d, %r8d  # c
.LcountCellsv_col:
    cmpl %r15d, %r8d
    jge .LcountCellsv_done
    xorl %r9d, %r9d  # r
.LcountCellsv_row:
    cmpl %r13d, %r9d
    jge .LcountCellsv_next_col
    movslq %r9d, %rax
    movq (%r12,%rax,8), %r10
    movslq %r8d, %rax
    movb (%r10,%rax,1), %dl
    movslq %r8d, %r11
    imulq %r13, %r11
    addq %r9, %r11  # 列优先位置 j
.LcountCellsv_kmp:
    cmpb (%r14,%rbp,1), %dl
    je .LcountCellsv_match
    testl %ebp, %ebp
    jz .LcountCellsv_nomatch
    movl %ebp, %eax
    decl %eax
    movl (%rbx,%rax,4), %ebp
    jmp .LcountCellsv_kmp
.LcountCellsv_match:
    incl %ebp
    cmpl 8(%rsp), %ebp
    jl .LcountCellsv_nomatch
    leaq co_diff(%rip), %rax
    movslq %ebp, %rcx
    movq %r11, %rsi
    subq %rcx, %rsi
    incq %rsi
    addl $1, (%rax,%rsi,4)
    leaq 1(%r11), %rsi
    addl $-1, (%rax,%rsi,4)
    movl %ebp, %eax
    decl %eax
    movl (%rbx,%rax,4), %ebp
.LcountCellsv_nomatch:
    incl %r9d
    jmp .LcountCellsv_row
.LcountCellsv_next_col:
    incl %r8d
    jmp .LcountCellsv_col
.LcountCellsv_done:
    # 前缀和并按列优先位置映射回行优先编号
    leaq co_v(%rip), %r8
    leaq co_diff(%rip), %r9
    xorl %ecx, %ecx
    xorl %r11d, %r11d
.LcountCellsvp:
    cmpq (%rsp), %rcx
    jge .LcountCellscount
    addl (%r9,%rcx,4), %r11d
    testl %r11d, %r11d
    jle .LcountCellsvp_next
    movq %rcx, %rax
    xorl %edx, %edx
    divq %r13  # rax = c, rdx = r
    imulq %r15, %rdx  # r * width
    addq %rdx, %rax  # + c
    movb $1, (%r8,%rax,1)
.LcountCellsvp_next:
    incl %ecx
    jmp .LcountCellsvp
.LcountCellscount:
    leaq co_h(%rip), %r8
    leaq co_v(%rip), %r9
    xorl %eax, %eax
    xorl %ecx, %ecx
.LcountCellscnt:
    cmpq (%rsp), %rcx
    jge .LcountCellsdone
    cmpb $0, (%r8,%rcx,1)
    je .LcountCellscnt_next
    cmpb $0, (%r9,%rcx,1)
    je .LcountCellscnt_next
    incl %eax
.LcountCellscnt_next:
    incl %ecx
    jmp .LcountCellscnt
.LcountCellsdone:
    addq $24, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

