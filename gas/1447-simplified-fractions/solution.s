# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1447. Simplified Fractions
    # char **simplifiedFractions(int n, int *returnSize)
    # 枚举 1 <= num < den <= n，只保留 gcd(num, den) == 1 的组合，拼成 "num/den"。
    #
    # System V AMD64 ABI: edi = n, rsi = returnSize
    .bss
    .balign 8
sf_pool:
    .zero 32000 * 1
sf_ptrs:
    .zero 4000 * 8
    .text
    .globl simplifiedFractions
simplifiedFractions:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movl %edi, %r12d  # n
    movq %rsi, %r13  # returnSize
    leaq sf_pool(%rip), %rbx
    xorl %r14d, %r14d  # 答案个数
    movl $2, %r15d  # den
.LsimplifiedFractionsdenloop:
    cmpl %r12d, %r15d
    jg .LsimplifiedFractionsdone
    movl $1, %ebp  # num
.LsimplifiedFractionsnumloop:
    cmpl %r15d, %ebp
    jge .LsimplifiedFractionsnextden
    # gcd(num, den)
    movl %ebp, %eax
    movl %r15d, %ecx
.LsimplifiedFractionsgcd:
    testl %ecx, %ecx
    jz .LsimplifiedFractionsgcddone
    xorl %edx, %edx
    divl %ecx
    movl %ecx, %eax
    movl %edx, %ecx
    jmp .LsimplifiedFractionsgcd
.LsimplifiedFractionsgcddone:
    cmpl $1, %eax
    jne .LsimplifiedFractionsnextnum
    # 写入 "num/den"
    movq %rbx, %r10  # 记录起点
    movq %rbx, %rdi
    movl %ebp, %eax
    call putnum
    movb $47, (%rdi)
    incq %rdi
    movl %r15d, %eax
    call putnum
    movb $0, (%rdi)
    movq %rdi, %rbx
    incq %rbx
    leaq sf_ptrs(%rip), %rax
    movslq %r14d, %rdx
    movq %r10, (%rax,%rdx,8)
    incl %r14d
.LsimplifiedFractionsnextnum:
    incl %ebp
    jmp .LsimplifiedFractionsnumloop
.LsimplifiedFractionsnextden:
    incl %r15d
    jmp .LsimplifiedFractionsdenloop
.LsimplifiedFractionsdone:
    movl %r14d, (%r13)
    leaq sf_ptrs(%rip), %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    # putnum：eax = 值（<=100），rdi = 目标指针；返回 rdi 前进后的位置
putnum:
    movl $100, %r8d
    xorl %edx, %edx
    divl %r8d  # eax = 百位, edx = 余数
    testl %eax, %eax
    jz .Lputnumnohundred
    addb $48, %al
    movb %al, (%rdi)
    incq %rdi
    movl %edx, %eax
    movl $10, %r8d
    xorl %edx, %edx
    divl %r8d
    addb $48, %al
    movb %al, (%rdi)
    incq %rdi
    movl %edx, %eax
    addb $48, %al
    movb %al, (%rdi)
    incq %rdi
    ret
.Lputnumnohundred:
    movl %edx, %eax
    movl $10, %r8d
    xorl %edx, %edx
    divl %r8d
    testl %eax, %eax
    jz .Lputnumone
    addb $48, %al
    movb %al, (%rdi)
    incq %rdi
    movl %edx, %eax
    addb $48, %al
    movb %al, (%rdi)
    incq %rdi
    ret
.Lputnumone:
    movl %edx, %eax
    addb $48, %al
    movb %al, (%rdi)
    incq %rdi
    ret
    .section .note.GNU-stack,"",@progbits

