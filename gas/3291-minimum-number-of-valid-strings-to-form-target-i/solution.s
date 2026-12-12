# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3291. Minimum Number of Valid Strings to Form Target I
    # int minValidStrings(char** words, int wordsSize, char* target)
    #
    .bss
    .balign 4
dpv:
    .zero 5005 * 4
    .text
    .globl minValidStrings
minValidStrings:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12
    movl %esi, %r13d
    movq %rdx, %r14
    xorl %eax, %eax
.LminValidStringssl:
    cmpb $0, (%r14,%rax,1)
    je .LminValidStringssd
    incq %rax
    jmp .LminValidStringssl
.LminValidStringssd:
    movq %rax, %r15
    leaq dpv(%rip), %rbx
    movl $0, (%rbx)
    movl $1, %ecx
.LminValidStringsini:
    cmpl %r15d, %ecx
    jg .LminValidStringsinid
    movl $1061109567, (%rbx,%rcx,4)
    incl %ecx
    jmp .LminValidStringsini
.LminValidStringsinid:
    xorl %r8d, %r8d
.LminValidStringsil:
    cmpq %r15, %r8
    jge .LminValidStringsid
    movl (%rbx,%r8,4), %eax
    cmpl $1061109567, %eax
    je .LminValidStringsin
    xorl %r9d, %r9d
    xorl %r10d, %r10d
.LminValidStringswl:
    cmpl %r13d, %r10d
    jge .LminValidStringswd
    movslq %r10d, %rax
    movq (%r12,%rax,8), %rax
    xorl %ecx, %ecx
.LminValidStringsml:
    movslq %ecx, %rdx
    movzbl (%rax,%rdx,1), %edx
    testl %edx, %edx
    jz .LminValidStringsmd
    leaq (%r8,%rcx,1), %r11
    cmpq %r15, %r11
    jge .LminValidStringsmd
    cmpb (%r14,%r11,1), %dl
    jne .LminValidStringsmd
    incl %ecx
    jmp .LminValidStringsml
.LminValidStringsmd:
    cmpl %r9d, %ecx
    jle .LminValidStringswn
    movl %ecx, %r9d
.LminValidStringswn:
    incl %r10d
    jmp .LminValidStringswl
.LminValidStringswd:
    movl (%rbx,%r8,4), %eax
    incl %eax
    movl $1, %r11d
.LminValidStringsul:
    cmpl %r9d, %r11d
    jg .LminValidStringsin
    leaq (%r8,%r11,1), %rdx
    movl (%rbx,%rdx,4), %ecx
    cmpl %ecx, %eax
    jge .LminValidStringsun
    movl %eax, (%rbx,%rdx,4)
.LminValidStringsun:
    incl %r11d
    jmp .LminValidStringsul
.LminValidStringsin:
    incq %r8
    jmp .LminValidStringsil
.LminValidStringsid:
    movl (%rbx,%r15,4), %eax
    cmpl $1061109567, %eax
    jne .LminValidStringsfin
    movl $-1, %eax
.LminValidStringsfin:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

