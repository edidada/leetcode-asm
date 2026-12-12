# LeetCode 3208. Alternating Groups II
# int numberOfAlternatingGroups(int *colors, int colorsSize, int k)
# 把数组复制成 2n，然后在长度为 k 的窗口上滑动，
# 统计窗口内相邻元素相等的对数（坏对数），坏对数为 0 时该起点合法。
#
# System V AMD64 ABI: rdi = colors, esi = colorsSize, edx = k, 返回值 eax

    .text
    .globl  numberOfAlternatingGroups
    .type   numberOfAlternatingGroups, @function
numberOfAlternatingGroups:
    testl   %esi, %esi
    jle     .Lag2_zero
    cmpl    $1, %edx
    jle     .Lag2_all
    pushq   %rbx
    pushq   %r12
    pushq   %r13

    movl    %esi, %r12d             # n
    movl    %edx, %r13d             # k
    leaq    ag_buf(%rip), %rbx

    # 清空 2n 个元素
    movl    %r12d, %edx
    addl    %edx, %edx
    xorl    %ecx, %ecx
.Lag2_clear:
    cmpl    %edx, %ecx
    jge     .Lag2_copy_init
    movl    $0, (%rbx,%rcx,4)
    incl    %ecx
    jmp     .Lag2_clear
.Lag2_copy_init:
    leaq    (%rbx,%r12,4), %r8
    xorl    %ecx, %ecx
.Lag2_copy:
    cmpl    %r12d, %ecx
    jge     .Lag2_init
    movl    (%rdi,%rcx,4), %eax
    movl    %eax, (%rbx,%rcx,4)
    movl    %eax, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Lag2_copy
.Lag2_init:
    # 初始窗口 [0, k-1] 的坏对数
    xorl    %r9d, %r9d
    xorl    %ecx, %ecx
    movl    %r13d, %r10d
    decl    %r10d                   # k-1 个相邻对
.Lag2_init_loop:
    cmpl    %r10d, %ecx
    jge     .Lag2_count_init
    movl    (%rbx,%rcx,4), %eax
    cmpl    4(%rbx,%rcx,4), %eax
    jne     .Lag2_init_next
    incl    %r9d
.Lag2_init_next:
    incl    %ecx
    jmp     .Lag2_init_loop
.Lag2_count_init:
    xorl    %r11d, %r11d            # 答案
    testl   %r9d, %r9d
    jnz     .Lag2_slide_init
    movl    $1, %r11d
.Lag2_slide_init:
    movl    $1, %ecx                # 起点 i
.Lag2_slide:
    cmpl    %r12d, %ecx
    jge     .Lag2_done
    # 移除相邻对 (i-1, i)
    movl    -4(%rbx,%rcx,4), %eax
    cmpl    (%rbx,%rcx,4), %eax
    jne     .Lag2_no_remove
    decl    %r9d
.Lag2_no_remove:
    # 加入相邻对 (i+k-2, i+k-1)
    movl    %ecx, %edx
    addl    %r13d, %edx
    subl    $2, %edx
    movl    (%rbx,%rdx,4), %eax
    cmpl    4(%rbx,%rdx,4), %eax
    jne     .Lag2_no_add
    incl    %r9d
.Lag2_no_add:
    testl   %r9d, %r9d
    jnz     .Lag2_next
    incl    %r11d
.Lag2_next:
    incl    %ecx
    jmp     .Lag2_slide
.Lag2_done:
    movl    %r11d, %eax
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
.Lag2_all:
    movl    %esi, %eax
    ret
.Lag2_zero:
    xorl    %eax, %eax
    ret
    .size   numberOfAlternatingGroups, .-numberOfAlternatingGroups

    .bss
    .align  8
ag_buf:
    .zero   800000

    .section .note.GNU-stack,"",@progbits