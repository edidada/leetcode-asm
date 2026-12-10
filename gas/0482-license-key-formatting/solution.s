# LeetCode 482. License Key Formatting
# char *licenseKeyFormatting(char *s, int k)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = s, esi = k, 返回值 rax
# 先统计字母数字个数得到首组长度，再逐字符大写写入并按组插入连字符

    .text
    .globl  licenseKeyFormatting
    .type   licenseKeyFormatting, @function
licenseKeyFormatting:
    leaq    lkf_buf(%rip), %r9
    xorl    %r8d, %r8d              # 字母数字个数
    xorl    %eax, %eax
.Llkf_cnt:
    movb    (%rdi,%rax), %cl
    testb   %cl, %cl
    jz      .Llkf_cnt_done
    cmpb    $45, %cl                # '-'
    je      .Llkf_cnt_next
    incl    %r8d
.Llkf_cnt_next:
    incl    %eax
    jmp     .Llkf_cnt
.Llkf_cnt_done:
    testl   %r8d, %r8d
    jz      .Llkf_empty
    movl    %r8d, %eax
    xorl    %edx, %edx
    movl    %esi, %ecx
    divl    %ecx                    # 首组长度 = cnt % k
    movl    %edx, %r10d
    testl   %r10d, %r10d
    jnz     .Llkf_group_ok
    movl    %esi, %r10d             # 整除时首组为 k
.Llkf_group_ok:
    xorl    %ecx, %ecx              # 输入下标
    xorl    %r11d, %r11d            # 输出下标
    movl    $1, %r8d                # 首组标记
.Llkf_loop:
    movzbl  (%rdi,%rcx), %eax
    testb   %al, %al
    jz      .Llkf_done
    cmpb    $45, %al
    je      .Llkf_next
    testl   %r8d, %r8d
    jz      .Llkf_no_first
    xorl    %r8d, %r8d
    jmp     .Llkf_write
.Llkf_no_first:
    testl   %r10d, %r10d
    jnz     .Llkf_write
    movb    $45, (%r9,%r11)         # 组间插入 '-'
    incl    %r11d
    movl    %esi, %r10d
.Llkf_write:
    cmpb    $97, %al                # 'a'
    jb      .Llkf_upper_done
    cmpb    $122, %al               # 'z'
    ja      .Llkf_upper_done
    subl    $32, %eax               # 转大写
.Llkf_upper_done:
    movb    %al, (%r9,%r11)
    incl    %r11d
    decl    %r10d
.Llkf_next:
    incl    %ecx
    jmp     .Llkf_loop
.Llkf_done:
    movb    $0, (%r9,%r11)
    movq    %r9, %rax
    ret
.Llkf_empty:
    movb    $0, (%r9)
    movq    %r9, %rax
    ret
    .size   licenseKeyFormatting, .-licenseKeyFormatting

    .bss
lkf_buf:
    .zero   20002

    .section .note.GNU-stack,"",@progbits