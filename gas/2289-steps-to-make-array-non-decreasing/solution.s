# LeetCode 2289. Steps to Make Array Non-decreasing
# int totalSteps(int *nums, int numsSize)
# 单调栈 + DP。从左到右扫描，栈中保留尚未被删除的下标且对应值严格递减。
# 当前元素会吸收所有不大于它的栈顶元素。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize

    .text
    .globl  totalSteps
    .type   totalSteps, @function
totalSteps:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %r12
    movl    %esi, %r13d
    leaq    ts_stack(%rip), %r14
    leaq    ts_dp(%rip), %r11
    xorl    %ebp, %ebp              # stack top
    xorl    %r15d, %r15d            # answer
    xorl    %ebx, %ebx              # i

.Ltst_loop:
    cmpl    %r13d, %ebx
    jge     .Ltst_done
    xorl    %r8d, %r8d              # cur = 0

.Ltst_while:
    testl   %ebp, %ebp
    jz      .Ltst_stack_empty
    movl    %ebp, %ecx
    decl    %ecx
    movl    (%r14,%rcx,4), %edx     # j = stack top
    movl    (%r12,%rdx,4), %eax
    cmpl    (%r12,%rbx,4), %eax
    jg      .Ltst_stack_nonempty    # 栈顶更大，停止弹出

    decl    %ebp
    movl    (%r11,%rdx,4), %eax
    cmpl    %r8d, %eax
    jle     .Ltst_while
    movl    %eax, %r8d
    jmp     .Ltst_while

.Ltst_stack_empty:
    movl    $0, (%r11,%rbx,4)
    jmp     .Ltst_track
.Ltst_stack_nonempty:
    leal    1(%r8), %eax
    movl    %eax, (%r11,%rbx,4)

.Ltst_track:
    movl    (%r11,%rbx,4), %eax
    cmpl    %r15d, %eax
    jle     .Ltst_push
    movl    %eax, %r15d
.Ltst_push:
    movl    %ebx, (%r14,%rbp,4)
    incl    %ebp
    incl    %ebx
    jmp     .Ltst_loop

.Ltst_done:
    movl    %r15d, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   totalSteps, .-totalSteps

    .bss
    .align  4
ts_stack:
    .zero   400020
ts_dp:
    .zero   400020

    .section .note.GNU-stack,"",@progbits