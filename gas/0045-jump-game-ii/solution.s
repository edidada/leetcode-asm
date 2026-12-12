# LeetCode 45. Jump Game II
# int jump(int *nums, int numsSize)
#
# 贪心按「层」推进：farthest 记录当前层能到达的最远下标，
# 走到本层右端点 curEnd 时层数 +1 并把 curEnd 更新为 farthest。
# 只需扫到倒数第二个元素。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize

    .text
    .globl jump
    .type jump, @function
jump:
    movl    %esi, %eax
    decl    %eax                    # n-1
    xorl    %r8d, %r8d              # jumps
    xorl    %r9d, %r9d              # curEnd
    xorl    %r10d, %r10d            # farthest
    xorl    %ecx, %ecx              # i
.Ljp_loop:
    cmpl    %eax, %ecx
    jge     .Ljp_done
    movl    (%rdi,%rcx,4), %edx
    addl    %ecx, %edx
    cmpl    %r10d, %edx
    jle     .Ljp_no_update
    movl    %edx, %r10d
.Ljp_no_update:
    cmpl    %r9d, %ecx
    jne     .Ljp_next
    incl    %r8d
    movl    %r10d, %r9d
.Ljp_next:
    incl    %ecx
    jmp     .Ljp_loop
.Ljp_done:
    movl    %r8d, %eax
    ret
    .size jump, .-jump

    .section .note.GNU-stack,"",@progbits
