# LeetCode 796. Rotate String
# bool rotateString(char *s, char *goal)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = s, rsi = goal, 返回值 al
# 长度必须相同，枚举位移并用环形下标逐字符比较

    .text
    .globl  rotateString
    .type   rotateString, @function
rotateString:
    xorl    %eax, %eax
.Lrs3_l1:
    cmpb    $0, (%rdi,%rax)
    je      .Lrs3_l1_done
    incl    %eax
    jmp     .Lrs3_l1
.Lrs3_l1_done:
    movl    %eax, %r8d              # len(s)
    xorl    %eax, %eax
.Lrs3_l2:
    cmpb    $0, (%rsi,%rax)
    je      .Lrs3_l2_done
    incl    %eax
    jmp     .Lrs3_l2
.Lrs3_l2_done:
    cmpl    %r8d, %eax
    jne     .Lrs3_no                # 长度不同
    testl   %r8d, %r8d
    jz      .Lrs3_yes
    xorl    %r9d, %r9d              # 位移量
.Lrs3_outer:
    cmpl    %r8d, %r9d
    jge     .Lrs3_no
    xorl    %r10d, %r10d
.Lrs3_inner:
    cmpl    %r8d, %r10d
    jge     .Lrs3_yes
    movl    %r9d, %r11d
    addl    %r10d, %r11d
    cmpl    %r8d, %r11d
    jl      .Lrs3_idx_ok
    subl    %r8d, %r11d             # 环形下标
.Lrs3_idx_ok:
    movb    (%rdi,%r11), %al
    cmpb    (%rsi,%r10), %al
    jne     .Lrs3_next_shift
    incl    %r10d
    jmp     .Lrs3_inner
.Lrs3_next_shift:
    incl    %r9d
    jmp     .Lrs3_outer
.Lrs3_yes:
    movl    $1, %eax
    ret
.Lrs3_no:
    xorl    %eax, %eax
    ret
    .size   rotateString, .-rotateString

    .section .note.GNU-stack,"",@progbits
