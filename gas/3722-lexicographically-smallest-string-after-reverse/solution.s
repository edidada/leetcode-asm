# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3722. Lexicographically Smallest String After Reverse
    # char* lexSmallest(char* s)
    #
    .bss
bs2:
    .zero 1100 * 1
cs2:
    .zero 1100 * 1
    .text
    # ---- 若 cs2 比 bs2 小则复制过去（长度 r13） ----
takebest:
    leaq cs2(%rip), %rsi
    leaq bs2(%rip), %rdi
    xorl %ecx, %ecx
.Ltakebestcmp:
    cmpq %r13, %rcx
    jge .Ltakebestret
    movb (%rsi,%rcx,1), %al
    movb (%rdi,%rcx,1), %dl
    cmpb %dl, %al
    jb .Ltakebestcopy
    ja .Ltakebestret
    incq %rcx
    jmp .Ltakebestcmp
.Ltakebestcopy:
    xorl %ecx, %ecx
.Ltakebestcp2:
    cmpq %r13, %rcx
    jge .Ltakebestret
    movb (%rsi,%rcx,1), %al
    movb %al, (%rdi,%rcx,1)
    incq %rcx
    jmp .Ltakebestcp2
.Ltakebestret:
    ret
    .globl lexSmallest
lexSmallest:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12
    xorl %eax, %eax
.LlexSmallestsl:
    cmpb $0, (%r12,%rax,1)
    je .LlexSmallestsd
    incq %rax
    jmp .LlexSmallestsl
.LlexSmallestsd:
    movq %rax, %r13
    leaq bs2(%rip), %rdi
    xorl %ecx, %ecx
.LlexSmallestcp0:
    cmpq %r13, %rcx
    jge .LlexSmallestcp0d
    movb (%r12,%rcx,1), %al
    movb %al, (%rdi,%rcx,1)
    incq %rcx
    jmp .LlexSmallestcp0
.LlexSmallestcp0d:
    movb $0, (%rdi,%rcx,1)
    xorq %r14, %r14
.LlexSmallestkl:
    incq %r14
    cmpq %r13, %r14
    jg .LlexSmallestkd
    xorq %rcx, %rcx
.LlexSmallestal:
    cmpq %r14, %rcx
    jge .LlexSmallesta2
    movq %r14, %rax
    decq %rax
    subq %rcx, %rax
    movb (%r12,%rax,1), %dl
    leaq cs2(%rip), %rdi
    movb %dl, (%rdi,%rcx,1)
    incq %rcx
    jmp .LlexSmallestal
.LlexSmallesta2:
    cmpq %r13, %rcx
    jge .LlexSmallesta3
    movb (%r12,%rcx,1), %dl
    leaq cs2(%rip), %rdi
    movb %dl, (%rdi,%rcx,1)
    incq %rcx
    jmp .LlexSmallesta2
.LlexSmallesta3:
    leaq cs2(%rip), %rdi
    movb $0, (%rdi,%r13,1)
    call takebest
    movq %r13, %rax
    subq %r14, %rax
    xorq %rcx, %rcx
.LlexSmallestbl:
    cmpq %rax, %rcx
    jge .LlexSmallestb2
    movb (%r12,%rcx,1), %dl
    leaq cs2(%rip), %rdi
    movb %dl, (%rdi,%rcx,1)
    incq %rcx
    jmp .LlexSmallestbl
.LlexSmallestb2:
    cmpq %r13, %rcx
    jge .LlexSmallestb3
    movq %r13, %rdx
    addq %rax, %rdx
    decq %rdx
    subq %rcx, %rdx
    movb (%r12,%rdx,1), %dl
    leaq cs2(%rip), %rdi
    movb %dl, (%rdi,%rcx,1)
    incq %rcx
    jmp .LlexSmallestb2
.LlexSmallestb3:
    leaq cs2(%rip), %rdi
    movb $0, (%rdi,%r13,1)
    call takebest
    jmp .LlexSmallestkl
.LlexSmallestkd:
    leaq bs2(%rip), %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

