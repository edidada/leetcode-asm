# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2981. Find Longest Special Substring That Occurs Thrice I
    # int maximumLength(char* s)
    #
    .text
    .globl maximumLength
maximumLength:
    pushq %rbx
    pushq %r12
    pushq %r13
    xorl %r10d, %r10d
.LmaximumLengthlen:
    movslq %r10d, %r11
    cmpb $0, (%rdi,%r11,1)
    je .LmaximumLengthlend
    incl %r10d
    jmp .LmaximumLengthlen
.LmaximumLengthlend:
    movl %r10d, %r9d
.LmaximumLengthL:
    cmpl $1, %r9d
    jl .LmaximumLengthnone
    movl %r10d, %r11d
    subl %r9d, %r11d
    xorl %r8d, %r8d
.LmaximumLengthi:
    cmpl %r11d, %r8d
    jg .LmaximumLengthnextL
    movslq %r8d, %rax
    movzbl (%rdi,%rax,1), %ecx
    movl $1, %edx
.LmaximumLengthc1:
    cmpl %r9d, %edx
    jge .LmaximumLengthcnt
    movl %r8d, %eax
    addl %edx, %eax
    cdqe 
    cmpb (%rdi,%rax,1), %cl
    jne .LmaximumLengthiadv
    incl %edx
    jmp .LmaximumLengthc1
.LmaximumLengthcnt:
    xorl %r12d, %r12d
    xorl %ebx, %ebx
.LmaximumLengthcb:
    cmpl %r11d, %ebx
    jg .LmaximumLengthcbd
    xorl %edx, %edx
.LmaximumLengthcc:
    cmpl %r9d, %edx
    jge .LmaximumLengthhit
    movl %ebx, %eax
    addl %edx, %eax
    cdqe 
    movzbl (%rdi,%rax,1), %r13d
    movl %r8d, %eax
    addl %edx, %eax
    cdqe 
    movzbl (%rdi,%rax,1), %eax
    cmpl %r13d, %eax
    jne .LmaximumLengthcbnext
    incl %edx
    jmp .LmaximumLengthcc
.LmaximumLengthhit:
    incl %r12d
    cmpl $3, %r12d
    jl .LmaximumLengthcbnext
    movl %r9d, %eax
    jmp .LmaximumLengthret
.LmaximumLengthcbnext:
    incl %ebx
    jmp .LmaximumLengthcb
.LmaximumLengthcbd:
.LmaximumLengthiadv:
    incl %r8d
    jmp .LmaximumLengthi
.LmaximumLengthnextL:
    decl %r9d
    jmp .LmaximumLengthL
.LmaximumLengthnone:
    movl $-1, %eax
.LmaximumLengthret:
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

