# LeetCode 3115. Maximum Prime Difference
# int maximumPrimeDifference(int *nums, int numsSize)
# 找到第一个和最后一个素数所在下标，二者之差即最大距离。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  maximumPrimeDifference
    .type   maximumPrimeDifference, @function
maximumPrimeDifference:
    xorl    %ecx, %ecx              # i = 0
    movl    $-1, %r8d               # first = -1
.Lmpd_find_first:
    cmpl    %esi, %ecx
    jge     .Lmpd_first_done
    movl    (%rdi,%rcx,4), %eax
    call    .Lprime_check
    testl   %eax, %eax
    jnz     .Lmpd_got_first
    incl    %ecx
    jmp     .Lmpd_find_first
.Lmpd_got_first:
    movl    %ecx, %r8d
.Lmpd_first_done:
    movl    %r8d, %r9d              # last = first
    movl    %esi, %ecx
    decl    %ecx                    # i = numsSize - 1
.Lmpd_find_last:
    cmpl    %r8d, %ecx
    jle     .Lmpd_done
    movl    (%rdi,%rcx,4), %eax
    call    .Lprime_check
    testl   %eax, %eax
    jnz     .Lmpd_got_last
    decl    %ecx
    jmp     .Lmpd_find_last
.Lmpd_got_last:
    movl    %ecx, %r9d
.Lmpd_done:
    movl    %r9d, %eax
    subl    %r8d, %eax
    ret
    .size   maximumPrimeDifference, .-maximumPrimeDifference

# eax 输入一个整数，返回 eax = 1 表示素数、0 表示非素数；破坏 edx、r10、r11
.Lprime_check:
    movl    %eax, %r11d             # 保存 n
    cmpl    $2, %eax
    jl      .Lpc_no
    je      .Lpc_yes
    testl   $1, %eax
    jz      .Lpc_no
    movl    $3, %r10d               # 从 3 开始试除
.Lpc_loop:
    movl    %r10d, %eax
    imull   %r10d, %eax
    cmpl    %r11d, %eax             # d*d > n ?
    jg      .Lpc_yes
    movl    %r11d, %eax
    xorl    %edx, %edx
    divl    %r10d
    testl   %edx, %edx
    jz      .Lpc_no
    addl    $2, %r10d
    jmp     .Lpc_loop
.Lpc_yes:
    movl    $1, %eax
    ret
.Lpc_no:
    xorl    %eax, %eax
    ret

    .section .note.GNU-stack,"",@progbits