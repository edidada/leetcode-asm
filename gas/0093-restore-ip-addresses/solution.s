# LeetCode 93. Restore IP Addresses
# char **restoreIpAddresses(char *s, int *returnSize)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 三重循环枚举前三段长度 a/b/c（各 1..3），第四段长度由总长推出，
# 逐段校验「无多余前导零」「值 <= 255」，全部合法才写入结果区。

    .bss
    .align  8
s93_arena:
    .zero   64*24
s93_out:
    .zero   64*8

    .text
    .globl  restoreIpAddresses
    .type   restoreIpAddresses, @function
restoreIpAddresses:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $56, %rsp

    movq    %rdi, %r12              # s
    movq    %rsi, %r13              # returnSize

    xorl    %ecx, %ecx
.Lr93_sl:
    cmpb    $0, (%r12,%rcx)
    je      .Lr93_sld
    incl    %ecx
    jmp     .Lr93_sl
.Lr93_sld:
    movl    %ecx, %r14d             # n
    xorl    %r15d, %r15d            # cnt

    movl    $1, %ebx
.Lr93_la:
    cmpl    $3, %ebx
    jg      .Lr93_done
    movl    $1, %ebp
.Lr93_lb:
    cmpl    $3, %ebp
    jg      .Lr93_na
    movl    $1, 16(%rsp)
.Lr93_lc:
    cmpl    $3, 16(%rsp)
    jg      .Lr93_nb
    movl    %r14d, %eax
    subl    %ebx, %eax
    subl    %ebp, %eax
    subl    16(%rsp), %eax
    cmpl    $1, %eax                # d 至少 1 位
    jl      .Lr93_nc
    cmpl    $3, %eax                # d 至多 3 位
    jg      .Lr93_nc

    movl    %ebx, (%rsp)
    movl    %ebp, 4(%rsp)
    movl    16(%rsp), %ecx
    movl    %ecx, 8(%rsp)
    movl    %eax, 12(%rsp)

    movl    %r15d, %eax
    imull   $24, %eax, %eax
    leaq    s93_arena(%rip), %rcx
    movslq  %eax, %rax
    addq    %rax, %rcx
    movq    %rcx, 24(%rsp)          # 本条的字符串缓冲
    movl    $0, 32(%rsp)            # pos
    movl    $0, 40(%rsp)            # off
    movl    $0, 48(%rsp)            # i
.Lr93_seg:
    movl    48(%rsp), %ecx
    cmpl    $4, %ecx
    jge     .Lr93_emit
    movslq  %ecx, %rcx
    movl    (%rsp,%rcx,4), %esi     # len
    cmpl    $1, %esi
    jle     .Lr93_val
    movl    32(%rsp), %edx
    movslq  %edx, %rdx
    cmpb    $48, (%r12,%rdx)        # 多位数不能以 '0' 开头
    je      .Lr93_nc
.Lr93_val:
    xorl    %edi, %edi
    xorl    %r8d, %r8d
.Lr93_vl:
    cmpl    %esi, %r8d
    jge     .Lr93_vd
    imull   $10, %edi, %edi
    movl    32(%rsp), %edx
    addl    %r8d, %edx
    movslq  %edx, %rdx
    movzbl  (%r12,%rdx), %eax
    subl    $48, %eax
    addl    %eax, %edi
    incl    %r8d
    jmp     .Lr93_vl
.Lr93_vd:
    cmpl    $255, %edi
    jg      .Lr93_nc
    xorl    %r8d, %r8d
.Lr93_cl:
    cmpl    %esi, %r8d
    jge     .Lr93_cd
    movl    32(%rsp), %edx
    addl    %r8d, %edx
    movslq  %edx, %rdx
    movzbl  (%r12,%rdx), %eax
    movl    40(%rsp), %edx
    addl    %r8d, %edx
    movq    24(%rsp), %rdi
    movslq  %edx, %rdx
    movb    %al, (%rdi,%rdx)
    incl    %r8d
    jmp     .Lr93_cl
.Lr93_cd:
    movl    32(%rsp), %edx
    addl    %esi, %edx
    movl    %edx, 32(%rsp)
    movl    40(%rsp), %edx
    addl    %esi, %edx
    cmpl    $3, 48(%rsp)
    jge     .Lr93_nodot
    movq    24(%rsp), %rdi
    movslq  %edx, %rdx
    movb    $46, (%rdi,%rdx)
    incl    %edx
.Lr93_nodot:
    movl    %edx, 40(%rsp)
    incl    48(%rsp)
    jmp     .Lr93_seg
.Lr93_emit:
    movl    40(%rsp), %ecx
    movq    24(%rsp), %rdi
    movslq  %ecx, %rcx
    movb    $0, (%rdi,%rcx)
    movl    %r15d, %eax
    leaq    s93_out(%rip), %rdx
    movq    %rdi, (%rdx,%rax,8)
    incl    %r15d
.Lr93_nc:
    incl    16(%rsp)
    jmp     .Lr93_lc
.Lr93_nb:
    incl    %ebp
    jmp     .Lr93_lb
.Lr93_na:
    incl    %ebx
    jmp     .Lr93_la
.Lr93_done:
    movl    %r15d, %eax
    movl    %eax, (%r13)
    leaq    s93_out(%rip), %rax
    addq    $56, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   restoreIpAddresses, .-restoreIpAddresses

    .section .note.GNU-stack,"",@progbits
