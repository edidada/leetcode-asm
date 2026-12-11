# LeetCode 2515. Shortest Distance to Target String in a Circular Array
# int closetTarget(char **words, int wordsSize, char *target, int startIndex)
# 对每个等于 target 的下标，计算顺时针与逆时针的环形距离，取较小值；
# 所有匹配项中的最小值即为答案，若不存在则返回 -1。
#
# System V AMD64 ABI: rdi = words, esi = wordsSize, rdx = target, ecx = startIndex

    .text
    .globl  closetTarget
    .type   closetTarget, @function
closetTarget:
    movq    %rdi, %r8               # words
    movl    %esi, %r9d              # n
    movq    %rdx, %r10              # target
    movl    %ecx, %r11d             # startIndex
    movl    $0x7fffffff, %esi       # best distance
    xorl    %ecx, %ecx              # index

.Lct_loop:
    cmpl    %r9d, %ecx
    jge     .Lct_done
    movq    (%r8,%rcx,8), %rdi
    movq    %r10, %rax

.Lct_chars:
    movzbl  (%rdi), %edx
    cmpb    (%rax), %dl
    jne     .Lct_next
    testb   %dl, %dl
    jz      .Lct_match
    incq    %rdi
    incq    %rax
    jmp     .Lct_chars

.Lct_match:
    movl    %ecx, %edx
    subl    %r11d, %edx             # 顺时针距离
    jns     .Lct_forward_ok
    addl    %r9d, %edx
.Lct_forward_ok:
    movl    %r11d, %eax
    subl    %ecx, %eax              # 逆时针距离
    jns     .Lct_backward_ok
    addl    %r9d, %eax
.Lct_backward_ok:
    cmpl    %eax, %edx
    jle     .Lct_use_forward
    movl    %eax, %edx
.Lct_use_forward:
    cmpl    %esi, %edx
    jge     .Lct_next
    movl    %edx, %esi

.Lct_next:
    incl    %ecx
    jmp     .Lct_loop

.Lct_done:
    cmpl    $0x7fffffff, %esi
    jne     .Lct_ret
    movl    $-1, %esi
.Lct_ret:
    movl    %esi, %eax
    ret
    .size   closetTarget, .-closetTarget

    .section .note.GNU-stack,"",@progbits