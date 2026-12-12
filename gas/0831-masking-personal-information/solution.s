# LeetCode 831. Masking Personal Information
# char *maskPII(char *s)
#
# 含 '@' 按邮箱：整体小写，本地部分首尾字符保留、中间 5 个 '*'
# 否则按电话：只取数字，按位数选国家码前缀，末尾保留 4 位。
#
# System V AMD64 ABI: rdi = s, 返回值 rax

    .text
    .globl  maskPII
    .type   maskPII, @function
maskPII:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp

    movq    %rdi, %rbx
    leaq    buf(%rip), %r14
    xorl    %ecx, %ecx
.Lmp_find:
    movzbl  (%rbx,%rcx), %eax
    testl   %eax, %eax
    jz      .Lmp_phone
    cmpl    $64, %eax               # '@'
    je      .Lmp_email
    incl    %ecx
    jmp     .Lmp_find

.Lmp_email:
    movzbl  (%rbx), %eax
    cmpb    $65, %al                # 'A'
    jb      .Lmp_e1
    cmpb    $90, %al                # 'Z'
    ja      .Lmp_e1
    orl     $0x20, %eax
.Lmp_e1:
    movb    %al, (%r14)
    movb    $42, 1(%r14)            # '*'
    movb    $42, 2(%r14)
    movb    $42, 3(%r14)
    movb    $42, 4(%r14)
    movb    $42, 5(%r14)
    leal    -1(%rcx), %edx
    movslq  %edx, %rdx
    movzbl  (%rbx,%rdx), %eax
    cmpb    $65, %al                # 'A'
    jb      .Lmp_e2
    cmpb    $90, %al                # 'Z'
    ja      .Lmp_e2
    orl     $0x20, %eax
.Lmp_e2:
    movb    %al, 6(%r14)
    movslq  %ecx, %r8
    movl    $7, %r12d
.Lmp_dom:
    movzbl  (%rbx,%r8), %eax
    testl   %eax, %eax
    jz      .Lmp_et
    cmpb    $65, %al                # 'A'
    jb      .Lmp_e3
    cmpb    $90, %al                # 'Z'
    ja      .Lmp_e3
    orl     $0x20, %eax
.Lmp_e3:
    movslq  %r12d, %rdx
    movb    %al, (%r14,%rdx)
    incq    %r8
    incl    %r12d
    jmp     .Lmp_dom
.Lmp_et:
    movslq  %r12d, %rax
    movb    $0, (%r14,%rax)
    leaq    buf(%rip), %rax
    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret

.Lmp_phone:
    # 收集所有数字到 dg
    leaq    dg(%rip), %r15
    xorl    %ecx, %ecx              # 数字个数
    xorl    %r8d, %r8d
.Lmp_dig:
    movzbl  (%rbx,%r8), %eax
    testl   %eax, %eax
    jz      .Lmp_dig_done
    cmpb    $48, %al                # '0'
    jb      .Lmp_dn
    cmpb    $57, %al                # '9'
    ja      .Lmp_dn
    movslq  %ecx, %rdx
    movb    %al, (%r15,%rdx)
    incl    %ecx
.Lmp_dn:
    incl    %r8d
    jmp     .Lmp_dig
.Lmp_dig_done:
    movl    %ecx, %r13d             # 数字总数
    xorl    %edx, %edx              # 输出位置
    cmpl    $10, %r13d
    jne     .Lmp_p11
    movb    $42, (%r14)             # '*'
    movb    $42, 1(%r14)
    movb    $42, 2(%r14)
    movb    $45, 3(%r14)            # '-'
    movb    $42, 4(%r14)
    movb    $42, 5(%r14)
    movb    $42, 6(%r14)
    movb    $45, 7(%r14)
    movl    $8, %edx
    jmp     .Lmp_last4
.Lmp_p11:
    cmpl    $11, %r13d
    jne     .Lmp_p12
    movb    $43, (%r14)             # '+'
    movb    $42, 1(%r14)
    movb    $45, 2(%r14)
    movb    $42, 3(%r14)
    movb    $42, 4(%r14)
    movb    $42, 5(%r14)
    movb    $45, 6(%r14)
    movb    $42, 7(%r14)
    movb    $42, 8(%r14)
    movb    $42, 9(%r14)
    movb    $45, 10(%r14)
    movl    $11, %edx
    jmp     .Lmp_last4
.Lmp_p12:
    cmpl    $12, %r13d
    jne     .Lmp_p13
    movb    $43, (%r14)
    movb    $42, 1(%r14)
    movb    $42, 2(%r14)
    movb    $45, 3(%r14)
    movb    $42, 4(%r14)
    movb    $42, 5(%r14)
    movb    $42, 6(%r14)
    movb    $45, 7(%r14)
    movb    $42, 8(%r14)
    movb    $42, 9(%r14)
    movb    $42, 10(%r14)
    movb    $45, 11(%r14)
    movl    $12, %edx
    jmp     .Lmp_last4
.Lmp_p13:
    movb    $43, (%r14)
    movb    $42, 1(%r14)
    movb    $42, 2(%r14)
    movb    $42, 3(%r14)
    movb    $45, 4(%r14)
    movb    $42, 5(%r14)
    movb    $42, 6(%r14)
    movb    $42, 7(%r14)
    movb    $45, 8(%r14)
    movb    $42, 9(%r14)
    movb    $42, 10(%r14)
    movb    $42, 11(%r14)
    movb    $45, 12(%r14)
    movl    $13, %edx
.Lmp_last4:
    # 追加最后 4 个数字
    movl    %r13d, %ecx
    subl    $4, %ecx
    cmpl    $0, %ecx
    jge     .Lmp_cp
    xorl    %ecx, %ecx
.Lmp_cp:
    cmpl    %r13d, %ecx
    jge     .Lmp_tail0
    movslq  %ecx, %rax
    movb    (%r15,%rax), %r9b
    movslq  %edx, %r11
    movb    %r9b, (%r14,%r11)
    incl    %ecx
    incl    %edx
    jmp     .Lmp_cp
.Lmp_tail0:
    movslq  %edx, %rax
    movb    $0, (%r14,%rax)
    leaq    buf(%rip), %rax
    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   maskPII, .-maskPII

    .bss
buf:
    .zero   128
dg:
    .zero   64

    .section .note.GNU-stack,"",@progbits
