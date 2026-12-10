# LeetCode 239. Sliding Window Maximum
# int *slidingWindowMaximum(int *nums, int n, int k, int *returnSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums, esi = n, edx = k, rcx = returnSize
# 单调递减队列：队首始终是当前窗口最大值

    .text
    .globl  slidingWindowMaximum
    .type   slidingWindowMaximum, @function
slidingWindowMaximum:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    movq    %rcx, %r12              # returnSize
    leaq    sw_deque(%rip), %r8
    leaq    sw_res(%rip), %r11
    xorl    %r9d, %r9d              # 队首
    xorl    %r10d, %r10d            # 队尾
    xorl    %ebx, %ebx              # i
    xorl    %ebp, %ebp              # 结果个数
.Lsw_loop:
    cmpl    %esi, %ebx
    jge     .Lsw_done
    movl    (%rdi,%rbx,4), %eax
.Lsw_pop_back:
    cmpl    %r9d, %r10d
    jle     .Lsw_pop_front
    movl    -4(%r8,%r10,4), %ecx
    cmpl    %eax, (%rdi,%rcx,4)
    jge     .Lsw_pop_front          # 队尾元素更大，停止弹出
    decl    %r10d
    jmp     .Lsw_pop_back
.Lsw_pop_front:
    movl    %ebx, %ecx
    subl    %edx, %ecx              # 窗口左沿 - 1
    cmpl    %r10d, %r9d
    jge     .Lsw_push
    movl    (%r8,%r9,4), %r13d
    cmpl    %ecx, %r13d
    jg      .Lsw_push               # 队首仍在窗口内
    incl    %r9d
    jmp     .Lsw_pop_front
.Lsw_push:
    movl    %ebx, (%r8,%r10,4)
    incl    %r10d
    movl    %ebx, %ecx
    incl    %ecx
    cmpl    %edx, %ecx
    jl      .Lsw_next               # 窗口还没填满
    movl    (%r8,%r9,4), %ecx
    movl    (%rdi,%rcx,4), %ecx
    movl    %ecx, (%r11,%rbp,4)
    incl    %ebp
.Lsw_next:
    incl    %ebx
    jmp     .Lsw_loop
.Lsw_done:
    movl    %ebp, (%r12)
    leaq    sw_res(%rip), %rax
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   slidingWindowMaximum, .-slidingWindowMaximum

    .bss
    .align  8
sw_deque:
    .zero   400008
sw_res:
    .zero   400004

    .section .note.GNU-stack,"",@progbits