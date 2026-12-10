# LeetCode 1753. Maximum Score From Removing Stones
# int maximumScore(int a, int b, int c)
# 每轮从最大的两堆各取一个石子，直到不足两堆非空。
# 先把三堆排序为 a 不大于 b 不大于 c，再从 b、c 中各取一个。
#
# System V AMD64 ABI: edi = a, esi = b, edx = c, 返回值 eax

    .text
    .globl  maximumScore
    .type   maximumScore, @function
maximumScore:
    xorl    %r8d, %r8d              # score

.Lms_loop:
    # 排序 edi 不大于 esi 不大于 edx
    cmpl    %esi, %edi
    jle     .Lms_s1
    xchgl   %esi, %edi
.Lms_s1:
    cmpl    %edx, %esi
    jle     .Lms_s2
    xchgl   %edx, %esi
.Lms_s2:
    cmpl    %esi, %edi
    jle     .Lms_check
    xchgl   %esi, %edi
.Lms_check:
    testl   %esi, %esi
    jz      .Lms_done
    decl    %esi
    decl    %edx
    incl    %r8d
    jmp     .Lms_loop

.Lms_done:
    movl    %r8d, %eax
    ret
    .size   maximumScore, .-maximumScore

    .section .note.GNU-stack,"",@progbits