# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3720. Lexicographically Smallest Permutation Greater Than Target
    # char* lexGreaterPermutation(char* s, char* target)
    #
    .bss
    .balign 4
c0:
    .zero 26 * 4
oc0:
    .zero 512 * 1
    .text
    .globl lexGreaterPermutation
lexGreaterPermutation:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12
    movq %rsi, %r13
    xorl %eax, %eax
.LlexGreaterPermutationsl:
    cmpb $0, (%r12,%rax,1)
    je .LlexGreaterPermutationsd
    incq %rax
    jmp .LlexGreaterPermutationsl
.LlexGreaterPermutationsd:
    movq %rax, %r14
    leaq c0(%rip), %rdi
    movl $26, %ecx
    xorl %eax, %eax
    rep stosl
    xorq %rcx, %rcx
.LlexGreaterPermutationfl:
    cmpq %r14, %rcx
    jge .LlexGreaterPermutationfld
    movzbl (%r12,%rcx,1), %eax
    subl $97, %eax
    leaq c0(%rip), %rsi
    movslq %eax, %rdx
    incl (%rsi,%rdx,4)
    incq %rcx
    jmp .LlexGreaterPermutationfl
.LlexGreaterPermutationfld:
    leaq oc0(%rip), %rdi
    movb $0, (%rdi)
    xorl %ebx, %ebx
    xorl %ebp, %ebp
.LlexGreaterPermutationol:
    cmpq %r14, %rbx
    jge .LlexGreaterPermutationfend
    leaq c0(%rip), %rsi
    movzbl (%r13,%rbx,1), %eax
    subl $97, %eax
    incl %eax
.LlexGreaterPermutationtry:
    cmpl $26, %eax
    jge .LlexGreaterPermutationext
    movslq %eax, %rdx
    cmpl $0, (%rsi,%rdx,4)
    jg .LlexGreaterPermutationfound
    incl %eax
    jmp .LlexGreaterPermutationtry
.LlexGreaterPermutationext:
    leaq c0(%rip), %rsi
    movzbl (%r13,%rbx,1), %eax
    subl $97, %eax
    movslq %eax, %rdx
    cmpl $0, (%rsi,%rdx,4)
    jle .LlexGreaterPermutationfend
    decl (%rsi,%rdx,4)
    incq %rbx
    jmp .LlexGreaterPermutationol
.LlexGreaterPermutationfound:
    movl %eax, %r15d
    xorl %r10d, %r10d
.LlexGreaterPermutationcpa:
    cmpl %ebx, %r10d
    jge .LlexGreaterPermutationcpb
    movslq %r10d, %rdx
    movb (%r13,%rdx,1), %al
    leaq oc0(%rip), %rdi
    movb %al, (%rdi,%rdx,1)
    incl %r10d
    jmp .LlexGreaterPermutationcpa
.LlexGreaterPermutationcpb:
    movl %r15d, %eax
    addl $97, %eax
    leaq oc0(%rip), %rdi
    movslq %r10d, %rdx
    movb %al, (%rdi,%rdx,1)
    incl %r10d
    leaq c0(%rip), %rsi
    movslq %r15d, %rdx
    decl (%rsi,%rdx,4)
    xorl %ecx, %ecx
.LlexGreaterPermutationchl:
    cmpl $26, %ecx
    jge .LlexGreaterPermutationchd
    movslq %ecx, %rdx
    movl (%rsi,%rdx,4), %r11d
.LlexGreaterPermutationfill:
    testl %r11d, %r11d
    jz .LlexGreaterPermutationchnext
    movl %ecx, %r8d
    addl $97, %r8d
    leaq oc0(%rip), %rdi
    movslq %r10d, %rdx
    movb %r8b, (%rdi,%rdx,1)
    incl %r10d
    decl %r11d
    jmp .LlexGreaterPermutationfill
.LlexGreaterPermutationchnext:
    incl %ecx
    jmp .LlexGreaterPermutationchl
.LlexGreaterPermutationchd:
    leaq oc0(%rip), %rdi
    movslq %r10d, %rdx
    movb $0, (%rdi,%rdx,1)
    movl $1, %ebp
    leaq c0(%rip), %rsi
    movslq %r15d, %rdx
    incl (%rsi,%rdx,4)
    jmp .LlexGreaterPermutationext
.LlexGreaterPermutationfend:
    testl %ebp, %ebp
    jnz .LlexGreaterPermutationfin
    leaq oc0(%rip), %rdi
    movb $0, (%rdi)
.LlexGreaterPermutationfin:
    leaq oc0(%rip), %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

