# LeetCode 4134. K-Step Array Simulation
# int *simulateArray(int *nums, int n, int k, int *returnSize)
#
# 每一轮同时更新：下标 i 若严格大于左邻就 +1，若不大于右邻就 -1，
# 判断都基于上一轮的数组。用两份缓冲区交替读写，最后拷到输出数组。
# 数据规模很小（n, k <= 100），O(n*k) 直接模拟。
#
# System V AMD64 ABI: rdi = nums, esi = n, edx = k, rcx = returnSize
# GAS (AT&T syntax)

    .text
    .globl  simulateArray
    .type   simulateArray, @function
simulateArray:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14

    movl    %esi, %r12d             # n
    movl    %edx, %r13d             # k
    movq    %rcx, %r14              # returnSize

    leaq    buf1(%rip), %r8
    xorl    %eax, %eax
.Las_copy:
    cmpl    %r12d, %eax
    jge     .Las_copy_done
    movslq  %eax, %rcx
    movl    (%rdi,%rcx,4), %edx
    movl    %edx, (%r8,%rcx,4)
    incl    %eax
    jmp     .Las_copy
.Las_copy_done:

    leaq    buf2(%rip), %r9
    xorl    %ebx, %ebx              # 轮次
.Las_step:
    cmpl    %r13d, %ebx
    jge     .Las_step_done
    xorl    %eax, %eax              # i
.Las_each:
    cmpl    %r12d, %eax
    jge     .Las_each_done
    movslq  %eax, %rcx
    movl    (%r8,%rcx,4), %r10d     # v = cur[i]
    xorl    %r11d, %r11d            # delta

    testl   %eax, %eax
    jz      .Las_right
    movl    -4(%r8,%rcx,4), %esi    # cur[i-1]
    cmpl    %esi, %r10d
    jle     .Las_right
    incl    %r11d                   # 严格大于左邻则 +1
.Las_right:
    leal    1(%rax), %esi
    cmpl    %r12d, %esi
    jge     .Las_store
    movslq  %esi, %rsi
    movl    (%r8,%rsi,4), %esi      # cur[i+1]
    cmpl    %esi, %r10d
    jg      .Las_store
    decl    %r11d                   # 不大于右邻则 -1
.Las_store:
    addl    %r11d, %r10d
    movl    %r10d, (%r9,%rcx,4)
    incl    %eax
    jmp     .Las_each
.Las_each_done:
    movq    %r8, %rax
    movq    %r9, %r8
    movq    %rax, %r9
    incl    %ebx
    jmp     .Las_step
.Las_step_done:

    leaq    out(%rip), %r9
    xorl    %eax, %eax
.Las_out:
    cmpl    %r12d, %eax
    jge     .Las_out_done
    movslq  %eax, %rcx
    movl    (%r8,%rcx,4), %edx
    movl    %edx, (%r9,%rcx,4)
    incl    %eax
    jmp     .Las_out
.Las_out_done:
    movl    %r12d, (%r14)
    leaq    out(%rip), %rax

    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret

    .bss
    .align  4
buf1:
    .zero   512
buf2:
    .zero   512
out:
    .zero   512

    .section .note.GNU-stack,"",@progbits
