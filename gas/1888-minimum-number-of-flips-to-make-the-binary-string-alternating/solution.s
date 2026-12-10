# LeetCode 1888. Minimum Number of Flips to Make the Binary String Alternating
# int minFlips(char *s)
# 允许任意次旋转，因此枚举长度为 n 的每个循环窗口。固定一种交替模式，
# 用滑动窗口维护窗口内的错位数；另一种模式只需 n 减错位数。
# 每个窗口取两者较小值，再对所有旋转取最小。
#
# System V AMD64 ABI: rdi = s, 返回值 eax

    .text
    .globl  minFlips
    .type   minFlips, @function
minFlips:
    leaq    mf_double(%rip), %r8

    xorl    %ecx, %ecx              # n
.Lmf_copy:
    movb    (%rdi,%rcx), %al
    movb    %al, (%r8,%rcx)
    testb   %al, %al
    jz      .Lmf_copied
    incl    %ecx
    jmp     .Lmf_copy
.Lmf_copied:
    testl   %ecx, %ecx
    jz      .Lmf_zero

    # 复制第二份，便于访问循环窗口
    leaq    (%r8,%rcx), %r9
    xorl    %edx, %edx
.Lmf_dup:
    cmpl    %ecx, %edx
    jge     .Lmf_dup_done
    movb    (%r8,%rdx), %al
    movb    %al, (%r9,%rdx)
    incl    %edx
    jmp     .Lmf_dup
.Lmf_dup_done:

    # 初始窗口 [0, n-1] 的错位数（模式：偶数位 0，奇数位 1）
    xorl    %r9d, %r9d
    xorl    %edx, %edx
.Lmf_init:
    cmpl    %ecx, %edx
    jge     .Lmf_init_done
    movb    (%r8,%rdx), %al
    movb    $48, %r10b              # '0'
    testl   $1, %edx
    jz      .Lmf_init_cmp
    movb    $49, %r10b              # '1'
.Lmf_init_cmp:
    cmpb    %r10b, %al
    je      .Lmf_init_next
    incl    %r9d
.Lmf_init_next:
    incl    %edx
    jmp     .Lmf_init
.Lmf_init_done:
    movl    %ecx, %eax
    subl    %r9d, %eax
    cmpl    %eax, %r9d
    jle     .Lmf_best_zero
    movl    %eax, %r11d
    jmp     .Lmf_slide_setup
.Lmf_best_zero:
    movl    %r9d, %r11d

.Lmf_slide_setup:
    movl    $1, %edx                # 窗口起点 j
.Lmf_slide:
    cmpl    %ecx, %edx
    jge     .Lmf_done

    # 移除下标 j-1
    movl    %edx, %eax
    decl    %eax
    movb    (%r8,%rax), %r10b
    movl    $48, %esi               # '0'
    testl   $1, %eax
    jz      .Lmf_rm_cmp
    movl    $49, %esi               # '1'
.Lmf_rm_cmp:
    cmpb    %sil, %r10b
    je      .Lmf_rm_ok
    decl    %r9d
.Lmf_rm_ok:

    # 加入下标 j + n - 1
    movl    %edx, %eax
    addl    %ecx, %eax
    decl    %eax
    movb    (%r8,%rax), %r10b
    movl    $48, %esi
    testl   $1, %eax
    jz      .Lmf_add_cmp
    movl    $49, %esi
.Lmf_add_cmp:
    cmpb    %sil, %r10b
    je      .Lmf_add_ok
    incl    %r9d
.Lmf_add_ok:

    movl    %ecx, %eax
    subl    %r9d, %eax              # n - 错位数
    cmpl    %eax, %r9d
    jle     .Lmf_cur_zero
    cmpl    %r11d, %eax
    jge     .Lmf_next
    movl    %eax, %r11d
    jmp     .Lmf_next
.Lmf_cur_zero:
    cmpl    %r11d, %r9d
    jge     .Lmf_next
    movl    %r9d, %r11d
.Lmf_next:
    incl    %edx
    jmp     .Lmf_slide

.Lmf_done:
    movl    %r11d, %eax
    ret
.Lmf_zero:
    xorl    %eax, %eax
    ret
    .size   minFlips, .-minFlips

    .bss
mf_double:
    .zero   200005

    .section .note.GNU-stack,"",@progbits