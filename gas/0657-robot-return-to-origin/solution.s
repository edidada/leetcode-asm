# LeetCode 657. Robot Return to Origin
# bool judgeCircle(char *moves)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = moves, 返回值 al
# 水平、垂直位移最终都为 0 即回到原点

    .text
    .globl  judgeCircle
    .type   judgeCircle, @function
judgeCircle:
    xorl    %ecx, %ecx              # x
    xorl    %edx, %edx              # y
.Ljc_loop:
    movb    (%rdi), %al
    testb   %al, %al
    jz      .Ljc_check
    cmpb    $85, %al                # 'U'
    je      .Ljc_up
    cmpb    $68, %al                # 'D'
    je      .Ljc_down
    cmpb    $76, %al                # 'L'
    je      .Ljc_left
    cmpb    $82, %al                # 'R'
    je      .Ljc_right
    jmp     .Ljc_next
.Ljc_up:
    incl    %edx
    jmp     .Ljc_next
.Ljc_down:
    decl    %edx
    jmp     .Ljc_next
.Ljc_left:
    decl    %ecx
    jmp     .Ljc_next
.Ljc_right:
    incl    %ecx
.Ljc_next:
    incq    %rdi
    jmp     .Ljc_loop
.Ljc_check:
    testl   %ecx, %ecx
    jne     .Ljc_false
    testl   %edx, %edx
    sete    %al
    movzbl  %al, %eax
    ret
.Ljc_false:
    xorl    %eax, %eax
    ret
    .size   judgeCircle, .-judgeCircle

    .section .note.GNU-stack,"",@progbits