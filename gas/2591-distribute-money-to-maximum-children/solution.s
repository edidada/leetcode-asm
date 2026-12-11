# LeetCode 2591. Distribute Money to Maximum Children
# int distMoney(int money, int children)
# 先给每个孩子 1 美元，再尽量让更多孩子拿到完整的 8 美元。
# 需要处理两种边界：所有孩子都拿到 8 后还有余钱；
# 以及最后剩下的孩子会拿到 4 美元。
#
# System V AMD64 ABI: edi = money, esi = children, 返回值 eax

    .text
    .globl  distMoney
    .type   distMoney, @function
distMoney:
    cmpl    %esi, %edi
    jl      .Ldm_impossible

    movl    %edi, %eax
    subl    %esi, %eax              # 每人先分 1 美元
    xorl    %edx, %edx
    movl    $7, %ecx
    divl    %ecx                    # eax = 完整 8 美元人数，edx = 余数

    cmpl    %esi, %eax
    jg      .Ldm_all_but_one        # 钱太多，最多只能让 children-1 人拿到 8
    jne     .Ldm_check_four
    testl   %edx, %edx
    jnz     .Ldm_all_but_one        # 所有人都拿 8 后还有余钱，需要让出一人

.Ldm_check_four:
    leal    -1(%rsi), %ecx
    cmpl    %ecx, %eax
    jne     .Ldm_done
    cmpl    $3, %edx
    jne     .Ldm_done
    testl   %eax, %eax
    jz      .Ldm_done               # 没有孩子拿到 8 美元时不影响答案
    decl    %eax                    # 最后一个孩子会拿到 4 美元，让出一个名额
    ret

.Ldm_all_but_one:
    leal    -1(%rsi), %eax
.Ldm_done:
    ret

.Ldm_impossible:
    movl    $-1, %eax
    ret
    .size   distMoney, .-distMoney

    .section .note.GNU-stack,"",@progbits