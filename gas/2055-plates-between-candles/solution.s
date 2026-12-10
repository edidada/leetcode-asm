# LeetCode 2055. Plates Between Candles
# int *platesBetweenCandles(char *s, int **queries, int queriesSize,
#                           int *queriesColSize, int *returnSize)
# 预处理盘子前缀和、每个位置左右最近的蜡烛，然后 O(1) 回答每个查询。
#
# System V AMD64 ABI:
#   rdi = s, rsi = queries, edx = queriesSize, rcx = queriesColSize, r8 = returnSize

    .text
    .globl  platesBetweenCandles
    .type   platesBetweenCandles, @function
platesBetweenCandles:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %rbx              # s
    movq    %rsi, %r12              # queries
    movl    %edx, %r13d             # queriesSize
    movq    %r8, %r14               # returnSize

    xorl    %r15d, %r15d
.Lpc_strlen:
    cmpb    $0, (%rbx,%r15)
    je      .Lpc_len_done
    incl    %r15d
    jmp     .Lpc_strlen
.Lpc_len_done:

    # plates_prefix[i] = s[0..i-1] 中 '*' 的个数
    leaq    plates_prefix(%rip), %r8
    movl    $0, (%r8)
    xorl    %ecx, %ecx
    xorl    %edx, %edx
.Lpc_prefix_loop:
    cmpl    %r15d, %ecx
    jge     .Lpc_prefix_done
    cmpb    $42, (%rbx,%rcx)        # '*'
    jne     .Lpc_prefix_store
    incl    %edx
.Lpc_prefix_store:
    leal    1(%rcx), %eax
    movl    %edx, (%r8,%rax,4)
    incl    %ecx
    jmp     .Lpc_prefix_loop
.Lpc_prefix_done:

    # next_candle[i]：i 及右侧最近的蜡烛下标，不存在时为 len
    leaq    next_candle(%rip), %r9
    movl    %r15d, (%r9,%r15,4)
    movl    %r15d, %ecx
    decl    %ecx
.Lpc_next_loop:
    testl   %ecx, %ecx
    js      .Lpc_next_done
    cmpb    $124, (%rbx,%rcx)       # '|'
    jne     .Lpc_next_copy
    movl    %ecx, (%r9,%rcx,4)
    jmp     .Lpc_next_next
.Lpc_next_copy:
    leal    1(%rcx), %eax
    movl    (%r9,%rax,4), %eax
    movl    %eax, (%r9,%rcx,4)
.Lpc_next_next:
    decl    %ecx
    jmp     .Lpc_next_loop
.Lpc_next_done:

    # prev_candle[i]：i 及左侧最近的蜡烛下标，不存在时为 -1
    leaq    prev_candle(%rip), %r10
    movl    $-1, (%r10)
    xorl    %ecx, %ecx
    movl    $-1, %edx
.Lpc_prev_loop:
    cmpl    %r15d, %ecx
    jge     .Lpc_prev_done
    cmpb    $124, (%rbx,%rcx)
    jne     .Lpc_prev_store
    movl    %ecx, %edx
.Lpc_prev_store:
    movl    %edx, (%r10,%rcx,4)
    incl    %ecx
    jmp     .Lpc_prev_loop
.Lpc_prev_done:

    leaq    plates_result(%rip), %r11
    xorl    %ecx, %ecx
.Lpc_query_loop:
    cmpl    %r13d, %ecx
    jge     .Lpc_queries_done
    movq    (%r12,%rcx,8), %rax
    movl    (%rax), %edi            # left
    movl    4(%rax), %esi           # right
    movl    (%r9,%rdi,4), %edx      # left candle
    movl    (%r10,%rsi,4), %eax     # right candle
    xorl    %esi, %esi
    cmpl    %eax, %edx
    jge     .Lpc_store
    movl    %edx, %edi
    movl    (%r8,%rax,4), %esi
    movl    %edi, %edx
    incl    %edx
    subl    (%r8,%rdx,4), %esi
.Lpc_store:
    movl    %esi, (%r11,%rcx,4)
    incl    %ecx
    jmp     .Lpc_query_loop
.Lpc_queries_done:
    movl    %r13d, (%r14)
    movq    %r11, %rax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   platesBetweenCandles, .-platesBetweenCandles

    .bss
    .align  4
plates_prefix:
    .zero   400020
next_candle:
    .zero   400020
prev_candle:
    .zero   400020
plates_result:
    .zero   400000

    .section .note.GNU-stack,"",@progbits