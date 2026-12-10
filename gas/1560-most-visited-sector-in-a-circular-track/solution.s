# LeetCode 1560. Most Visited Sector in a Circular Track
# int *mostVisited(int n, int *rounds, int roundsSize, int *returnSize)
# 沿环逐段行走并统计每个扇区被访问的次数，最后收集访问次数最多的扇区。
#
# System V AMD64 ABI: edi = n, rsi = rounds, edx = roundsSize, rcx = returnSize

    .text
    .globl  mostVisited
    .type   mostVisited, @function
mostVisited:
    leaq    visit_count(%rip), %r8
    xorl    %r9d, %r9d
.Lmv_zero:
    cmpl    $101, %r9d
    jge     .Lmv_init
    movl    $0, (%r8,%r9,4)
    incl    %r9d
    jmp     .Lmv_zero

.Lmv_init:
    movl    (%rsi), %eax
    movl    $1, (%r8,%rax,4)        # 起点已访问

    xorl    %r9d, %r9d              # 段下标
.Lmv_seg:
    movl    %edx, %eax
    decl    %eax
    cmpl    %eax, %r9d
    jge     .Lmv_find_max
    movl    (%rsi,%r9,4), %r10d
    movl    4(%rsi,%r9,4), %r11d
.Lmv_walk:
    cmpl    %r11d, %r10d
    je      .Lmv_seg_next
    incl    %r10d
    cmpl    %edi, %r10d
    jle     .Lmv_mark
    movl    $1, %r10d
.Lmv_mark:
    incl    (%r8,%r10,4)
    jmp     .Lmv_walk
.Lmv_seg_next:
    incl    %r9d
    jmp     .Lmv_seg

.Lmv_find_max:
    xorl    %eax, %eax              # 最大次数
    movl    $1, %r9d
.Lmv_max_loop:
    cmpl    %edi, %r9d
    jg      .Lmv_collect_setup
    movl    (%r8,%r9,4), %r10d
    cmpl    %eax, %r10d
    jle     .Lmv_max_next
    movl    %r10d, %eax
.Lmv_max_next:
    incl    %r9d
    jmp     .Lmv_max_loop

.Lmv_collect_setup:
    leaq    visit_result(%rip), %r11
    xorl    %r10d, %r10d            # 结果数量
    movl    $1, %r9d
.Lmv_collect:
    cmpl    %edi, %r9d
    jg      .Lmv_done
    cmpl    %eax, (%r8,%r9,4)
    jne     .Lmv_col_next
    movl    %r9d, (%r11,%r10,4)
    incl    %r10d
.Lmv_col_next:
    incl    %r9d
    jmp     .Lmv_collect
.Lmv_done:
    movl    %r10d, (%rcx)
    movq    %r11, %rax
    ret
    .size   mostVisited, .-mostVisited

    .bss
    .align  4
visit_count:
    .zero   404
visit_result:
    .zero   404

    .section .note.GNU-stack,"",@progbits