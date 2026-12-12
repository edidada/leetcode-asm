# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2156. Find Substring With Given Hash Value
    # char* subStrHash(char* s, int power, int modulo, int k, int hashValue)
    #
    # hash(s[i..i+k-1]) = Σ val(s[i+j]) * power^j。从右向左滚动：
    # H(i-1) = val(i-1) + power*H(i) - power^k*val(i+k-1)  (mod modulo)
    # 全程按非负取模，最后取命中的最小起点。
    .bss
buf56:
    .zero 100005 * 1
pk56:
    .zero 1 * 4
h56:
    .zero 1 * 4
st56:
    .zero 1 * 4
best56:
    .zero 1 * 4
    .text
    # rax = rax mod r11（非负）
    .globl subStrHash
subStrHash:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    pushq %rbp
    movq %rdi, %rbx  # s
    movl %esi, %r12d  # power
    movl %edx, %r13d  # modulo
    movl %ecx, %r14d  # k
    movl %r8d, %r15d  # hashValue
    xorl %eax, %eax
.LsubStrHashsl:
    cmpb $0, (%rbx,%rax,1)
    je .LsubStrHashsld
    incl %eax
    jmp .LsubStrHashsl
.LsubStrHashsld:
    movl %eax, %ebp  # n
    # pk = power^k mod modulo
    movl $1, %r8d
    xorl %ecx, %ecx
.LsubStrHashpk:
    cmpl %r14d, %ecx
    jge .LsubStrHashpkd
    movslq %r8d, %rax
    movslq %r12d, %r9
    imulq %r9, %rax
    xorl %edx, %edx
    movslq %r13d, %r10
    divq %r10
    movl %edx, %r8d
    incl %ecx
    jmp .LsubStrHashpk
.LsubStrHashpkd:
    movl %r8d, pk56(%rip)
    # start = n-k，正向算 H(start)
    movl %ebp, %eax
    subl %r14d, %eax
    movl %eax, st56(%rip)
    xorl %r8d, %r8d  # h
    movl $1, %r9d  # pow
    xorl %ecx, %ecx
.LsubStrHashh0:
    cmpl %r14d, %ecx
    jge .LsubStrHashh0d
    movl st56(%rip), %edx
    addl %ecx, %edx
    movslq %edx, %rdx
    movzbl (%rbx,%rdx,1), %eax
    subl $97, %eax
    incl %eax  # val
    movslq %eax, %rax
    movslq %r9d, %r10
    imulq %r10, %rax  # val*pow
    movslq %r8d, %r11
    addq %r11, %rax
    xorl %edx, %edx
    movslq %r13d, %r10
    divq %r10
    movl %edx, %r8d  # h
    movslq %r9d, %rax
    movslq %r12d, %r10
    imulq %r10, %rax
    xorl %edx, %edx
    movslq %r13d, %r10
    divq %r10
    movl %edx, %r9d  # pow
    incl %ecx
    jmp .LsubStrHashh0
.LsubStrHashh0d:
    movl %r8d, h56(%rip)
    movl $-1, best56(%rip)
.LsubStrHashchk:
    movl h56(%rip), %eax
    cmpl %r15d, %eax
    jne .LsubStrHashnxt
    movl st56(%rip), %eax
    movl %eax, best56(%rip)
.LsubStrHashnxt:
    cmpl $0, st56(%rip)
    je .LsubStrHashdone
    # 左移一格
    decl st56(%rip)
    movl st56(%rip), %eax
    # a = power*h mod m
    movslq h56(%rip), %rax
    movslq %r12d, %r10
    imulq %r10, %rax
    xorl %edx, %edx
    movslq %r13d, %r10
    divq %r10
    movq %rdx, %r8  # a
    # 加上 val(i-1)
    movslq st56(%rip), %rax
    movzbl (%rbx,%rax,1), %r9d
    subl $97, %r9d
    incl %r9d
    movslq %r9d, %r9
    addq %r9, %r8
    movq %r8, %rax
    xorl %edx, %edx
    movslq %r13d, %r10
    divq %r10
    movq %rdx, %r8  # t = (a + val) mod m
    # b = pk * val(i+k-1) mod m
    movl st56(%rip), %eax
    addl %r14d, %eax
    movslq %eax, %rax
    movzbl (%rbx,%rax,1), %r9d
    subl $97, %r9d
    incl %r9d
    movslq %r9d, %r9
    movslq pk56(%rip), %rax
    imulq %r9, %rax
    xorl %edx, %edx
    movslq %r13d, %r10
    divq %r10
    # h = t - b, 若为负则 +m
    movq %r8, %rax
    subq %rdx, %rax
    jge .LsubStrHashpos
    movslq %r13d, %r10
    addq %r10, %rax
.LsubStrHashpos:
    movl %eax, h56(%rip)
    jmp .LsubStrHashchk
.LsubStrHashdone:
    movl best56(%rip), %eax
    leaq buf56(%rip), %r9
    testl %eax, %eax
    js .LsubStrHashempty
    xorl %ecx, %ecx
.LsubStrHashcp:
    cmpl %r14d, %ecx
    jge .LsubStrHashcpd
    movl %eax, %edx
    addl %ecx, %edx
    movslq %edx, %rdx
    movzbl (%rbx,%rdx,1), %r8d
    movslq %ecx, %r10
    movb %r8b, (%r9,%r10,1)
    incl %ecx
    jmp .LsubStrHashcp
.LsubStrHashcpd:
    movslq %ecx, %r10
    movb $0, (%r9,%r10,1)
    movq %r9, %rax
    jmp .LsubStrHashret
.LsubStrHashempty:
    movb $0, (%r9)
    movq %r9, %rax
.LsubStrHashret:
    popq %rbp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

