# LeetCode 1937. Maximum Number of Points with Cost
# long long maxPoints(int **points, int pointsSize, int *pointsColSize)
# 逐行 DP。对上一行的 dp 值，从左到右和从右到左分别维护
# best = max(best - 1, dp[j])，得到移动到当前列的最大收益（减去列距离），
# 再与本行分数相加。答案为最后一行的最大值。
#
# System V AMD64 ABI: rdi = points, esi = pointsSize, rdx = pointsColSize

    .text
    .globl  maxPoints
    .type   maxPoints, @function
maxPoints:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %rbx              # points
    movl    %esi, %r12d             # rows
    movl    (%rdx), %r13d           # cols

    leaq    prev_row(%rip), %r14
    leaq    cur_row(%rip), %r15

    # prev = 第一行
    movq    (%rbx), %rdi
    xorl    %ecx, %ecx
.Lmp_init:
    cmpl    %r13d, %ecx
    jge     .Lmp_rows
    movslq  (%rdi,%rcx,4), %rax
    movq    %rax, (%r14,%rcx,8)
    incl    %ecx
    jmp     .Lmp_init

.Lmp_rows:
    movl    $1, %ebp
.Lmp_row_loop:
    cmpl    %r12d, %ebp
    jge     .Lmp_answer
    movq    (%rbx,%rbp,8), %rdi

    # 左 -> 右
    movabsq $0xF21F494C589C0000, %r8
    xorl    %ecx, %ecx
.Lmp_left:
    cmpl    %r13d, %ecx
    jge     .Lmp_right_init
    movq    (%r14,%rcx,8), %r9
    cmpq    %r9, %r8
    jge     .Lmp_left_take
    movq    %r9, %r8
.Lmp_left_take:
    movq    %r8, (%r15,%rcx,8)
    decq    %r8
    incl    %ecx
    jmp     .Lmp_left

.Lmp_right_init:
    movabsq $0xF21F494C589C0000, %r8
    leal    -1(%r13), %ecx
.Lmp_right:
    testl   %ecx, %ecx
    js      .Lmp_swap
    movq    (%r14,%rcx,8), %r9
    cmpq    %r9, %r8
    jge     .Lmp_right_take
    movq    %r9, %r8
.Lmp_right_take:
    movq    (%r15,%rcx,8), %r10     # 左侧结果
    movq    %r10, %r11
    cmpq    %r8, %r11
    jge     .Lmp_have_best
    movq    %r8, %r11
.Lmp_have_best:
    movslq  (%rdi,%rcx,4), %rax
    addq    %rax, %r11
    movq    %r11, (%r15,%rcx,8)
    decq    %r8
    decl    %ecx
    jmp     .Lmp_right

.Lmp_swap:
    xchgq   %r14, %r15
    incl    %ebp
    jmp     .Lmp_row_loop

.Lmp_answer:
    movabsq $0xF21F494C589C0000, %rax
    xorl    %ecx, %ecx
.Lmp_max_loop:
    cmpl    %r13d, %ecx
    jge     .Lmp_done
    movq    (%r14,%rcx,8), %r9
    cmpq    %r9, %rax
    jge     .Lmp_max_next
    movq    %r9, %rax
.Lmp_max_next:
    incl    %ecx
    jmp     .Lmp_max_loop

.Lmp_done:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   maxPoints, .-maxPoints

    .bss
    .align  8
prev_row:
    .zero   800000
cur_row:
    .zero   800000

    .section .note.GNU-stack,"",@progbits