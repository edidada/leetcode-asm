# LeetCode 1878. Get Biggest Three Rhombus Sums in a Grid
# int *getBiggestThree(int **grid, int gridSize, int *gridColSize,
#                     int *returnSize)
# 枚举每个中心与半径，沿四条边累加，再减去被重复计算的四个顶点。
# 所有菱形和都尝试插入大小为 3 的降序去重表，最后返回前三个。
#
# System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize,
#                     rcx = returnSize, 返回值 rax

    .text
    .globl  getBiggestThree
    .type   getBiggestThree, @function
getBiggestThree:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12              # grid
    movl    %esi, %r13d             # 行数
    movq    %rcx, %rbp              # returnSize
    movl    (%rdx), %r14d           # 列数

    movl    $-1, rb_top(%rip)
    movl    $-1, rb_top+4(%rip)
    movl    $-1, rb_top+8(%rip)

    xorl    %r15d, %r15d            # r
.Lrb_row:
    cmpl    %r13d, %r15d
    jge     .Lrb_done
    xorl    %ebx, %ebx              # c
.Lrb_col:
    cmpl    %r14d, %ebx
    jge     .Lrb_next_row

    movq    (%r12,%r15,8), %rax
    movl    (%rax,%rbx,4), %eax
    call    .Lrb_add

    # maxk = min(r, m-1-r, c, n-1-c)
    movl    %r15d, %r8d
    movl    %r13d, %eax
    decl    %eax
    subl    %r15d, %eax
    cmpl    %r8d, %eax
    cmovl   %eax, %r8d
    movl    %ebx, %eax
    cmpl    %r8d, %eax
    cmovl   %eax, %r8d
    movl    %r14d, %eax
    decl    %eax
    subl    %ebx, %eax
    cmpl    %r8d, %eax
    cmovl   %eax, %r8d

    movl    $1, %r9d                # 半径 k
.Lrb_kloop:
    cmpl    %r8d, %r9d
    jg      .Lrb_next_col

    xorl    %r10d, %r10d            # 菱形和
    # 上 -> 右
    xorl    %ecx, %ecx
.Lrb_e1:
    cmpl    %r9d, %ecx
    jg      .Lrb_e1_done
    movl    %r15d, %eax
    subl    %r9d, %eax
    addl    %ecx, %eax
    movl    %ebx, %r11d
    addl    %ecx, %r11d
    movq    (%r12,%rax,8), %rdx
    addl    (%rdx,%r11,4), %r10d
    incl    %ecx
    jmp     .Lrb_e1
.Lrb_e1_done:
    # 右 -> 下
    xorl    %ecx, %ecx
.Lrb_e2:
    cmpl    %r9d, %ecx
    jg      .Lrb_e2_done
    movl    %r15d, %eax
    addl    %ecx, %eax
    movl    %ebx, %r11d
    addl    %r9d, %r11d
    subl    %ecx, %r11d
    movq    (%r12,%rax,8), %rdx
    addl    (%rdx,%r11,4), %r10d
    incl    %ecx
    jmp     .Lrb_e2
.Lrb_e2_done:
    # 下 -> 左
    xorl    %ecx, %ecx
.Lrb_e3:
    cmpl    %r9d, %ecx
    jg      .Lrb_e3_done
    movl    %r15d, %eax
    addl    %r9d, %eax
    subl    %ecx, %eax
    movl    %ebx, %r11d
    subl    %ecx, %r11d
    movq    (%r12,%rax,8), %rdx
    addl    (%rdx,%r11,4), %r10d
    incl    %ecx
    jmp     .Lrb_e3
.Lrb_e3_done:
    # 左 -> 上
    xorl    %ecx, %ecx
.Lrb_e4:
    cmpl    %r9d, %ecx
    jg      .Lrb_e4_done
    movl    %r15d, %eax
    subl    %ecx, %eax
    movl    %ebx, %r11d
    subl    %r9d, %r11d
    addl    %ecx, %r11d
    movq    (%r12,%rax,8), %rdx
    addl    (%rdx,%r11,4), %r10d
    incl    %ecx
    jmp     .Lrb_e4
.Lrb_e4_done:
    # 每个顶点在两条边上各算了一次，各减去一次
    movl    %r15d, %eax
    subl    %r9d, %eax
    movq    (%r12,%rax,8), %rdx
    movl    %ebx, %r11d
    subl    (%rdx,%r11,4), %r10d

    movl    %r15d, %eax
    movq    (%r12,%rax,8), %rdx
    movl    %ebx, %r11d
    addl    %r9d, %r11d
    subl    (%rdx,%r11,4), %r10d

    movl    %r15d, %eax
    addl    %r9d, %eax
    movq    (%r12,%rax,8), %rdx
    movl    %ebx, %r11d
    subl    (%rdx,%r11,4), %r10d

    movl    %r15d, %eax
    movq    (%r12,%rax,8), %rdx
    movl    %ebx, %r11d
    subl    %r9d, %r11d
    subl    (%rdx,%r11,4), %r10d

    movl    %r10d, %eax
    call    .Lrb_add

    incl    %r9d
    jmp     .Lrb_kloop

.Lrb_next_col:
    incl    %ebx
    jmp     .Lrb_col
.Lrb_next_row:
    incl    %r15d
    jmp     .Lrb_row

.Lrb_done:
    leaq    rb_result(%rip), %rdi
    leaq    rb_top(%rip), %rsi
    xorl    %ecx, %ecx
.Lrb_copy:
    cmpl    $3, %ecx
    jge     .Lrb_ret
    movl    (%rsi,%rcx,4), %eax
    testl   %eax, %eax
    js      .Lrb_ret
    movl    %eax, (%rdi,%rcx,4)
    incl    %ecx
    jmp     .Lrb_copy
.Lrb_ret:
    movl    %ecx, (%rbp)
    movq    %rdi, %rax

    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   getBiggestThree, .-getBiggestThree

# 把 eax 插入降序去重的前三表
.Lrb_add:
    leaq    rb_top(%rip), %rdi
    cmpl    (%rdi), %eax
    je      .Lrb_add_ret
    cmpl    4(%rdi), %eax
    je      .Lrb_add_ret
    cmpl    8(%rdi), %eax
    je      .Lrb_add_ret

    cmpl    (%rdi), %eax
    jle     .Lrb_try1
    movl    4(%rdi), %edx
    movl    %edx, 8(%rdi)
    movl    (%rdi), %edx
    movl    %edx, 4(%rdi)
    movl    %eax, (%rdi)
    ret
.Lrb_try1:
    cmpl    4(%rdi), %eax
    jle     .Lrb_try2
    movl    4(%rdi), %edx
    movl    %edx, 8(%rdi)
    movl    %eax, 4(%rdi)
    ret
.Lrb_try2:
    cmpl    8(%rdi), %eax
    jle     .Lrb_add_ret
    movl    %eax, 8(%rdi)
.Lrb_add_ret:
    ret

    .bss
    .align  4
rb_top:
    .zero   12
rb_result:
    .zero   12

    .section .note.GNU-stack,"",@progbits