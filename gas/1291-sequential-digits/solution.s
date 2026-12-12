# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1291. Sequential Digits
    # int* sequentialDigits(int low, int high, int* returnSize)
    #
    # 按位数枚举：长度 L 的数由起始数字 d 唯一确定（数字为 d, d+1, ..., d+L-1），
    # d 的取值范围是 1 .. 10-L。
    .text
    .globl sequentialDigits
sequentialDigits:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $16, %rsp
    movl %edi, %r12d  # low
    movl %esi, %r13d  # high
    movq %rdx, %r14  # returnSize
    movl $256, %edi
    call malloc@PLT
    movq %rax, %r15  # 结果数组（最多 36 个）
    xorl %ebx, %ebx  # 计数
    movl $2, %r8d  # 长度
.LsequentialDigitslen:
    cmpl $10, %r8d
    jge .LsequentialDigitsdone
    movl $1, %r9d  # 起始数字
.LsequentialDigitsst:
    movl $10, %eax
    subl %r8d, %eax  # 最大起始数字
    cmpl %eax, %r9d
    jg .LsequentialDigitslenx
    # 构造数字
    xorl %r10d, %r10d
    xorl %ecx, %ecx
.LsequentialDigitsbd:
    cmpl %r8d, %ecx
    jge .LsequentialDigitschk
    movl %r9d, %eax
    addl %ecx, %eax
    imull $10, %r10d, %r10d
    addl %eax, %r10d
    incl %ecx
    jmp .LsequentialDigitsbd
.LsequentialDigitschk:
    cmpl %r12d, %r10d
    jl .LsequentialDigitsnx
    cmpl %r13d, %r10d
    jg .LsequentialDigitsnx
    movl %r10d, (%r15,%rbx,4)
    incl %ebx
.LsequentialDigitsnx:
    incl %r9d
    jmp .LsequentialDigitsst
.LsequentialDigitslenx:
    incl %r8d
    jmp .LsequentialDigitslen
.LsequentialDigitsdone:
    movl %ebx, (%r14)
    movq %r15, %rax
    addq $16, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

