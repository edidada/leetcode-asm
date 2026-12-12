# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1017. Convert to Base -2
    # char* baseNeg2(int n)
    #
    # 迭代：rem = n & 1，n = -(n - rem) / 2，把 rem 逐个写进缓冲后反转。
    .bss
    .balign 4
buf:
    .zero 64 * 1
    .text
    .globl baseNeg2
baseNeg2:
    pushq %rbx
    pushq %r12
    subq $8, %rsp
    movl %edi, %ebx
    xorl %r12d, %r12d
    testl %ebx, %ebx
    jnz .LbaseNeg2go
    movl $2, %edi
    call malloc@PLT
    movw $48, (%rax)
    jmp .LbaseNeg2out
.LbaseNeg2go:
.LbaseNeg2loop:
    testl %ebx, %ebx
    jz .LbaseNeg2done
    movl %ebx, %eax
    andl $1, %eax
    addl $48, %eax
    movslq %r12d, %rcx
    leaq buf(%rip), %rdx
    movb %al, (%rdx,%rcx,1)
    incl %r12d
    movl %ebx, %ecx
    andl $1, %ecx
    subl %ecx, %ebx
    sarl $1, %ebx
    negl %ebx
    jmp .LbaseNeg2loop
.LbaseNeg2done:
    movslq %r12d, %rdi
    incq %rdi
    call malloc@PLT
    movq %rax, %rbx
    xorl %ecx, %ecx
.LbaseNeg2rev:
    cmpl %r12d, %ecx
    jge .LbaseNeg2revd
    movl %r12d, %eax
    decl %eax
    subl %ecx, %eax
    movslq %eax, %rax
    leaq buf(%rip), %rdx
    movb (%rdx,%rax,1), %r8b
    movslq %ecx, %rax
    movb %r8b, (%rbx,%rax,1)
    incl %ecx
    jmp .LbaseNeg2rev
.LbaseNeg2revd:
    movslq %r12d, %rax
    movb $0, (%rbx,%rax,1)
    movq %rbx, %rax
.LbaseNeg2out:
    addq $8, %rsp
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

