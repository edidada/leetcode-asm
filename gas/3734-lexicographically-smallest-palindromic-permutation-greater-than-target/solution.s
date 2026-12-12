# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3734. Lexicographically Smallest Palindromic Permutation Greater Than Target
    # char* lexPalindromicPermutation(char* s, char* target)
    #
    .bss
    .balign 4
ct4:
    .zero 26 * 4
mch4:
    .zero 4 * 4
hb4:
    .zero 160 * 1
ob4:
    .zero 512 * 1
    .text
    # ---- 由 hb4（长度 r15）与 mch4 拼出回文到 ob4 ----
buildout:
    leaq hb4(%rip), %rsi
    leaq ob4(%rip), %rdi
    xorl %ecx, %ecx
.Lbuildoutc1:
    cmpq %r15, %rcx
    jge .Lbuildoutc1d
    movb (%rsi,%rcx,1), %al
    movb %al, (%rdi,%rcx,1)
    incq %rcx
    jmp .Lbuildoutc1
.Lbuildoutc1d:
    movl mch4(%rip), %eax
    cmpl $-1, %eax
    je .Lbuildoutc2
    addl $97, %eax
    movslq %ecx, %rdx
    movb %al, (%rdi,%rdx,1)
    incl %ecx
.Lbuildoutc2:
    xorl %edx, %edx
.Lbuildoutc3:
    cmpq %r15, %rdx
    jge .Lbuildoutc3d
    movl %r15d, %eax
    decl %eax
    subl %edx, %eax
    cdqe 
    movb (%rsi,%rax,1), %r8b
    movslq %ecx, %r9
    movb %r8b, (%rdi,%r9,1)
    incl %ecx
    incl %edx
    jmp .Lbuildoutc3
.Lbuildoutc3d:
    movslq %ecx, %r9
    movb $0, (%rdi,%r9,1)
    ret
    .globl lexPalindromicPermutation
lexPalindromicPermutation:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12
    movq %rsi, %r13
    xorl %eax, %eax
.LlexPalindromicPermutationsl:
    cmpb $0, (%r12,%rax,1)
    je .LlexPalindromicPermutationsd
    incq %rax
    jmp .LlexPalindromicPermutationsl
.LlexPalindromicPermutationsd:
    movq %rax, %r14
    leaq ct4(%rip), %rdi
    movl $26, %ecx
    xorl %eax, %eax
    rep stosl
    xorl %ecx, %ecx
.LlexPalindromicPermutationcn:
    cmpq %r14, %rcx
    jge .LlexPalindromicPermutationcnd
    movzbl (%r12,%rcx,1), %eax
    subl $97, %eax
    leaq ct4(%rip), %rsi
    movslq %eax, %rdx
    incl (%rsi,%rdx,4)
    incq %rcx
    jmp .LlexPalindromicPermutationcn
.LlexPalindromicPermutationcnd:
    movl $-1, mch4(%rip)
    xorl %ebx, %ebx
    xorl %ecx, %ecx
.LlexPalindromicPermutationod:
    cmpl $26, %ecx
    jge .LlexPalindromicPermutationodd
    leaq ct4(%rip), %rsi
    movslq %ecx, %rdx
    movl (%rsi,%rdx,4), %eax
    testl $1, %eax
    jz .LlexPalindromicPermutationev
    incl %ebx
    movl %ecx, mch4(%rip)
.LlexPalindromicPermutationev:
    shrl $1, %eax
    movl %eax, (%rsi,%rdx,4)
    incl %ecx
    jmp .LlexPalindromicPermutationod
.LlexPalindromicPermutationodd:
    leaq ob4(%rip), %rdi
    movb $0, (%rdi)
    cmpl $1, %ebx
    jg .LlexPalindromicPermutationempty
    movq %r14, %rax
    shrq $1, %rax
    movq %rax, %r15
    xorl %ebx, %ebx
    xorl %ebp, %ebp
.LlexPalindromicPermutationlp:
    cmpq %r15, %rbx
    jge .LlexPalindromicPermutationmid
    movzbl (%r13,%rbx,1), %eax
    subl $97, %eax
    incl %eax
    leaq ct4(%rip), %rsi
