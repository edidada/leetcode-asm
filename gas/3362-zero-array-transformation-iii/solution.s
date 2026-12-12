# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3362. Zero Array Transformation III
    # int maxRemoval(int* nums, int numsSize, int** queries, int queriesSize, int* queriesColSize)
    #
    .bss
    .balign 4
ql3:
    .zero 100005 * 4
qr3:
    .zero 100005 * 4
qn3:
    .zero 100005 * 4
qs3:
    .zero 100005 * 4
qo3:
    .zero 100005 * 4
qh3:
    .zero 100005 * 4
qd3:
    .zero 100005 * 4
    .text
    .globl maxRemoval
maxRemoval:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $96, %rsp
    movq %rdi, (%rsp)
    movl %esi, %r12d
    movq %rdx, 8(%rsp)
    movl %ecx, 16(%rsp)
    leaq qr3(%rip), %rax
    movq %rax, 24(%rsp)
    leaq qo3(%rip), %rax
    movq %rax, 32(%rsp)
    leaq qd3(%rip), %rax
    movq %rax, 40(%rsp)
    leaq ql3(%rip), %rbx
    leaq qr3(%rip), %rbp
    xorl %r8d, %r8d
.LmaxRemovalcp:
    cmpl 16(%rsp), %r8d
    jge .LmaxRemovalcpd
    movq 8(%rsp), %rax
    movslq %r8d, %rdx
    movq (%rax,%rdx,8), %rax
    movl (%rax), %edx
    movl 4(%rax), %ecx
    movslq %r8d, %rax
    movl %edx, (%rbx,%rax,4)
    movl %ecx, (%rbp,%rax,4)
    incl %r8d
    jmp .LmaxRemovalcp
.LmaxRemovalcpd:
    leaq qn3(%rip), %rdi
    movl %r12d, %ecx
    incl %ecx
    xorl %eax, %eax
    rep stosl
    xorl %r8d, %r8d
.LmaxRemovalcnt:
    cmpl 16(%rsp), %r8d
    jge .LmaxRemovalcntd
    movslq %r8d, %rax
    movslq (%rbx,%rax,4), %rdx
    leaq qn3(%rip), %rsi
    incl (%rsi,%rdx,4)
    incl %r8d
    jmp .LmaxRemovalcnt
.LmaxRemovalcntd:
    leaq qn3(%rip), %rsi
    leaq qs3(%rip), %rdi
    xorl %ecx, %ecx
    xorl %eax, %eax
.LmaxRemovalpf:
    cmpl %r12d, %ecx
    jg .LmaxRemovalpfd
    movslq %ecx, %rdx
    movl %eax, (%rdi,%rdx,4)
    movl (%rsi,%rdx,4), %edx
    addl %edx, %eax
    incl %ecx
    jmp .LmaxRemovalpf
.LmaxRemovalpfd:
    leaq qo3(%rip), %r10
    xorl %r8d, %r8d
.LmaxRemovalfl:
    cmpl 16(%rsp), %r8d
    jge .LmaxRemovalfld
    movslq %r8d, %rax
    movslq (%rbx,%rax,4), %rdx
    movl (%rdi,%rdx,4), %eax
    movslq %eax, %rcx
    incl (%rdi,%rdx,4)
    movl %r8d, (%r10,%rcx,4)
    incl %r8d
    jmp .LmaxRemovalfl
.LmaxRemovalfld:
    leaq qd3(%rip), %rdi
    movl %r12d, %ecx
    addl $2, %ecx
    xorl %eax, %eax
    rep stosl
    leaq qs3(%rip), %rdi
    leaq qh3(%rip), %rbp
    xorl %r9d, %r9d
    xorl %r13d, %r13d
    xorl %r14d, %r14d
    xorl %r15d, %r15d
