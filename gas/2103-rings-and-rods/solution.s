# LeetCode 2103. Rings and Rods
# int countPoints(char *rings)
# 每个杆用 3 个标志位记录是否出现过红、绿、蓝，最后统计三种颜色都出现的杆数。
#
# System V AMD64 ABI: rdi = rings, 返回值 eax

    .text
    .globl  countPoints
    .type   countPoints, @function
countPoints:
    subq    $64, %rsp
    movq    %rdi, %r9               # rings
    movq    %rsp, %r8               # 10 个杆，每个 4 字节
    xorl    %eax, %eax
    movl    $16, %ecx
    movq    %r8, %rdi
    cld
    rep stosl                       # 清零 64 字节

    xorl    %ecx, %ecx
.Lcp_loop:
    movb    (%r9,%rcx), %al
    testb   %al, %al
    jz      .Lcp_count
    movzbl  1(%r9,%rcx), %edx
    subl    $48, %edx               # 杆编号
    cmpb    $82, %al                # 'R'
    je      .Lcp_red
    cmpb    $71, %al                # 'G'
    je      .Lcp_green
    orb     $1, 2(%r8,%rdx,4)       # B
    jmp     .Lcp_next
.Lcp_red:
    orb     $1, (%r8,%rdx,4)
    jmp     .Lcp_next
.Lcp_green:
    orb     $1, 1(%r8,%rdx,4)
.Lcp_next:
    addl    $2, %ecx
    jmp     .Lcp_loop

.Lcp_count:
    xorl    %eax, %eax
    xorl    %ecx, %ecx
.Lcp_cl:
    cmpl    $10, %ecx
    jge     .Lcp_done
    movl    (%r8,%rcx,4), %edx
    cmpl    $0x010101, %edx         # 三种颜色都出现过
    jne     .Lcp_cn
    incl    %eax
.Lcp_cn:
    incl    %ecx
    jmp     .Lcp_cl

.Lcp_done:
    addq    $64, %rsp
    ret
    .size   countPoints, .-countPoints

    .section .note.GNU-stack,"",@progbits