.LlexPalindromicPermutationtry:
    cmpl $26, %eax
    jge .LlexPalindromicPermutationext
    movslq %eax, %rdx
    cmpl $0, (%rsi,%rdx,4)
    jg .LlexPalindromicPermutationfound
    incl %eax
    jmp .LlexPalindromicPermutationtry
.LlexPalindromicPermutationext:
    leaq ct4(%rip), %rsi
    movzbl (%r13,%rbx,1), %eax
    subl $97, %eax
    movslq %eax, %rdx
    cmpl $0, (%rsi,%rdx,4)
    jle .LlexPalindromicPermutationmid
    decl (%rsi,%rdx,4)
    incq %rbx
    jmp .LlexPalindromicPermutationlp
.LlexPalindromicPermutationfound:
    movl %eax, %r8d
    xorl %ecx, %ecx
.LlexPalindromicPermutationcpa:
    cmpq %rbx, %rcx
    jge .LlexPalindromicPermutationcpb
    movb (%r13,%rcx,1), %al
    leaq hb4(%rip), %rdi
    movb %al, (%rdi,%rcx,1)
    incq %rcx
    jmp .LlexPalindromicPermutationcpa
.LlexPalindromicPermutationcpb:
    movl %r8d, %eax
    addl $97, %eax
    leaq hb4(%rip), %rdi
    movslq %ebx, %rdx
    movb %al, (%rdi,%rdx,1)
    leaq ct4(%rip), %rsi
    movslq %r8d, %rdx
    decl (%rsi,%rdx,4)
    movl %ebx, %r9d
    incl %r9d
    xorl %ecx, %ecx
.LlexPalindromicPermutationchl:
    cmpl $26, %ecx
    jge .LlexPalindromicPermutationchd
    movslq %ecx, %rdx
    movl (%rsi,%rdx,4), %r10d
.LlexPalindromicPermutationfill:
    testl %r10d, %r10d
    jz .LlexPalindromicPermutationchn
    cmpl %r15d, %r9d
    jge .LlexPalindromicPermutationchn
    movl %ecx, %r11d
    addl $97, %r11d
    leaq hb4(%rip), %rdi
    movslq %r9d, %rdx
    movb %r11b, (%rdi,%rdx,1)
    incl %r9d
    decl %r10d
    jmp .LlexPalindromicPermutationfill
.LlexPalindromicPermutationchn:
    incl %ecx
    jmp .LlexPalindromicPermutationchl
.LlexPalindromicPermutationchd:
    leaq ct4(%rip), %rsi
    movslq %r8d, %rdx
    incl (%rsi,%rdx,4)
    call buildout
    movl $1, %ebp
    jmp .LlexPalindromicPermutationext
.LlexPalindromicPermutationmid:
    movl mch4(%rip), %eax
    cmpl $-1, %eax
    je .LlexPalindromicPermutationfin
    leaq ct4(%rip), %rsi
    xorl %ecx, %ecx
.LlexPalindromicPermutationzl:
    cmpl $26, %ecx
    jge .LlexPalindromicPermutationzld
    movslq %ecx, %rdx
    cmpl $0, (%rsi,%rdx,4)
    jne .LlexPalindromicPermutationfin
    incl %ecx
    jmp .LlexPalindromicPermutationzl
.LlexPalindromicPermutationzld:
    movq %r15, %rdx
    movzbl (%r13,%rdx,1), %eax
    movl mch4(%rip), %ecx
    addl $97, %ecx
    cmpl %eax, %ecx
    jle .LlexPalindromicPermutationfin
    xorl %ecx, %ecx
.LlexPalindromicPermutationhcp:
    cmpq %r15, %rcx
    jge .LlexPalindromicPermutationhcpd
    movb (%r13,%rcx,1), %al
    leaq hb4(%rip), %rdi
    movb %al, (%rdi,%rcx,1)
    incq %rcx
    jmp .LlexPalindromicPermutationhcp
.LlexPalindromicPermutationhcpd:
    call buildout
    movl $1, %ebp
.LlexPalindromicPermutationfin:
    testl %ebp, %ebp
    jz .LlexPalindromicPermutationempty
    leaq ob4(%rip), %rax
    jmp .LlexPalindromicPermutationret
.LlexPalindromicPermutationempty:
    leaq ob4(%rip), %rdi
    movb $0, (%rdi)
    leaq ob4(%rip), %rax
.LlexPalindromicPermutationret:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

