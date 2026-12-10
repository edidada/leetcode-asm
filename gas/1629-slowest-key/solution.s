# LeetCode 1629. Slowest Key
# char slowestKey(int *releaseTimes, int releaseTimesSize, char *keysPressed)
# 计算每次按键的持续时间，维护最大持续时间；时间相同时取字典序更大的键。
#
# System V AMD64 ABI: rdi = releaseTimes, esi = size, rdx = keysPressed

    .text
    .globl  slowestKey
    .type   slowestKey, @function
slowestKey:
    movl    $-1, %r11d              # max duration
    xorl    %r8d, %r8d              # previous release time
    xorl    %ecx, %ecx              # i = 0
    xorl    %r10d, %r10d            # best key

.Lsk_loop:
    cmpl    %esi, %ecx
    jge     .Lsk_done
    movl    (%rdi,%rcx,4), %eax     # current release time
    movl    %eax, %r9d
    subl    %r8d, %r9d              # duration
    movl    %eax, %r8d
    movzbl  (%rdx,%rcx), %eax       # current key
    cmpl    %r11d, %r9d
    jg      .Lsk_update
    jl      .Lsk_next
    cmpl    %r10d, %eax
    jle     .Lsk_next

.Lsk_update:
    movl    %r9d, %r11d
    movl    %eax, %r10d

.Lsk_next:
    incl    %ecx
    jmp     .Lsk_loop

.Lsk_done:
    movl    %r10d, %eax
    ret
    .size   slowestKey, .-slowestKey

    .section .note.GNU-stack,"",@progbits