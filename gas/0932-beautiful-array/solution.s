# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 932. Beautiful Array
    # int* beautifulArray(int n, int* returnSize)
    #
    # 递归结构：beautiful(n) = 2*beautiful(ceil(n/2))-1 拼接 2*beautiful(floor(n/2))。
    # 这里改为对每个位置反推它在各层走的是奇数支还是偶数支，再从内向外套变换。
    .equ MAXN, 1000
    .bss
    .balign 4
arr:
    .zero 1000 * 4
brs:
    .zero 64 * 4
    .text
    .globl beautifulArray
beautifulArray:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movl %edi, %r12d  # n
    movq %rsi, %r13  # returnSize
    leaq arr(%rip), %r14
    xorl %ebp, %ebp  # 位置 i
.LbeautifulArrayouter:
    cmpl %r12d, %ebp
    jge .LbeautifulArraydone
    # 记录每层走的支路：0=奇数支，1=偶数支
    movl %ebp, %eax  # 当前层内位置
    movl %r12d, %ecx  # 当前层规模
    xorl %r15d, %r15d  # 层数
.LbeautifulArraysplit:
    cmpl $1, %ecx
    jle .LbeautifulArrayapply
    movl %ecx, %edx
    incl %edx
    shrl $1, %edx  # h = ceil(n/2)
    cmpl %edx, %eax
    jge .LbeautifulArrayeven
    leaq brs(%rip), %r8
    movslq %r15d, %r9
    movl $0, (%r8,%r9,4)
    movl %edx, %ecx
    jmp .LbeautifulArraysdone
.LbeautifulArrayeven:
    leaq brs(%rip), %r8
    movslq %r15d, %r9
    movl $1, (%r8,%r9,4)
    subl %edx, %eax
    movl %ecx, %ecx
    subl %edx, %ecx
.LbeautifulArraysdone:
    incl %r15d
    jmp .LbeautifulArraysplit
.LbeautifulArrayapply:
    movl $1, %eax  # 值
    movl %r15d, %ecx
    decl %ecx  # 从最内层开始
.LbeautifulArrayap:
    testl %ecx, %ecx
    js .LbeautifulArrayapd
    leaq brs(%rip), %r8
    movslq %ecx, %r9
    movl (%r8,%r9,4), %edx
    addl %eax, %eax
    testl %edx, %edx
    jnz .LbeautifulArrayapn
    decl %eax
.LbeautifulArrayapn:
    decl %ecx
    jmp .LbeautifulArrayap
.LbeautifulArrayapd:
    movslq %ebp, %rcx
    movl %eax, (%r14,%rcx,4)
    incl %ebp
    jmp .LbeautifulArrayouter
.LbeautifulArraydone:
    movl %r12d, (%r13)
    movq %r14, %rax
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

