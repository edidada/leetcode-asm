# LeetCode 3029. Minimum Time to Revert Word to Initial State I
# int minimumTimeToInitialState(char *word, int k)
# 每秒移除前 k 个字符并追加任意 k 个字符。若 t*k >= n 一定可以复原；
# 否则检查剩余后缀 word[t*k..] 是否等于 word 的相同长度前缀。
#
# System V AMD64 ABI: rdi = word, esi = k, 返回值 eax

    .text
    .globl  minimumTimeToInitialState
    .type   minimumTimeToInitialState, @function
minimumTimeToInitialState:
    xorl    %ecx, %ecx
.Lmt_len:
    cmpb    $0, (%rdi,%rcx)
    je      .Lmt_len_done
    incl    %ecx
    jmp     .Lmt_len
.Lmt_len_done:
    movl    $1, %r8d                # t

.Lmt_try:
    movl    %r8d, %eax
    imull   %esi, %eax              # offset = t * k
    cmpl    %ecx, %eax
    jge     .Lmt_found
    movl    %ecx, %r9d
    subl    %eax, %r9d              # 需要比较的长度
    xorl    %r10d, %r10d
.Lmt_check:
    cmpl    %r9d, %r10d
    jge     .Lmt_found
    movl    %eax, %r11d
    addl    %r10d, %r11d
    movzbl  (%rdi,%r11), %edx
    cmpb    (%rdi,%r10), %dl
    jne     .Lmt_next_t
    incl    %r10d
    jmp     .Lmt_check

.Lmt_next_t:
    incl    %r8d
    jmp     .Lmt_try
.Lmt_found:
    movl    %r8d, %eax
    ret
    .size   minimumTimeToInitialState, .-minimumTimeToInitialState

    .section .note.GNU-stack,"",@progbits