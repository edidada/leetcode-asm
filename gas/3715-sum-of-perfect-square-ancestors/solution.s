# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3715. Sum of Perfect Square Ancestors
    # long long sumOfAncestors(int n, int** edges, int edgesSize, int* edgesColSize, int* nums, int numsSize)
    #
    .bss
    .balign 4
k5e:
    .zero 100001 * 4
deg5:
    .zero 100005 * 4
sv5:
    .zero 100005 * 4
ps5:
    .zero 100005 * 4
adj5:
    .zero 200005 * 4
it5:
    .zero 100005 * 4
par5:
    .zero 100005 * 4
cnt5:
    .zero 100001 * 4
stk5:
    .zero 100005 * 4
    .text
    # ---- 平方自由核：edi = 值 -> eax = 核（带记忆化） ----
kernf:
    leaq k5e(%rip), %rsi
    movslq %edi, %rax
    movl (%rsi,%rax,4), %ecx
    testl %ecx, %ecx
    jnz .Lkernfhit
    movl %edi, %ecx
    movl $2, %r10d
.Lkernfloop:
    movl %r10d, %eax
    imull %r10d, %eax
    cmpl %ecx, %eax
    jg .Lkernfdone
.Lkernfwh:
    movl %r10d, %eax
    imull %r10d, %eax
    movl %eax, %r11d
    movl %ecx, %eax
    xorl %edx, %edx
    divl %r11d
    testl %edx, %edx
    jnz .Lkernfnext
    movl %eax, %ecx
    jmp .Lkernfwh
.Lkernfnext:
    incl %r10d
    jmp .Lkernfloop
.Lkernfdone:
    leaq k5e(%rip), %rsi
    movslq %edi, %rax
    movl %ecx, (%rsi,%rax,4)
    movl %ecx, %eax
    ret
.Lkernfhit:
    movl %ecx, %eax
    ret
    .globl sumOfAncestors
sumOfAncestors:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $32, %rsp
    movl %edi, %r12d
    movq %rsi, %r13
    movl %edx, (%rsp)
    movq %r8, %r15
    leaq deg5(%rip), %rdi
    movl %r12d, %ecx
    xorl %eax, %eax
    rep stosl
    xorl %ebx, %ebx
.LsumOfAncestorsdl:
    cmpl (%rsp), %ebx
    jge .LsumOfAncestorsdld
    movslq %ebx, %rax
    movq (%r13,%rax,8), %rsi
    leaq deg5(%rip), %rdx
    movl (%rsi), %eax
    movslq %eax, %rax
    incl (%rdx,%rax,4)
    movl 4(%rsi), %eax
    movslq %eax, %rax
    incl (%rdx,%rax,4)
    incl %ebx
    jmp .LsumOfAncestorsdl
.LsumOfAncestorsdld:
    leaq sv5(%rip), %rdi
    leaq deg5(%rip), %rsi
    xorl %ecx, %ecx
    xorl %eax, %eax
.LsumOfAncestorspf:
    cmpl %r12d, %ecx
    jge .LsumOfAncestorspfd
    movl %eax, (%rdi,%rcx,4)
    movslq %ecx, %rdx
    movl (%rsi,%rdx,4), %edx
    addl %edx, %eax
    incl %ecx
    jmp .LsumOfAncestorspf
.LsumOfAncestorspfd:
    movl %eax, (%rdi,%rcx,4)
    leaq ps5(%rip), %rdi
    leaq sv5(%rip), %rsi
    xorl %ecx, %ecx
.LsumOfAncestorscp:
    cmpl %r12d, %ecx
    jg .LsumOfAncestorscpd
    movl (%rsi,%rcx,4), %eax
    movl %eax, (%rdi,%rcx,4)
    incl %ecx
    jmp .LsumOfAncestorscp
.LsumOfAncestorscpd:
    xorl %ebx, %ebx
.LsumOfAncestorsel:
    cmpl (%rsp), %ebx
    jge .LsumOfAncestorseld
    movslq %ebx, %rax
    movq (%r13,%rax,8), %rsi
    movl (%rsi), %r8d
    movl 4(%rsi), %r9d
    leaq ps5(%rip), %rdi
    movslq %r8d, %rdx
    movl (%rdi,%rdx,4), %eax
    leaq adj5(%rip), %rsi
    movslq %eax, %rcx
    movl %r9d, (%rsi,%rcx,4)
    incl %eax
    movl %eax, (%rdi,%rdx,4)
    movslq %r9d, %rdx
    movl (%rdi,%rdx,4), %eax
    movslq %eax, %rcx
    movl %r8d, (%rsi,%rcx,4)
    incl %eax
    movl %eax, (%rdi,%rdx,4)
    incl %ebx
    jmp .LsumOfAncestorsel
.LsumOfAncestorseld:
    leaq it5(%rip), %rdi
    leaq sv5(%rip), %rsi
    xorl %ecx, %ecx
.LsumOfAncestorsil:
    cmpl %r12d, %ecx
    jge .LsumOfAncestorsild
    movl (%rsi,%rcx,4), %eax
    movl %eax, (%rdi,%rcx,4)
    incl %ecx
    jmp .LsumOfAncestorsil
.LsumOfAncestorsild:
    leaq par5(%rip), %rdi
    movl $-1, (%rdi)
    leaq cnt5(%rip), %rdi
    movl $100001, %ecx
    xorl %eax, %eax
    rep stosl
    movl (%r15), %edi
    call kernf
    leaq cnt5(%rip), %rdi
    movslq %eax, %rdx
    movl $1, (%rdi,%rdx,4)
    leaq stk5(%rip), %rdi
    movl $0, (%rdi)
    movl $1, %ebp
    xorq %r14, %r14
.LsumOfAncestorsdfs:
    testl %ebp, %ebp
    jz .LsumOfAncestorsfin
    movl %ebp, %eax
    decl %eax
    movslq %eax, %rax
    leaq stk5(%rip), %rdi
    movl (%rdi,%rax,4), %r8d
    movslq %r8d, %r8
    leaq it5(%rip), %rdi
    movl (%rdi,%r8,4), %eax
    leaq sv5(%rip), %rsi
    movl 4(%rsi,%r8,4), %ecx
    cmpl %ecx, %eax
    jl .LsumOfAncestorschild
    movl (%r15,%r8,4), %edi
    call kernf
    leaq cnt5(%rip), %rdi
    movslq %eax, %rdx
    decl (%rdi,%rdx,4)
    decl %ebp
    jmp .LsumOfAncestorsdfs
.LsumOfAncestorschild:
    leaq it5(%rip), %rdi
    movl (%rdi,%r8,4), %eax
    leaq adj5(%rip), %rsi
    movslq %eax, %rcx
    movl (%rsi,%rcx,4), %r9d
    incl %eax
    movl %eax, (%rdi,%r8,4)
    leaq par5(%rip), %rdi
    movl (%rdi,%r8,4), %ecx
    cmpl %ecx, %r9d
    je .LsumOfAncestorsdfs
    movslq %r9d, %rcx
    movl %r8d, (%rdi,%rcx,4)
    movl (%r15,%rcx,4), %edi
    call kernf
    leaq cnt5(%rip), %rdi
    movslq %eax, %rdx
    movslq (%rdi,%rdx,4), %rax
    addq %rax, %r14
    incl (%rdi,%rdx,4)
    movslq %ebp, %rax
    leaq stk5(%rip), %rdi
    movl %r9d, (%rdi,%rax,4)
    incl %ebp
    jmp .LsumOfAncestorsdfs
.LsumOfAncestorsfin:
    movq %r14, %rax
    addq $32, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

