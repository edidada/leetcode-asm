# LeetCode 3016. Minimum Number of Pushes to Type Word II
# int minimumPushes(char *word)
# 统计每个字母出现次数，按次数从大到小排序，前 8 个每个按键代价 1，
# 之后每 8 个代价加 1。
#
# System V AMD64 ABI: rdi = word, 返回值 eax

    .text
    .globl  minimumPushes
    .type   minimumPushes, @function
minimumPushes:
    movq    %rdi, %r9               # 保存 word
    leaq    mp_freq(%rip), %rdi
    xorl    %eax, %eax
    movl    $26, %ecx
    cld
    rep stosl                       # 清零频率表

    leaq    mp_freq(%rip), %rdi
    xorl    %ecx, %ecx
.Lmp2_count:
    movzbl  (%r9,%rcx), %eax
    testl   %eax, %eax
    jz      .Lmp2_sort
    subl    $97, %eax               # 'a'
    incl    (%rdi,%rax,4)
    incl    %ecx
    jmp     .Lmp2_count

.Lmp2_sort:
    xorl    %ecx, %ecx              # i
.Lmp2_outer:
    cmpl    $26, %ecx
    jge     .Lmp2_sum
    movl    %ecx, %edx              # 最大值的下标
    leal    1(%rcx), %eax           # j
.Lmp2_inner:
    cmpl    $26, %eax
    jge     .Lmp2_swap
    movl    (%rdi,%rax,4), %r8d
    movl    (%rdi,%rdx,4), %r9d
    cmpl    %r9d, %r8d
    jle     .Lmp2_skip
    movl    %eax, %edx
.Lmp2_skip:
    incl    %eax
    jmp     .Lmp2_inner
.Lmp2_swap:
    movl    (%rdi,%rcx,4), %r8d
    movl    (%rdi,%rdx,4), %r9d
    movl    %r9d, (%rdi,%rcx,4)
    movl    %r8d, (%rdi,%rdx,4)
    incl    %ecx
    jmp     .Lmp2_outer

.Lmp2_sum:
    xorl    %eax, %eax              # 答案
    xorl    %ecx, %ecx
.Lmp2_sum_loop:
    cmpl    $26, %ecx
    jge     .Lmp2_done
    movl    (%rdi,%rcx,4), %edx
    movl    %ecx, %r8d
    shrl    $3, %r8d
    incl    %r8d                    # 代价 = i / 8 + 1
    imull   %r8d, %edx
    addl    %edx, %eax
    incl    %ecx
    jmp     .Lmp2_sum_loop
.Lmp2_done:
    ret
    .size   minimumPushes, .-minimumPushes

    .bss
    .align  4
mp_freq:
    .zero   104

    .section .note.GNU-stack,"",@progbits