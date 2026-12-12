# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3398. Smallest Substring With Identical Characters I
    # int minLength(char *s, int numOps)
    # 从小到大枚举答案长度 L，对每一段连续相同字符（长度 run）
    # 需要的最少翻转次数是 run / (L + 1)，总次数不超过 numOps 即合法。
    #
    # System V AMD64 ABI: rdi = s, esi = numOps
    .text
    .globl minLength
minLength:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movl %esi, %r13d  # numOps
    xorl %eax, %eax
.LminLengthslen:
    cmpb $0, (%rdi,%rax,1)
    je .LminLengthslen_done
    incl %eax
    jmp .LminLengthslen
.LminLengthslen_done:
    movl %eax, %r12d  # n
    movl $1, %r8d  # L
.LminLengthL:
    cmpl %r12d, %r8d
    jg .LminLengthret_n
    leal 1(%r8), %r14d  # L + 1
    xorl %ebx, %ebx  # 总翻转次数
    xorl %r9d, %r9d  # i
.LminLengthscan:
    cmpl %r12d, %r9d
    jge .LminLengthscan_done
    movb (%rdi,%r9,1), %al
    movl %r9d, %r10d
.LminLengthrun:
    incl %r10d
    cmpl %r12d, %r10d
    jge .LminLengthrun_end
    cmpb (%rdi,%r10,1), %al
    je .LminLengthrun
.LminLengthrun_end:
    movl %r10d, %eax
    subl %r9d, %eax  # run 长度
    xorl %edx, %edx
    divl %r14d
    addl %eax, %ebx
    movl %r10d, %r9d
    jmp .LminLengthscan
.LminLengthscan_done:
    cmpl %r13d, %ebx
    jle .LminLengthfound
    incl %r8d
    jmp .LminLengthL
.LminLengthfound:
    movl %r8d, %eax
    jmp .LminLengthout
.LminLengthret_n:
    movl %r12d, %eax
.LminLengthout:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

