# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3889. Mirror Frequency Distance
    # int mirrorFrequency(char *s)
    # 统计 26 个小写字母与 10 个数字各出现多少次，再对 13 个字母镜像对
    # (a,z)...(m,n) 和 5 个数字镜像对 (0,9)...(4,5) 累加频次差的绝对值。
    #
    # System V AMD64 ABI: rdi = s
    .bss
    .balign 8
mf_freq:
    .zero 36 * 4
    .text
    .globl mirrorFrequency
mirrorFrequency:
    leaq mf_freq(%rip), %r8
    xorl %ecx, %ecx
.LmirrorFrequencyclear:
    cmpl $36, %ecx
    jge .LmirrorFrequencycount
    movl $0, (%r8,%rcx,4)
    incl %ecx
    jmp .LmirrorFrequencyclear
.LmirrorFrequencycount:
    xorl %ecx, %ecx
.LmirrorFrequencywalk:
    movzbl (%rdi,%rcx,1), %eax
    testl %eax, %eax
    jz .LmirrorFrequencysum
    cmpl $48, %eax
    jl .LmirrorFrequencyalpha
    cmpl $57, %eax
    jg .LmirrorFrequencyalpha
    subl $48, %eax
    addl $26, %eax
    jmp .LmirrorFrequencybump
.LmirrorFrequencyalpha:
    subl $97, %eax
.LmirrorFrequencybump:
    movslq %eax, %rdx
    incl (%r8,%rdx,4)
    incl %ecx
    jmp .LmirrorFrequencywalk
.LmirrorFrequencysum:
    xorl %eax, %eax  # 答案
    xorl %ecx, %ecx
.LmirrorFrequencyletters:
    cmpl $13, %ecx
    jge .LmirrorFrequencydigits
    movslq %ecx, %rdx
    movl (%r8,%rdx,4), %r9d
    movl $25, %r10d
    subl %ecx, %r10d
    movslq %r10d, %r10
    movl (%r8,%r10,4), %r11d
    subl %r11d, %r9d
    jns .LmirrorFrequencyladd
    negl %r9d
.LmirrorFrequencyladd:
    addl %r9d, %eax
    incl %ecx
    jmp .LmirrorFrequencyletters
.LmirrorFrequencydigits:
    xorl %ecx, %ecx
.LmirrorFrequencydloop:
    cmpl $5, %ecx
    jge .LmirrorFrequencydone
    leal 26(%rcx), %edx
    movslq %edx, %rdx
    movl (%r8,%rdx,4), %r9d
    movl $9, %r10d
    subl %ecx, %r10d
    addl $26, %r10d
    movslq %r10d, %r10
    movl (%r8,%r10,4), %r11d
    subl %r11d, %r9d
    jns .LmirrorFrequencydadd
    negl %r9d
.LmirrorFrequencydadd:
    addl %r9d, %eax
    incl %ecx
    jmp .LmirrorFrequencydloop
.LmirrorFrequencydone:
    ret
    .section .note.GNU-stack,"",@progbits