.LmaxRemovallp:
    cmpl %r12d, %r15d
    jge .LmaxRemovallpd
    movslq %r15d, %rax
    movl (%rdi,%rax,4), %ecx
    movl (%rsi,%rax,4), %edx
    subl %edx, %ecx
.LmaxRemovalpi:
    movslq %r15d, %rax
    cmpl (%rdi,%rax,4), %ecx
    jge .LmaxRemovalpid
    movslq %ecx, %r8
    movl (%r10,%r8,4), %r8d
    movslq %r8d, %r8
    movq 24(%rsp), %r11
    movl (%r11,%r8,4), %edx
    movslq %r9d, %r8
    movl %edx, (%rbp,%r8,4)
    incl %r9d
    movl %r9d, %r8d
    decl %r8d
.LmaxRemovalsu:
    testl %r8d, %r8d
    jle .LmaxRemovalsud
    movl %r8d, %r10d
    decl %r10d
    shrl $1, %r10d
    movslq %r8d, %r11
    movl (%rbp,%r11,4), %eax
    movslq %r10d, %r11
    cmpl (%rbp,%r11,4), %eax
    jle .LmaxRemovalsud
    movl (%rbp,%r11,4), %edx
    movl %eax, (%rbp,%r11,4)
    movslq %r8d, %r11
    movl %edx, (%rbp,%r11,4)
    movl %r10d, %r8d
    jmp .LmaxRemovalsu
.LmaxRemovalsud:
    leaq qo3(%rip), %r10
    incl %ecx
    jmp .LmaxRemovalpi
.LmaxRemovalpid:
    movslq %r15d, %rax
    movq 40(%rsp), %rdx
    movl (%rdx,%rax,4), %eax
    addl %eax, %r14d
.LmaxRemovalwl:
    movq (%rsp), %rdx
    movslq %r15d, %rax
    movl (%rdx,%rax,4), %eax
    cmpl %eax, %r14d
    jge .LmaxRemovalwn
    testl %r9d, %r9d
    jz .LmaxRemovalbad
    movl (%rbp), %eax
    decl %r9d
    testl %r9d, %r9d
    jle .LmaxRemovalpod
    movslq %r9d, %r8
    movl (%rbp,%r8,4), %edx
    movl %edx, (%rbp)
    xorl %ecx, %ecx
.LmaxRemovalsd:
    leal 1(%rcx,%rcx,1), %r8d
    cmpl %r9d, %r8d
    jge .LmaxRemovalpod
    movl %r8d, %r10d
    incl %r10d
    cmpl %r9d, %r10d
    jge .LmaxRemovalnoc
    movslq %r8d, %r11
    movl (%rbp,%r11,4), %edx
    movslq %r10d, %r11
    cmpl (%rbp,%r11,4), %edx
    jge .LmaxRemovalnoc
    movl %r10d, %r8d
.LmaxRemovalnoc:
    movq %rcx, %r11
    movl (%rbp,%r11,4), %edx
    movslq %r8d, %r11
    movl (%rbp,%r11,4), %r10d
    cmpl %edx, %r10d
    jle .LmaxRemovalpod
    movq %rcx, %r11
    movl %r10d, (%rbp,%r11,4)
    movslq %r8d, %r11
    movl %edx, (%rbp,%r11,4)
    movl %r8d, %ecx
    jmp .LmaxRemovalsd
.LmaxRemovalpod:
    cmpl %r15d, %eax
    jl .LmaxRemovalbad
    incl %r14d
    incl %r13d
    movslq %eax, %rdx
    incq %rdx
    movq 40(%rsp), %r11
    decl (%r11,%rdx,4)
    jmp .LmaxRemovalwl
.LmaxRemovalwn:
    incl %r15d
    jmp .LmaxRemovallp
.LmaxRemovallpd:
    movl 16(%rsp), %eax
    subl %r13d, %eax
    jmp .LmaxRemovalfin
.LmaxRemovalbad:
    movl $-1, %eax
.LmaxRemovalfin:
    addq $96, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

