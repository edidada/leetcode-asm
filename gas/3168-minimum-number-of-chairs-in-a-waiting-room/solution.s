# LeetCode 3168. Minimum Number of Chairs in a Waiting Room
# int minimumChairs(char *s)
# 'E' 使当前人数加一，'L' 使其减一，答案是过程中的最大人数。
#
# System V AMD64 ABI: rdi = s, 返回值 eax

    .text
    .globl  minimumChairs
    .type   minimumChairs, @function
minimumChairs:
    xorl    %eax, %eax              # current occupants
    xorl    %edx, %edx              # maximum
    xorl    %ecx, %ecx

.Lmc_loop:
    movzbl  (%rdi,%rcx), %r8d
    testl   %r8d, %r8d
    je      .Lmc_done
    cmpl    $69, %r8d               # 'E'
    jne     .Lmc_leave
    incl    %eax
    cmpl    %edx, %eax
    jle     .Lmc_next
    movl    %eax, %edx              # maximum = max(maximum, current)
    jmp     .Lmc_next

.Lmc_leave:
    decl    %eax

.Lmc_next:
    incl    %ecx
    jmp     .Lmc_loop

.Lmc_done:
    movl    %edx, %eax
    ret
    .size   minimumChairs, .-minimumChairs

    .section .note.GNU-stack,"",@progbits