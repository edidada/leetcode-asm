# LeetCode 643. Maximum Average Subarray I
# double findMaxAverage(int *nums, int numsSize, int k)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums, esi = numsSize, edx = k
# 定长滑动窗口维护窗口和，最后返回 maxSum / k

    .text
    .globl  findMaxAverage
    .type   findMaxAverage, @function
findMaxAverage:
    movslq  (%rdi), %r8             # 窗口和
    movl    $1, %ecx
.Lfma_acc:
    cmpl    %edx, %ecx
    jge     .Lfma_acc_done
    movslq  (%rdi,%rcx,4), %rax
    addq    %rax, %r8
    incl    %ecx
    jmp     .Lfma_acc
.Lfma_acc_done:
    movq    %r8, %r9                # 最大窗口和
    movl    %edx, %ecx
.Lfma_slide:
    cmpl    %esi, %ecx
    jge     .Lfma_fin
    movslq  (%rdi,%rcx,4), %rax
    movl    %ecx, %r11d
    subl    %edx, %r11d
    movslq  (%rdi,%r11,4), %r10
    subq    %r10, %r8               # 移出左端
    addq    %rax, %r8               # 纳入右端
    cmpq    %r9, %r8
    jle     .Lfma_next
    movq    %r8, %r9
.Lfma_next:
    incl    %ecx
    jmp     .Lfma_slide
.Lfma_fin:
    cvtsi2sdq %r9, %xmm0
    movl    %edx, %eax
    cvtsi2sdl %eax, %xmm1
    divsd   %xmm1, %xmm0
    ret
    .size   findMaxAverage, .-findMaxAverage

    .section .note.GNU-stack,"",@progbits