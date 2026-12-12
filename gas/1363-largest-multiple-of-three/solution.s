# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1363. Largest Multiple of Three
    # char* largestMultipleOfThree(int* digits, int digitsSize)
    #
    # 统计 0-9 出现次数与数字和；按余数删掉最少的数字，再从 9 到 0 降序拼接。
    .bss
    .balign 16
cnt63:
    .zero 10 * 4
buf63:
    .zero 10005 * 1
out63:
    .zero 10005 * 1
    .text
    .globl largestMultipleOfThree
largestMultipleOfThree:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $40, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    leaq cnt63(%rip), %rdi
    xorl %eax, %eax
    movl $10, %ecx
    rep stosl
    xorl %r13d, %r13d  # sum
    xorl %r14d, %r14d
.LlargestMultipleOfThreecn:
    cmpl %r12d, %r14d
    jge .LlargestMultipleOfThreecnd
    movslq (%rbx,%r14,4), %rax
    leaq cnt63(%rip), %rsi
    incl (%rsi,%rax,4)
    addl %eax, %r13d
    incl %r14d
    jmp .LlargestMultipleOfThreecn
.LlargestMultipleOfThreecnd:
    movl %r13d, %eax
    xorl %edx, %edx
    movl $3, %ecx
    divl %ecx
    testl %edx, %edx
    jz .LlargestMultipleOfThreebuild
    movl %edx, %r15d  # 余数 r
    # 先尝试删一个余数为 r 的数字（按 r, r+3, r+6 从小到大找最小的）
    movl %r15d, %r8d
.LlargestMultipleOfThreef1:
    cmpl $9, %r8d
    jg .LlargestMultipleOfThreef1d
    leaq cnt63(%rip), %rsi
    cmpl $0, (%rsi,%r8,4)
    jg .LlargestMultipleOfThreetake1
    addl $3, %r8d
    jmp .LlargestMultipleOfThreef1
.LlargestMultipleOfThreetake1:
    decl (%rsi,%r8,4)
    jmp .LlargestMultipleOfThreebuild
.LlargestMultipleOfThreef1d:
    # 否则删两个余数为 3-r 的数字
    movl $3, %r9d
    subl %r15d, %r9d
    movl $2, %r10d
.LlargestMultipleOfThreeff:
    cmpl $0, %r10d
    jle .LlargestMultipleOfThreebuild
    movl $3, %r9d
    subl %r15d, %r9d
.LlargestMultipleOfThreeffi:
    cmpl $9, %r9d
    jg .LlargestMultipleOfThreebuild
    leaq cnt63(%rip), %rsi
    cmpl $0, (%rsi,%r9,4)
    jle .LlargestMultipleOfThreeffn
    decl (%rsi,%r9,4)
    decl %r10d
    jmp .LlargestMultipleOfThreeff
.LlargestMultipleOfThreeffn:
    addl $3, %r9d
    jmp .LlargestMultipleOfThreeffi
.LlargestMultipleOfThreebuild:
    leaq buf63(%rip), %rdi
    xorl %r8d, %r8d  # 长度
    movl $9, %r9d
.LlargestMultipleOfThreebd:
    testl %r9d, %r9d
    js .LlargestMultipleOfThreebdd
    leaq cnt63(%rip), %rsi
    movl (%rsi,%r9,4), %ecx
.LlargestMultipleOfThreebi:
    testl %ecx, %ecx
    jle .LlargestMultipleOfThreebin
    leal 48(%r9), %eax
    movb %al, (%rdi,%r8,1)
    incl %r8d
    decl %ecx
    jmp .LlargestMultipleOfThreebi
.LlargestMultipleOfThreebin:
    decl %r9d
    jmp .LlargestMultipleOfThreebd
.LlargestMultipleOfThreebdd:
    # 去掉前导 0
    xorl %ecx, %ecx
.LlargestMultipleOfThreest:
    cmpl %r8d, %ecx
    jge .LlargestMultipleOfThreestd
    cmpb $48, (%rdi,%rcx,1)
    jne .LlargestMultipleOfThreestd
    incl %ecx
    jmp .LlargestMultipleOfThreest
.LlargestMultipleOfThreestd:
    cmpl %r8d, %ecx
    jl .LlargestMultipleOfThreecopy
    # 全为 0 或空
    cmpl $0, %r8d
    je .LlargestMultipleOfThreeempty
    leaq out63(%rip), %rax
    movb $48, (%rax)
    movb $0, 1(%rax)
    jmp .LlargestMultipleOfThreeret
.LlargestMultipleOfThreeempty:
    leaq out63(%rip), %rax
    movb $0, (%rax)
    jmp .LlargestMultipleOfThreeret
.LlargestMultipleOfThreecopy:
    leaq out63(%rip), %rax
    xorl %edx, %edx
.LlargestMultipleOfThreecp:
    cmpl %r8d, %ecx
    jge .LlargestMultipleOfThreecpd
    movb (%rdi,%rcx,1), %sil
    movb %sil, (%rax,%rdx,1)
    incl %ecx
    incl %edx
    jmp .LlargestMultipleOfThreecp
.LlargestMultipleOfThreecpd:
    movb $0, (%rax,%rdx,1)
.LlargestMultipleOfThreeret:
    addq $40, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

