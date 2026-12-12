# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2785. Sort Vowels in a String
    # char *sortVowels(char *s)
    # 收集所有元音，按 ASCII 升序排序后按原位置写回，辅音保持不动。
    #
    # System V AMD64 ABI: rdi = s
    .bss
    .balign 8
sv_buf:
    .zero 10005 * 1
sv_vow:
    .zero 10005 * 1
    .text
    .globl sortVowels
sortVowels:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # s
    leaq sv_buf(%rip), %rbx
    leaq sv_vow(%rip), %rbp
    xorl %r13d, %r13d  # 元音个数
    xorl %ecx, %ecx  # 下标
    # 拷贝字符串并收集元音
.LsortVowelscollect:
    movzbl (%r12,%rcx,1), %eax
    testl %eax, %eax
    jz .LsortVowelscollected
    movslq %ecx, %rdx
    movb %al, (%rbx,%rdx,1)
    # 是否元音
    cmpl $97, %eax
    je .LsortVowelsvowel
    cmpl $101, %eax
    je .LsortVowelsvowel
    cmpl $105, %eax
    je .LsortVowelsvowel
    cmpl $111, %eax
    je .LsortVowelsvowel
    cmpl $117, %eax
    je .LsortVowelsvowel
    cmpl $65, %eax
    je .LsortVowelsvowel
    cmpl $69, %eax
    je .LsortVowelsvowel
    cmpl $73, %eax
    je .LsortVowelsvowel
    cmpl $79, %eax
    je .LsortVowelsvowel
    cmpl $85, %eax
    je .LsortVowelsvowel
    jmp .LsortVowelsnextchar
.LsortVowelsvowel:
    movslq %r13d, %rdx
    movb %al, (%rbp,%rdx,1)
    incl %r13d
.LsortVowelsnextchar:
    incl %ecx
    jmp .LsortVowelscollect
.LsortVowelscollected:
    movslq %ecx, %rax
    movb $0, (%rbx,%rax,1)
    # 插入排序元音
    movl $1, %r14d
.LsortVowelssortout:
    cmpl %r13d, %r14d
    jge .LsortVowelsrewrite
    movslq %r14d, %rax
    movzbl (%rbp,%rax,1), %r15d  # 待插入值
    movl %r14d, %ecx  # 位置
.LsortVowelsshift:
    testl %ecx, %ecx
    jle .LsortVowelsplace
    movslq %ecx, %rax
    movzbl -1(%rbp,%rax,1), %edx
    cmpl %r15d, %edx
    jle .LsortVowelsplace
    movb %dl, (%rbp,%rax,1)
    decl %ecx
    jmp .LsortVowelsshift
.LsortVowelsplace:
    movslq %ecx, %rax
    movb %r15b, (%rbp,%rax,1)
    incl %r14d
    jmp .LsortVowelssortout
.LsortVowelsrewrite:
    xorl %r14d, %r14d  # 元音写回下标
    xorl %ecx, %ecx
.LsortVowelsrew:
    movzbl (%rbx,%rcx,1), %eax
    testl %eax, %eax
    jz .LsortVowelsdone
    # 原字符是否元音
    cmpl $97, %eax
    je .LsortVowelsput
    cmpl $101, %eax
    je .LsortVowelsput
    cmpl $105, %eax
    je .LsortVowelsput
    cmpl $111, %eax
    je .LsortVowelsput
    cmpl $117, %eax
    je .LsortVowelsput
    cmpl $65, %eax
    je .LsortVowelsput
    cmpl $69, %eax
    je .LsortVowelsput
    cmpl $73, %eax
    je .LsortVowelsput
    cmpl $79, %eax
    je .LsortVowelsput
    cmpl $85, %eax
    je .LsortVowelsput
    jmp .LsortVowelsskip
.LsortVowelsput:
    movslq %r14d, %rax
    movzbl (%rbp,%rax,1), %edx
    movslq %ecx, %rax
    movb %dl, (%rbx,%rax,1)
    incl %r14d
.LsortVowelsskip:
    incl %ecx
    jmp .LsortVowelsrew
.LsortVowelsdone:
    movq %rbx, %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

