# LeetCode 1370. Increasing Decreasing String
# char *sortString(char *s)
# 统计 26 个字母的出现次数，然后反复：
#   从小到大取一遍非零字母，再从大到小取一遍，直到所有字符用完。
#
# System V AMD64 ABI: rdi = s, 返回值 rax = 结果字符串

    .text
    .globl  sortString
    .type   sortString, @function
sortString:
    leaq    incdec_counts(%rip), %r8

    xorl    %ecx, %ecx
    xorl    %eax, %eax
.Lss_clear:
    cmpl    $26, %ecx
    jge     .Lss_scan_start
    movl    %eax, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Lss_clear

.Lss_scan_start:
    xorl    %ecx, %ecx
.Lss_scan:
    movzbl  (%rdi,%rcx), %edx
    testb   %dl, %dl
    jz      .Lss_scan_done
    subl    $97, %edx               # 'a'
    incl    (%r8,%rdx,4)
    incl    %ecx
    jmp     .Lss_scan

.Lss_scan_done:
    movl    %ecx, %r10d             # 剩余字符数
    leaq    incdec_buffer(%rip), %r9
    xorl    %r11d, %r11d            # 输出下标

.Lss_outer:
    testl   %r10d, %r10d
    jz      .Lss_term

    xorl    %ecx, %ecx              # 升序
.Lss_asc:
    cmpl    $26, %ecx
    jge     .Lss_desc_start
    cmpl    $0, (%r8,%rcx,4)
    jle     .Lss_asc_next
    movl    (%r8,%rcx,4), %edx
    decl    %edx
    movl    %edx, (%r8,%rcx,4)
    movl    %ecx, %eax
    addl    $97, %eax               # 'a'
    movb    %al, (%r9,%r11)
    incl    %r11d
    decl    %r10d
.Lss_asc_next:
    incl    %ecx
    jmp     .Lss_asc

.Lss_desc_start:
    movl    $25, %ecx               # 降序
.Lss_desc:
    testl   %ecx, %ecx
    jl      .Lss_outer
    cmpl    $0, (%r8,%rcx,4)
    jle     .Lss_desc_next
    movl    (%r8,%rcx,4), %edx
    decl    %edx
    movl    %edx, (%r8,%rcx,4)
    movl    %ecx, %eax
    addl    $97, %eax
    movb    %al, (%r9,%r11)
    incl    %r11d
    decl    %r10d
.Lss_desc_next:
    decl    %ecx
    jmp     .Lss_desc

.Lss_term:
    movb    $0, (%r9,%r11)
    movq    %r9, %rax
    ret
    .size   sortString, .-sortString

    .bss
    .align  4
incdec_counts:
    .zero   104
    .align  1
incdec_buffer:
    .zero   512

    .section .note.GNU-stack,"",@progbits