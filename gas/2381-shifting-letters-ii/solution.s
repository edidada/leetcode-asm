# LeetCode 2381. Shifting Letters II
# char *shiftingLetters(char *s, int **shifts, int shiftsSize, int *shiftsColSize)
# 用差分数组处理区间位移：对每个 [l, r, dir]，在 diff[l] 加上 +1/-1，
# 在 diff[r + 1] 减去同样的值。最后求前缀和得到每个下标的总位移，
# 对 26 取模后写回字符。
#
# System V AMD64 ABI: rdi = s, rsi = shifts, edx = shiftsSize, rcx = shiftsColSize

    .text
    .globl  shiftingLetters
    .type   shiftingLetters, @function
shiftingLetters:
    pushq   %rbx
    xorl    %r8d, %r8d              # 长度
.Lsl_len:
    cmpb    $0, (%rdi,%r8)
    je      .Lsl_len_done
    incl    %r8d
    jmp     .Lsl_len
.Lsl_len_done:
    leaq    sh_diff(%rip), %r9
    xorl    %ecx, %ecx
.Lsl_zero:
    cmpl    %r8d, %ecx
    jg      .Lsl_zero_done
    movl    $0, (%r9,%rcx,4)
    incl    %ecx
    jmp     .Lsl_zero
.Lsl_zero_done:
    xorl    %ecx, %ecx              # shift index
.Lsl_shifts:
    cmpl    %edx, %ecx
    jge     .Lsl_shifts_done
    movq    (%rsi,%rcx,8), %rax
    movl    (%rax), %r10d           # l
    movl    4(%rax), %r11d          # r
    movl    8(%rax), %eax           # direction
    testl   %eax, %eax
    jz      .Lsl_backward
    movl    $1, %eax
    jmp     .Lsl_apply
.Lsl_backward:
    movl    $-1, %eax
.Lsl_apply:
    addl    %eax, (%r9,%r10,4)
    subl    %eax, 4(%r9,%r11,4)
    incl    %ecx
    jmp     .Lsl_shifts
.Lsl_shifts_done:
    leaq    sh_buf(%rip), %r10
    xorl    %ecx, %ecx              # index
    xorl    %r11d, %r11d            # running shift
    movl    $26, %ebx
.Lsl_prefix:
    cmpl    %r8d, %ecx
    jge     .Lsl_prefix_done
    addl    (%r9,%rcx,4), %r11d
    movsbl  (%rdi,%rcx), %eax
    subl    $97, %eax               # 'a'
    addl    %r11d, %eax
    addl    $130000, %eax           # 保证取模前为正
    xorl    %edx, %edx
    divl    %ebx
    addl    $97, %edx               # 'a'
    movb    %dl, (%r10,%rcx)
    incl    %ecx
    jmp     .Lsl_prefix
.Lsl_prefix_done:
    movb    $0, (%r10,%r8)
    movq    %r10, %rax
    popq    %rbx
    ret
    .size   shiftingLetters, .-shiftingLetters

    .bss
    .align  4
sh_diff:
    .zero   400008
sh_buf:
    .zero   100002

    .section .note.GNU-stack,"",@progbits