# LeetCode 1854. Maximum Population Year
# int maximumPopulation(int **logs, int logsSize, int *logsColSize)
# 用差分数组记录每个年份的人口变化，再前缀求和，找人口最多的最早年份。
#
# System V AMD64 ABI: rdi = logs, esi = logsSize, rdx = logsColSize,
#                     返回值 eax

    .text
    .globl  maximumPopulation
    .type   maximumPopulation, @function
maximumPopulation:
    leaq    population_diff(%rip), %r8

    xorl    %eax, %eax
.Lmp_zero:
    cmpl    $102, %eax
    jge     .Lmp_scan
    movl    $0, (%r8,%rax,4)
    incl    %eax
    jmp     .Lmp_zero

.Lmp_scan:
    xorl    %r9d, %r9d              # 日志下标
.Lmp_loop:
    cmpl    %esi, %r9d
    jge     .Lmp_prefix
    movq    (%rdi,%r9,8), %rax
    movl    (%rax), %r10d           # 出生年
    movl    4(%rax), %r11d          # 死亡年（不含）
    subl    $1950, %r10d
    subl    $1950, %r11d
    incl    (%r8,%r10,4)
    decl    (%r8,%r11,4)
    incl    %r9d
    jmp     .Lmp_loop

.Lmp_prefix:
    xorl    %r9d, %r9d              # 当前人口
    xorl    %r10d, %r10d            # 最大人口
    xorl    %r11d, %r11d            # 最大人口对应的年份下标
    xorl    %eax, %eax              # 年份下标
.Lmp_ploop:
    cmpl    $101, %eax              # 1950..2050 共 101 年
    jge     .Lmp_done
    addl    (%r8,%rax,4), %r9d
    cmpl    %r10d, %r9d
    jle     .Lmp_pnext
    movl    %r9d, %r10d
    movl    %eax, %r11d
.Lmp_pnext:
    incl    %eax
    jmp     .Lmp_ploop

.Lmp_done:
    movl    %r11d, %eax
    addl    $1950, %eax
    ret
    .size   maximumPopulation, .-maximumPopulation

    .bss
    .align  4
population_diff:
    .zero   408

    .section .note.GNU-stack,"",@progbits