# LeetCode 42. Trapping Rain Water
# int trap(int *height, int heightSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = height, esi = heightSize, 返回值 eax
# 双指针 + 左右最大高度，每步结算较矮的一侧

    .text
    .globl  trap
    .type   trap, @function
trap:
    xorl    %eax, %eax              # 总水量
    xorl    %r8d, %r8d              # left
    movl    %esi, %r9d
    decl    %r9d                    # right
    xorl    %r10d, %r10d            # left_max
    xorl    %r11d, %r11d            # right_max
.Ltrap_loop:
    cmpl    %r9d, %r8d
    jge     .Ltrap_done
    movl    (%rdi,%r8,4), %edx      # height[left]
    movl    (%rdi,%r9,4), %ecx      # height[right]
    cmpl    %ecx, %edx
    jge     .Ltrap_right
    cmpl    %r10d, %edx
    jle     .Ltrap_lm
    movl    %edx, %r10d
.Ltrap_lm:
    movl    %r10d, %ecx
    subl    %edx, %ecx
    addl    %ecx, %eax              # water += left_max - height[left]
    incl    %r8d
    jmp     .Ltrap_loop
.Ltrap_right:
    cmpl    %r11d, %ecx
    jle     .Ltrap_rm
    movl    %ecx, %r11d
.Ltrap_rm:
    movl    %r11d, %edx
    subl    %ecx, %edx
    addl    %edx, %eax              # water += right_max - height[right]
    decl    %r9d
    jmp     .Ltrap_loop
.Ltrap_done:
    ret
    .size   trap, .-trap

    .section .note.GNU-stack,"",@progbits