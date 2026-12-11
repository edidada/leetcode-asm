# LeetCode 2249. Count Lattice Points Inside a Circle
# int countLatticePoints(int **circles, int circlesSize, int *circlesColSize)
# 暴力枚举每个圆覆盖的方框，用 dx^2 + dy^2 <= r^2 判断是否在圆内，
# 打在一张 301x301 的静态标记表上（坐标偏移 +100，允许负坐标）。
#
# System V AMD64 ABI: rdi = circles, esi = circlesSize, rdx = circlesColSize

    .text
    .globl  countLatticePoints
    .type   countLatticePoints, @function
countLatticePoints:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %rbx              # circles
    movl    %esi, %r13d             # circlesSize
    leaq    cl_grid(%rip), %r12

    leaq    cl_grid(%rip), %rdi
    movl    $90601, %ecx            # 301 * 301
    xorl    %eax, %eax
    cld
    rep stosb

    xorl    %r14d, %r14d
.Lcl_circle:
    cmpl    %r13d, %r14d
    jge     .Lcl_count_start

    movq    (%rbx,%r14,8), %rax
    movl    (%rax), %r8d            # cx
    movl    4(%rax), %r9d           # cy
    movl    8(%rax), %r10d          # r

    movl    %r10d, %r11d
    negl    %r11d                   # dx = -r
.Lcl_dx:
    cmpl    %r10d, %r11d
    jg      .Lcl_dx_done
    movl    %r10d, %ecx
    negl    %ecx                    # dy = -r
.Lcl_dy:
    cmpl    %r10d, %ecx
    jg      .Lcl_dy_done
    movl    %r11d, %eax
    imull   %r11d, %eax
    movl    %ecx, %edx
    imull   %ecx, %edx
    addl    %edx, %eax
    movl    %r10d, %edx
    imull   %r10d, %edx
    cmpl    %edx, %eax
    jg      .Lcl_next_dy

    leal    100(%r8,%r11), %eax     # cx + dx + 100
    imull   $301, %eax
    leal    100(%r9,%rcx), %edx     # cy + dy + 100
    addl    %edx, %eax
    movslq  %eax, %rax
    movb    $1, (%r12,%rax)
.Lcl_next_dy:
    incl    %ecx
    jmp     .Lcl_dy
.Lcl_dy_done:
    incl    %r11d
    jmp     .Lcl_dx
.Lcl_dx_done:
    incl    %r14d
    jmp     .Lcl_circle

.Lcl_count_start:
    xorl    %eax, %eax
    xorl    %ecx, %ecx
.Lcl_count:
    cmpl    $90601, %ecx
    jge     .Lcl_done
    cmpb    $0, (%r12,%rcx)
    je      .Lcl_count_next
    incl    %eax
.Lcl_count_next:
    incl    %ecx
    jmp     .Lcl_count
.Lcl_done:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   countLatticePoints, .-countLatticePoints

    .bss
    .align  1
cl_grid:
    .zero   90601

    .section .note.GNU-stack,"",@progbits