# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3579. Minimum Steps to Convert String with Operations
    # int minOperations(char *word1, char *word2)
    # 先切分子串，再对每个子串独立计算操作数。calc(l, r, rev) 统计不匹配
    # 字符对：若存在反向字符对 (a,b) 与 (b,a)，一次交换可同时修复两个位置。
    # 枚举最后一个子串的起点做 DP，并同时考虑整段翻转一次的情况。
    #
    # System V AMD64 ABI: rdi = word1, rsi = word2
    .bss
    .balign 4
op_cnt:
    .zero 676 * 4
op_f:
    .zero 101 * 4
    .text
    # int op_calc(w1, w2, l, r, rev)
    # rdi = w1, rsi = w2, edx = l, ecx = r, r8d = rev
op_calc:
    pushq %rbx
    pushq %rbp
    leaq op_cnt(%rip), %rbx
    xorl %eax, %eax
.Lop_calcclear:
    movl $0, (%rbx,%rax,4)
    incl %eax
    cmpl $676, %eax
    jl .Lop_calcclear
    movl %edx, %ebp  # l
    movl %edx, %r9d  # i
    xorl %r10d, %r10d  # 操作数
.Lop_calcloop:
    cmpl %ecx, %r9d
    jg .Lop_calcdone
    movl %r9d, %r11d  # j = i
    testl %r8d, %r8d
    jz .Lop_calcno_rev
    movl %ecx, %r11d
    subl %r9d, %r11d
    addl %ebp, %r11d  # j = r - (i - l)
.Lop_calcno_rev:
    movzbl (%rdi,%r11,1), %eax
    subl $97, %eax
    movzbl (%rsi,%r9,1), %edx
    subl $97, %edx
    cmpl %edx, %eax
    je .Lop_calcnext
    movl %edx, %r11d
    imull $26, %r11d
    addl %eax, %r11d  # cnt[b][a]
    cmpl $0, (%rbx,%r11,4)
    jle .Lop_calcnew_pair
    decl (%rbx,%r11,4)
    jmp .Lop_calcnext
.Lop_calcnew_pair:
    imull $26, %eax, %eax
    addl %edx, %eax  # cnt[a][b]
    incl (%rbx,%rax,4)
    incl %r10d
.Lop_calcnext:
    incl %r9d
    jmp .Lop_calcloop
.Lop_calcdone:
    movl %r10d, %eax
    popq %rbp
    popq %rbx
    ret
    .globl minOperations
minOperations:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $16, %rsp
    movq %rdi, %r12  # word1
    movq %rsi, %r13  # word2
    xorl %eax, %eax
.LminOperationslen:
    cmpb $0, (%r12,%rax,1)
    je .LminOperationslen_done
    incl %eax
    jmp .LminOperationslen
.LminOperationslen_done:
    movl %eax, %r14d  # n
    leaq op_f(%rip), %r15
    movl $0, (%r15)
    movl $1, %ecx
.LminOperationsinit:
    cmpl %r14d, %ecx
    jg .LminOperationsinit_done
    movl $1073741823, (%r15,%rcx,4)
    incl %ecx
    jmp .LminOperationsinit
.LminOperationsinit_done:
    movl $1, (%rsp)  # i
.LminOperationsi_loop:
    movl (%rsp), %eax
    cmpl %r14d, %eax
    jg .LminOperationsdone
    movl $1073741823, 8(%rsp)  # best
    xorl %ebx, %ebx  # j
.LminOperationsj_loop:
    cmpl (%rsp), %ebx
    jge .LminOperationsstore
    movq %r12, %rdi
    movq %r13, %rsi
    movl %ebx, %edx
    movl (%rsp), %ecx
    decl %ecx
    xorl %r8d, %r8d
    call op_calc
    movl %eax, 4(%rsp)  # 不翻转
    movq %r12, %rdi
    movq %r13, %rsi
    movl %ebx, %edx
    movl (%rsp), %ecx
    decl %ecx
    movl $1, %r8d
    call op_calc
    incl %eax  # 翻转一次本身算一个操作
    cmpl 4(%rsp), %eax
    jge .LminOperationsno_min
    movl %eax, 4(%rsp)
.LminOperationsno_min:
    movl 4(%rsp), %eax
    leaq op_f(%rip), %rdx
    addl (%rdx,%rbx,4), %eax
    cmpl 8(%rsp), %eax
    jge .LminOperationsno_best
    movl %eax, 8(%rsp)
.LminOperationsno_best:
    incl %ebx
    jmp .LminOperationsj_loop
.LminOperationsstore:
    movl (%rsp), %ecx
    leaq op_f(%rip), %rdx
    movl 8(%rsp), %eax
    movl %eax, (%rdx,%rcx,4)
    incl (%rsp)
    jmp .LminOperationsi_loop
.LminOperationsdone:
    movl %r14d, %ecx
    leaq op_f(%rip), %rdx
    movl (%rdx,%rcx,4), %eax
    addq $16, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

