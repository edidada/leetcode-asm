# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 981. Time Based Key-Value Store
    # TimeMap* timeMapCreate(); void timeMapSet(TimeMap*, char* key, char* value, int ts);
    # char* timeMapGet(TimeMap*, char* key, int ts); void timeMapFree(TimeMap*);
    #
    # 结构：[0] 条目数，之后每条 24 字节（key 指针 8、value 指针 8、时间戳 4、填充 4）。
    # Set 直接追加；Get 线性扫描同名 key，取时间戳不超过查询值的最大值。
    .equ NENT, 8192
    .equ ESZ, 24
    .section .rodata
empty:
    .byte 0
    .text
    .globl timeMapCreate
    .globl timeMapSet
    .globl timeMapGet
    .globl timeMapFree
timeMapCreate:
    subq $8, %rsp
    movl $196616, %edi
    call malloc@PLT
    movl $0, (%rax)
    addq $8, %rsp
    ret
timeMapSet:
    movl (%rdi), %eax
    cmpl $8192, %eax
    jge .LtimeMapSetdone
    movslq %eax, %r8
    imulq $24, %r8, %r8
    addq %rdi, %r8
    movq %rsi, 8(%r8)
    movq %rdx, 16(%r8)
    movl %ecx, 24(%r8)
    incl %eax
    movl %eax, (%rdi)
.LtimeMapSetdone:
    ret
timeMapGet:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %rbx
    movq %rsi, %rbp
    movl %edx, %r12d
    movl $-1, %r13d
    xorl %r14d, %r14d
    xorl %r15d, %r15d
    movl (%rbx), %r11d
.LtimeMapGetloop:
    cmpl %r11d, %r15d
    jge .LtimeMapGetdone
    movslq %r15d, %rax
    imulq $24, %rax, %rax
    leaq (%rbx,%rax,1), %rdx
    movq 8(%rdx), %rsi
    movq %rbp, %rcx
.LtimeMapGetcmp:
    movb (%rsi), %al
    cmpb (%rcx), %al
    jne .LtimeMapGetnext
    testb %al, %al
    je .LtimeMapGeteq
    incq %rsi
    incq %rcx
    jmp .LtimeMapGetcmp
.LtimeMapGeteq:
    movl 24(%rdx), %eax
    cmpl %r12d, %eax
    jg .LtimeMapGetnext
    cmpl %r13d, %eax
    jle .LtimeMapGetnext
    movl %eax, %r13d
    movq 16(%rdx), %r14
.LtimeMapGetnext:
    incl %r15d
    jmp .LtimeMapGetloop
.LtimeMapGetdone:
    movq %r14, %rax
    cmpl $-1, %r13d
    jne .LtimeMapGetout
    leaq empty(%rip), %rax
.LtimeMapGetout:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
timeMapFree:
    subq $8, %rsp
    call free@PLT
    addq $8, %rsp
    ret
    .section .note.GNU-stack,"",@progbits

