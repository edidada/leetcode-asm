# LeetCode 875. Koko Eating Bananas
# int minEatingSpeed(int *piles, int pilesSize, int h)
#
# 二分答案：速度 k 可行 <=> sum(ceil(pile/k)) <= h。
#
# System V AMD64 ABI: rdi = piles, esi = pilesSize, edx = h, 返回值 eax

    .text
    .globl  minEatingSpeed
    .type   minEatingSpeed, @function
minEatingSpeed:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    subq    $8, %rsp

    movq    %rdi, %rbx
    movl    %esi, %r12d
    movl    %edx, %r13d

    # hi = 最大堆
    movl    $1, %r14d
    xorl    %ecx, %ecx
.Lmk_mx:
    cmpl    %r12d, %ecx
    jge     .Lmk_mxd
    movslq  %ecx, %rax
    movl    (%rbx,%rax,4), %eax
    cmpl    %r14d, %eax
    jle     .Lmk_mxn
    movl    %eax, %r14d
.Lmk_mxn:
    incl    %ecx
    jmp     .Lmk_mx
.Lmk_mxd:
    movl    $1, %r8d                # lo
.Lmk_loop:
    cmpl    %r14d, %r8d
    jge     .Lmk_out
    movl    %r8d, %eax
    addl    %r14d, %eax
    sarl    $1, %eax                # mid
    # 统计耗时
    xorq    %r9, %r9
    xorl    %ecx, %ecx
.Lmk_sum:
    cmpl    %r12d, %ecx
    jge     .Lmk_chk
    movslq  %ecx, %rdx
    movl    (%rbx,%rdx,4), %r10d
.Lmk_divi:
    # 重新取 mid
    movl    %r8d, %eax
    addl    %r14d, %eax
    sarl    $1, %eax
    movl    %eax, %r11d
    movl    %r10d, %eax
    xorl    %edx, %edx
    divl    %r11d
    testl   %edx, %edx
    jz      .Lmk_noceil
    incl    %eax
.Lmk_noceil:
    addq    %rax, %r9
    incl    %ecx
    jmp     .Lmk_sum
.Lmk_chk:
    # 重新算 mid
    movl    %r8d, %eax
    addl    %r14d, %eax
    sarl    $1, %eax
    cmpq    %r13, %r9
    jle     .Lmk_ok
    # 太慢，提高下界
    incl    %eax
    movl    %eax, %r8d
    jmp     .Lmk_loop
.Lmk_ok:
    movl    %eax, %r14d
    jmp     .Lmk_loop
.Lmk_out:
    movl    %r8d, %eax
    addq    $8, %rsp
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   minEatingSpeed, .-minEatingSpeed

    .section .note.GNU-stack,"",@progbits