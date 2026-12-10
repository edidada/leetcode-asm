# LeetCode 1496. Path Crossing
# bool isPathCrossing(char *path)
# 用坐标哈希表记录走过的点；每一步移动后若坐标已存在，说明路径交叉。
#
# System V AMD64 ABI: rdi = path, 返回值 al

    .text
    .globl  isPathCrossing
    .type   isPathCrossing, @function
isPathCrossing:
    pushq   %rbx
    movq    %rdi, %r8               # path 游标
    leaq    path_table(%rip), %r9

    # 清空哈希表
    movq    %r9, %rdi
    xorl    %eax, %eax
    movl    $32768, %ecx
    cld
    rep stosl

    xorl    %r10d, %r10d            # x
    xorl    %r11d, %r11d            # y

    # 插入起点 (0, 0)
    movl    %r10d, %eax
    addl    $10000, %eax
    imull   $20001, %eax, %eax
    movl    %r11d, %ebx
    addl    $10000, %ebx
    addl    %ebx, %eax
    call    .Lpath_insert

.Lpc_loop:
    movzbl  (%r8), %ecx
    testb   %cl, %cl
    jz      .Lpc_no_cross
    incq    %r8
    cmpb    $78, %cl                # 'N'
    je      .Lpc_north
    cmpb    $83, %cl                # 'S'
    je      .Lpc_south
    cmpb    $69, %cl                # 'E'
    je      .Lpc_east
    decl    %r10d                   # 'W'
    jmp     .Lpc_moved
.Lpc_north:
    incl    %r11d
    jmp     .Lpc_moved
.Lpc_south:
    decl    %r11d
    jmp     .Lpc_moved
.Lpc_east:
    incl    %r10d
.Lpc_moved:
    movl    %r10d, %eax
    addl    $10000, %eax
    imull   $20001, %eax, %eax
    movl    %r11d, %ebx
    addl    $10000, %ebx
    addl    %ebx, %eax
    call    .Lpath_insert
    testl   %eax, %eax
    jnz     .Lpc_crossed
    jmp     .Lpc_loop

.Lpc_crossed:
    movl    $1, %eax
    popq    %rbx
    ret
.Lpc_no_cross:
    xorl    %eax, %eax
    popq    %rbx
    ret
    .size   isPathCrossing, .-isPathCrossing

# 输入: eax = 坐标编码, r9 = 哈希表
# 输出: eax = 1 表示已存在，0 表示已插入
.Lpath_insert:
    incl    %eax                    # 0 表示空槽
    movl    %eax, %ecx
    movl    %eax, %edx
    imull   $-1640531527, %edx, %edx
    shrl    $17, %edx
    andl    $32767, %edx
.Lpi_probe:
    movl    (%r9,%rdx,4), %eax
    testl   %eax, %eax
    jz      .Lpi_empty
    cmpl    %ecx, %eax
    je      .Lpi_duplicate
    incl    %edx
    andl    $32767, %edx
    jmp     .Lpi_probe
.Lpi_empty:
    movl    %ecx, (%r9,%rdx,4)
    xorl    %eax, %eax
    ret
.Lpi_duplicate:
    movl    $1, %eax
    ret

    .bss
    .align  4
path_table:
    .zero   131072

    .section .note.GNU-stack,"",@progbits