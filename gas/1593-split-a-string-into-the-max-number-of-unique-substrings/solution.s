# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1593. Split a String Into the Max Number of Unique Substrings
    # int maxUniqueSplit(char* s)
    #
    # 回溯：枚举切点，用列表记录已经用过的子串（比较长度 + 逐字符）。
    .bss
st93:
    .zero 20 * 4
en93:
    .zero 20 * 4
cnt93:
    .zero 1 * 4
ptr93:
    .zero 1 * 8
len93:
    .zero 1 * 4
    .text
    .globl maxUniqueSplit
maxUniqueSplit:
    pushq %rbx
    movq %rdi, ptr93(%rip)
    xorl %ecx, %ecx
.LmaxUniqueSplitl:
    movslq %ecx, %rax
    cmpb $0, (%rdi,%rax,1)
    je .LmaxUniqueSplitd
    incl %ecx
    jmp .LmaxUniqueSplitl
.LmaxUniqueSplitd:
    movl %ecx, len93(%rip)
    movl $0, cnt93(%rip)
    xorl %edi, %edi
    call best93
    popq %rbx
    ret
    # edi = 起点 -> eax = 最多还能切出的段数
best93:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $16, %rsp
    movl %edi, %r12d
    movl len93(%rip), %eax
    cmpl %eax, %r12d
    jl .Lbest93go
    xorl %eax, %eax
    jmp .Lbest93ret
.Lbest93go:
    movl $-1, (%rsp)  # 最优
    movl %r12d, %r13d
    incl %r13d  # 结束位置
.Lbest93el:
    movl len93(%rip), %eax
    cmpl %eax, %r13d
    jg .Lbest93eld
    # 检查 [r12, r13) 是否用过
    movq ptr93(%rip), %rbx
    movl cnt93(%rip), %r14d
    xorl %r15d, %r15d
.Lbest93chk:
    cmpl %r14d, %r15d
    jge .Lbest93ok
    # 长度比较
    leaq st93(%rip), %rbp
    leaq en93(%rip), %r9
    movslq %r15d, %rax
    movl (%r9,%rax,4), %ecx
    movl (%rbp,%rax,4), %edx
    subl %edx, %ecx  # 旧长度
    movl %r13d, %eax
    subl %r12d, %eax  # 新长度
    cmpl %eax, %ecx
    jne .Lbest93next
    # 逐字符比较
    xorl %esi, %esi
.Lbest93cmp:
    cmpl %ecx, %esi
    jge .Lbest93used
    leaq st93(%rip), %rbp
    movslq %r15d, %rax
    movl (%rbp,%rax,4), %edx
    addl %esi, %edx
    movslq %edx, %rdx
    movzbl (%rbx,%rdx,1), %r8d
    movl %r12d, %eax
    addl %esi, %eax
    cdqe 
    movzbl (%rbx,%rax,1), %r9d
    cmpl %r9d, %r8d
    jne .Lbest93next
    incl %esi
    jmp .Lbest93cmp
.Lbest93used:
    jmp .Lbest93eb
.Lbest93next:
    incl %r15d
    jmp .Lbest93chk
.Lbest93ok:
    # 加入并递归
    leaq st93(%rip), %rbp
    leaq en93(%rip), %r9
    movslq %r14d, %rax
    movl %r12d, (%rbp,%rax,4)
    movl %r13d, (%r9,%rax,4)
    incl cnt93(%rip)
    movl %r13d, %edi
    call best93
    decl cnt93(%rip)
    incl %eax
    cmpl (%rsp), %eax
    jle .Lbest93eb
    movl %eax, (%rsp)
.Lbest93eb:
    incl %r13d
    jmp .Lbest93el
.Lbest93eld:
    movl (%rsp), %eax
.Lbest93ret:
    addq $16, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

