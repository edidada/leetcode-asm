# LeetCode 3014. Minimum Number of Pushes to Type Word I
# int minimumPushes(char *word)
# 8 个按键，每个按键上第 1 个字母需 1 次按键，第 2 个需 2 次，依此类推。
# 统计每个字母出现次数并降序排序，把出现最多的字母放在最便宜的位置。
#
# System V AMD64 ABI: rdi = word, 返回值 eax

    .text
    .globl  minimumPushes
    .type   minimumPushes, @function
minimumPushes:
    leaq    pushes_freq(%rip), %r8

    xorl    %eax, %eax
.Lmp_zero:
    cmpl    $26, %eax
    jge     .Lmp_count
    movl    $0, (%r8,%rax,4)
    incl    %eax
    jmp     .Lmp_zero

.Lmp_count:
    xorl    %ecx, %ecx              # 字符串下标
.Lmp_count_loop:
    movzbl  (%rdi,%rcx), %eax
    testb   %al, %al
    jz      .Lmp_sort_init
    subl    $97, %eax               # 'a'
    incl    (%r8,%rax,4)
    incl    %ecx
    jmp     .Lmp_count_loop

.Lmp_sort_init:
    # 选择排序，按频次降序
    xorl    %ecx, %ecx              # i
.Lmp_outer:
    cmpl    $26, %ecx
    jge     .Lmp_sum_init
    movl    %ecx, %edx              # max index
    leal    1(%rcx), %eax           # j
.Lmp_inner:
    cmpl    $26, %eax
    jge     .Lmp_swap
    movl    (%r8,%rax,4), %r9d
    movl    (%r8,%rdx,4), %r10d
    cmpl    %r10d, %r9d
    jle     .Lmp_inner_next
    movl    %eax, %edx
.Lmp_inner_next:
    incl    %eax
    jmp     .Lmp_inner
.Lmp_swap:
    cmpl    %ecx, %edx
    je      .Lmp_outer_next
    movl    (%r8,%rcx,4), %r9d
    movl    (%r8,%rdx,4), %r10d
    movl    %r10d, (%r8,%rcx,4)
    movl    %r9d, (%r8,%rdx,4)
.Lmp_outer_next:
    incl    %ecx
    jmp     .Lmp_outer

.Lmp_sum_init:
    xorl    %eax, %eax              # total pushes
    xorl    %ecx, %ecx              # rank
.Lmp_sum_loop:
    cmpl    $26, %ecx
    jge     .Lmp_done
    movl    (%r8,%rcx,4), %edx
    testl   %edx, %edx
    jz      .Lmp_done               # 剩余频次全为 0
    movl    %ecx, %r9d
    shrl    $3, %r9d                # rank / 8
    incl    %r9d                    # 按键次数
    imull   %r9d, %edx
    addl    %edx, %eax
    incl    %ecx
    jmp     .Lmp_sum_loop

.Lmp_done:
    ret
    .size   minimumPushes, .-minimumPushes

    .bss
    .align  4
pushes_freq:
    .zero   104

    .section .note.GNU-stack,"",@progbits