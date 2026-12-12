# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3703. Remove K-Balanced Substrings
    # char* removeSubstring(char* s, int k)
    #
    .bss
sb7:
    .zero 100005 * 1
op7:
    .zero 100005 * 4
cl7:
    .zero 100005 * 4
ob7:
    .zero 100005 * 1
    .text
    .globl removeSubstring
removeSubstring:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12
    movl %esi, %r13d
    xorl %eax, %eax
.LremoveSubstringsl:
    cmpb $0, (%r12,%rax,1)
    je .LremoveSubstringsd
    incq %rax
    jmp .LremoveSubstringsl
.LremoveSubstringsd:
    movq %rax, %r14
    xorl %r15d, %r15d
    xorl %ebx, %ebx
.LremoveSubstringlp:
    cmpq %r14, %rbx
    jge .LremoveSubstringlpd
    xorl %ecx, %ecx
    xorl %r8d, %r8d
    testl %r15d, %r15d
    jz .LremoveSubstringfirst
    movl %r15d, %eax
    decl %eax
    cdqe 
    leaq op7(%rip), %rdi
    movl (%rdi,%rax,4), %ecx
    leaq cl7(%rip), %rdi
    movl (%rdi,%rax,4), %r8d
.LremoveSubstringfirst:
    movzbl (%r12,%rbx,1), %eax
    movslq %r15d, %rdx
    leaq sb7(%rip), %rdi
    movb %al, (%rdi,%rdx,1)
    cmpb $40, %al
    jne .LremoveSubstringclose
    incl %ecx
    xorl %r8d, %r8d
    jmp .LremoveSubstringst
.LremoveSubstringclose:
    incl %r8d
    xorl %ecx, %ecx
.LremoveSubstringst:
    leaq op7(%rip), %rax
    movl %ecx, (%rax,%rdx,4)
    leaq cl7(%rip), %rax
    movl %r8d, (%rax,%rdx,4)
    incl %r15d
.LremoveSubstringck:
    movl %r13d, %eax
    addl %eax, %eax
    cmpl %eax, %r15d
    jl .LremoveSubstringnxt
    movl %r15d, %eax
    decl %eax
    cdqe 
    leaq cl7(%rip), %rdx
    cmpl %r13d, (%rdx,%rax,4)
    jl .LremoveSubstringnxt
    movl %r15d, %eax
    subl %r13d, %eax
    decl %eax
    cdqe 
    leaq op7(%rip), %rdx
    cmpl %r13d, (%rdx,%rax,4)
    jl .LremoveSubstringnxt
    movl %r13d, %eax
    addl %eax, %eax
    subl %eax, %r15d
    jmp .LremoveSubstringck
.LremoveSubstringnxt:
    incq %rbx
    jmp .LremoveSubstringlp
.LremoveSubstringlpd:
    leaq ob7(%rip), %rdi
    leaq sb7(%rip), %rsi
    xorl %ecx, %ecx
.LremoveSubstringcp:
    cmpl %r15d, %ecx
    jge .LremoveSubstringcpd
    movb (%rsi,%rcx,1), %al
    movb %al, (%rdi,%rcx,1)
    incl %ecx
    jmp .LremoveSubstringcp
.LremoveSubstringcpd:
    movb $0, (%rdi,%rcx,1)
    leaq ob7(%rip), %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

