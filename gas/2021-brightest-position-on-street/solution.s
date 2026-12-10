# LeetCode 2021. Brightest Position on Street
# int brightestPosition(int **lights, int lightsSize, int *lightsColSize)
# 每盏灯转化为两个差分事件，按坐标排序后扫描，记录最大亮度的最左位置。
#
# System V AMD64 ABI: rdi = lights, esi = lightsSize, rdx = lightsColSize

    .text
    .globl  brightestPosition
    .type   brightestPosition, @function
brightestPosition:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %rbx              # lights
    movl    %esi, %r12d             # n
    leaq    brightness_events(%rip), %r13

    xorl    %ecx, %ecx
.Lbp_build:
    cmpl    %r12d, %ecx
    jge     .Lbp_sort
    movq    (%rbx,%rcx,8), %rax
    movslq  (%rax), %r8             # position
    movl    4(%rax), %r9d           # range
    leal    (%rcx,%rcx), %edx

    # 起点事件：(position - range, +1)
    movslq  %r9d, %r10
    movq    %r8, %r11
    subq    %r10, %r11
    shlq    $32, %r11
    orq     $1, %r11
    movq    %r11, (%r13,%rdx,8)

    # 终点事件：(position + range + 1, -1)
    movslq  %r9d, %r11
    addq    %r8, %r11
    incq    %r11
    shlq    $32, %r11
    movl    $0xffffffff, %r10d
    orq     %r10, %r11
    movq    %r11, 8(%r13,%rdx,8)
    incl    %ecx
    jmp     .Lbp_build

.Lbp_sort:
    leaq    brightness_events(%rip), %rdi
    leal    (%r12,%r12), %esi
    call    .Lev_sort

    xorl    %ecx, %ecx              # event index
    xorl    %r8d, %r8d              # current brightness
    movl    $-1, %r9d               # best brightness
    xorl    %r10d, %r10d            # best position
    leal    (%r12,%r12), %r11d      # total events

.Lbp_sweep:
    cmpl    %r11d, %ecx
    jge     .Lbp_done
    movq    (%r13,%rcx,8), %rax
    movq    %rax, %rdx
    sarq    $32, %rdx               # position
.Lbp_group:
    cmpl    %r11d, %ecx
    jge     .Lbp_group_done
    movq    (%r13,%rcx,8), %rax
    movq    %rax, %rsi
    sarq    $32, %rsi
    cmpq    %rdx, %rsi
    jne     .Lbp_group_done
    movslq  %eax, %rsi              # delta (+1 / -1)
    addl    %esi, %r8d
    incl    %ecx
    jmp     .Lbp_group
.Lbp_group_done:
    cmpl    %r9d, %r8d
    jle     .Lbp_sweep
    movl    %r8d, %r9d
    movl    %edx, %r10d
    jmp     .Lbp_sweep

.Lbp_done:
    movl    %r10d, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   brightestPosition, .-brightestPosition

# void ev_sift(long long *a, int start, int end)
.Lev_sift:
    movl    %esi, %eax
    movq    (%rdi,%rax,8), %r8
.Levs_loop:
    leal    1(%rax,%rax), %ecx
    cmpl    %edx, %ecx
    jge     .Levs_place
    leal    1(%rcx), %r9d
    cmpl    %edx, %r9d
    jge     .Levs_no_right
    movq    (%rdi,%rcx,8), %r10
    movq    (%rdi,%r9,8), %r11
    cmpq    %r10, %r11
    jle     .Levs_no_right
    movl    %r9d, %ecx
.Levs_no_right:
    movq    (%rdi,%rcx,8), %r10
    cmpq    %r10, %r8
    jge     .Levs_place
    movq    %r10, (%rdi,%rax,8)
    movl    %ecx, %eax
    jmp     .Levs_loop
.Levs_place:
    movq    %r8, (%rdi,%rax,8)
    ret

# void ev_sort(long long *a, int n)
.Lev_sort:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    movq    %rdi, %rbx
    movl    %esi, %r12d
    cmpl    $2, %r12d
    jl      .Levs_done
    movl    %r12d, %r13d
    shrl    $1, %r13d
    decl    %r13d
.Levs_build:
    movq    %rbx, %rdi
    movl    %r13d, %esi
    movl    %r12d, %edx
    call    .Lev_sift
    decl    %r13d
    jns     .Levs_build
    movl    %r12d, %r13d
    decl    %r13d
.Levs_extract:
    movq    (%rbx), %rax
    movq    (%rbx,%r13,8), %rcx
    movq    %rcx, (%rbx)
    movq    %rax, (%rbx,%r13,8)
    movq    %rbx, %rdi
    xorl    %esi, %esi
    movl    %r13d, %edx
    call    .Lev_sift
    decl    %r13d
    jnz     .Levs_extract
.Levs_done:
    popq    %r13
    popq    %r12
    popq    %rbx
    ret

    .bss
    .align  8
brightness_events:
    .zero   1600016

    .section .note.GNU-stack,"",@progbits