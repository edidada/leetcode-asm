# LeetCode 942. DI String Match
# int *diStringMatch(char *s, int *returnSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = s, rsi = returnSize
# 维护可用的最小值与最大值：遇到 'I' 取最小值，遇到 'D' 取最大值

    .text
    .globl  diStringMatch
    .type   diStringMatch, @function
diStringMatch:
    leaq    dim_res(%rip), %r8
    movq    %rsi, %r9
    xorl    %eax, %eax
.Ldim_slen:
    cmpb    $0, (%rdi,%rax)
    je      .Ldim_got
    incl    %eax
    jmp     .Ldim_slen
.Ldim_got:
    movl    %eax, %edx
    incl    %edx
    movl    %edx, (%r9)             # *returnSize = n + 1
    movl    %eax, %esi              # n
    movl    %eax, %r11d             # 当前可用最大值
    xorl    %ecx, %ecx
    xorl    %r10d, %r10d            # 当前可用最小值
.Ldim_loop:
    cmpl    %esi, %ecx
    jge     .Ldim_tail
    movb    (%rdi,%rcx), %al
    cmpb    $73, %al                # 'I'
    jne     .Ldim_put_max
    movl    %r10d, (%r8,%rcx,4)
    incl    %r10d
    jmp     .Ldim_next
.Ldim_put_max:
    movl    %r11d, (%r8,%rcx,4)
    decl    %r11d
.Ldim_next:
    incl    %ecx
    jmp     .Ldim_loop
.Ldim_tail:
    movl    %r10d, (%r8,%rcx,4)     # 剩下最后一个数字
    movq    %r8, %rax
    ret
    .size   diStringMatch, .-diStringMatch

    .bss
    .align  4
dim_res:
    .zero   40004

    .section .note.GNU-stack,"",@progbits