# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1345. Jump Game IV
    # int minJumps(int* arr, int arrSize)
    #
    # BFS：从 0 出发，可以到 i-1、i+1，或任意值相同的位置。
    # 用开放寻址哈希把相同值串成链表，每个链表只展开一次，保证线性。
    .bss
    .balign 16
hval45:
    .zero 131072 * 4
hhead45:
    .zero 131072 * 4
huse45:
    .zero 131072 * 4
exp45:
    .zero 131072 * 4
gid45:
    .zero 50000 * 4
next45:
    .zero 50000 * 4
dist45:
    .zero 50000 * 4
q45:
    .zero 50000 * 4
    .text
    .globl minJumps
minJumps:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $40, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    cmpl $1, %r12d
    jg .LminJumpsgo
    xorl %eax, %eax
    jmp .LminJumpsret
.LminJumpsgo:
    leaq huse45(%rip), %rdi
    movl $131072, %ecx
    xorl %eax, %eax
    rep stosl
    leaq exp45(%rip), %rdi
    movl $131072, %ecx
    xorl %eax, %eax
    rep stosl
    # 分组：开放寻址哈希
    xorl %r13d, %r13d  # i
.LminJumpsb:
    cmpl %r12d, %r13d
    jge .LminJumpsbd
    movl (%rbx,%r13,4), %r8d  # v
    movl %r8d, %eax
    movl $2654435761, %ecx
    imull %ecx, %eax
    shrl $17, %eax
    andl $131071, %eax
    leaq huse45(%rip), %rdi
    leaq hval45(%rip), %rsi
.LminJumpspb:
    cmpl $0, (%rdi,%rax,4)
    je .LminJumpsnew
    cmpl %r8d, (%rsi,%rax,4)
    je .LminJumpsfound
    incl %eax
    andl $131071, %eax
    jmp .LminJumpspb
.LminJumpsnew:
    movl $1, (%rdi,%rax,4)
    movl %r8d, (%rsi,%rax,4)
    leaq hhead45(%rip), %rdi
    movl $-1, (%rdi,%rax,4)
.LminJumpsfound:
    leaq hhead45(%rip), %rdi
    movl (%rdi,%rax,4), %ecx
    leaq next45(%rip), %rsi
    movl %ecx, (%rsi,%r13,4)
    movl %r13d, (%rdi,%rax,4)
    leaq gid45(%rip), %rsi
    movl %eax, (%rsi,%r13,4)
    incl %r13d
    jmp .LminJumpsb
.LminJumpsbd:
    leaq dist45(%rip), %rdi
    movl $50000, %ecx
    movl $-1, %eax
    rep stosl
    leaq dist45(%rip), %r8
    leaq q45(%rip), %r9
    movl $0, (%r8)
    movl $0, (%r9)
    xorl %r10d, %r10d  # head
    movl $1, %r11d  # tail
    leaq gid45(%rip), %r13
    leaq next45(%rip), %r14
.LminJumpsbfs:
    cmpl %r11d, %r10d
    jge .LminJumpsdone
    movslq (%r9,%r10,4), %rax
    incl %r10d
    movl (%r8,%rax,4), %ecx
    movl %r12d, %edx
    decl %edx
    cmpl %edx, %eax
    je .LminJumpsdone
    # i-1
    movl %eax, %edx
    decl %edx
    js .LminJumpsn1
    movslq %edx, %rdi
    cmpl $-1, (%r8,%rdi,4)
    jne .LminJumpsn1
    leal 1(%ecx), %esi
    movl %esi, (%r8,%rdi,4)
    movl %edx, (%r9,%r11,4)
    incl %r11d
.LminJumpsn1:
    leal 1(%eax), %edx
    cmpl %r12d, %edx
    jge .LminJumpsgrp
    movslq %edx, %rdi
    cmpl $-1, (%r8,%rdi,4)
    jne .LminJumpsgrp
    leal 1(%ecx), %esi
    movl %esi, (%r8,%rdi,4)
    movl %edx, (%r9,%r11,4)
    incl %r11d
.LminJumpsgrp:
    movslq %eax, %rdx
    movl (%r13,%rdx,4), %edi  # 组槽位
    leaq exp45(%rip), %rsi
    cmpl $0, (%rsi,%rdi,4)
    jne .LminJumpsbfs
    movl $1, (%rsi,%rdi,4)
    movslq %edi, %rdi
    leaq hhead45(%rip), %rsi
    movl (%rsi,%rdi,4), %ebx  # p
.LminJumpsgi:
    cmpl $-1, %ebx
    je .LminJumpsbfs
    movslq %ebx, %rdi
    cmpl $-1, (%r8,%rdi,4)
    jne .LminJumpsgin
    leal 1(%ecx), %esi
    movl %esi, (%r8,%rdi,4)
    movl %ebx, (%r9,%r11,4)
    incl %r11d
.LminJumpsgin:
    movl (%r14,%rdi,4), %ebx
    jmp .LminJumpsgi
.LminJumpsdone:
    leaq dist45(%rip), %r8
    movl %r12d, %edx
    decl %edx
    movslq %edx, %rdx
    movl (%r8,%rdx,4), %eax
.LminJumpsret:
    addq $40, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

