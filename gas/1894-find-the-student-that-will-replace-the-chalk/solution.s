# LeetCode 1894. Find the Student that Will Replace the Chalk
# int chalkReplacer(int *chalk, int chalkSize, int k)
# 先求一整轮消耗的总粉笔数，k 对总和对取模（64 位），再从第一个学生开始
# 依次扣减，第一个剩余粉笔不足的学生就是答案。
#
# System V AMD64 ABI: rdi = chalk, esi = chalkSize, edx = k, 返回值 eax

    .text
    .globl  chalkReplacer
    .type   chalkReplacer, @function
chalkReplacer:
    pushq   %rbx
    pushq   %r12
    pushq   %r13

    movq    %rdi, %r12
    movl    %esi, %r13d
    movl    %edx, %ebx              # k

    xorl    %r8d, %r8d              # 总消耗
    xorl    %ecx, %ecx
.Lcr_sum:
    cmpl    %r13d, %ecx
    jge     .Lcr_mod
    movl    (%r12,%rcx,4), %eax
    addq    %rax, %r8
    incl    %ecx
    jmp     .Lcr_sum

.Lcr_mod:
    movl    %ebx, %eax
    xorl    %edx, %edx
    divq    %r8
    movq    %rdx, %rbx              # k %= total

    xorl    %ecx, %ecx
.Lcr_loop:
    movl    (%r12,%rcx,4), %eax
    cmpq    %rbx, %rax
    jg      .Lcr_found
    subq    %rax, %rbx
    incl    %ecx
    jmp     .Lcr_loop

.Lcr_found:
    movl    %ecx, %eax
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   chalkReplacer, .-chalkReplacer

    .section .note.GNU-stack,"",@progbits