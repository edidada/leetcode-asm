# LeetCode 1404. Number of Steps to Reduce a Number in Binary Representation to One
# int numSteps(char *s)
# 从最低位向最高位模拟，用 carry 表示来自低位的进位。
# 当前位为奇数时需要先加一再除以二（两步），为偶数时直接除以二（一步）。
# 最高位处理完后，如果仍有进位，还需要额外一步。
#
# System V AMD64 ABI: rdi = s, 返回值 eax

    .text
    .globl  numSteps
    .type   numSteps, @function
numSteps:
    xorl    %ecx, %ecx
.Lns_len:
    cmpb    $0, (%rdi,%rcx)
    je      .Lns_start
    incl    %ecx
    jmp     .Lns_len

.Lns_start:
    cmpl    $1, %ecx
    jle     .Lns_zero
    decl    %ecx                    # 从最低位开始的下标
    xorl    %eax, %eax              # 步数
    xorl    %edx, %edx              # 进位

.Lns_loop:
    testl   %ecx, %ecx
    jz      .Lns_finish
    movzbl  (%rdi,%rcx), %r8d
    subl    $48, %r8d
    addl    %edx, %r8d

    cmpl    $1, %r8d
    je      .Lns_odd

    incl    %eax                    # 偶数：直接除以 2
    jmp     .Lns_next
.Lns_odd:
    addl    $2, %eax                # 奇数：加一后再除以 2
    movl    $1, %edx
.Lns_next:
    decl    %ecx
    jmp     .Lns_loop

.Lns_finish:
    addl    %edx, %eax
    ret

.Lns_zero:
    xorl    %eax, %eax
    ret
    .size   numSteps, .-numSteps

    .section .note.GNU-stack,"",@progbits