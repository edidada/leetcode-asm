# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3992. Rearrange String to Avoid Character Pair
    # char *rearrangeString(char *s, char x, char y)
    # 要求所有 y 都在所有 x 之前：先输出全部 y，再输出其余非 x 字符，最后输出全部 x。
    #
    # System V AMD64 ABI: rdi = s, sil = x, dl = y
    .bss
    .balign 8
rs_buf:
    .zero 10005 * 1
    .text
    .globl rearrangeString
rearrangeString:
    pushq %rbx
    pushq %rbp
    pushq %r12
    movq %rdi, %r12  # s
    movzbl %sil, %ebp  # x
    movzbl %dl, %ebx  # y
    leaq rs_buf(%rip), %r8
    xorl %r9d, %r9d  # 输出长度
    # 第一遍：输出所有 y
    xorl %ecx, %ecx
.LrearrangeStringp1:
    movzbl (%r12,%rcx,1), %eax
    testl %eax, %eax
    jz .LrearrangeStringp2init
    cmpl %ebx, %eax
    jne .LrearrangeStringp1next
    movslq %r9d, %rdx
    movb %al, (%r8,%rdx,1)
    incl %r9d
.LrearrangeStringp1next:
    incl %ecx
    jmp .LrearrangeStringp1
    # 第二遍：输出非 x 且非 y
.LrearrangeStringp2init:
    xorl %ecx, %ecx
.LrearrangeStringp2:
    movzbl (%r12,%rcx,1), %eax
    testl %eax, %eax
    jz .LrearrangeStringp3init
    cmpl %ebp, %eax
    je .LrearrangeStringp2next
    cmpl %ebx, %eax
    je .LrearrangeStringp2next
    movslq %r9d, %rdx
    movb %al, (%r8,%rdx,1)
    incl %r9d
.LrearrangeStringp2next:
    incl %ecx
    jmp .LrearrangeStringp2
    # 第三遍：输出所有 x
.LrearrangeStringp3init:
    xorl %ecx, %ecx
.LrearrangeStringp3:
    movzbl (%r12,%rcx,1), %eax
    testl %eax, %eax
    jz .LrearrangeStringdone
    cmpl %ebp, %eax
    jne .LrearrangeStringp3next
    movslq %r9d, %rdx
    movb %al, (%r8,%rdx,1)
    incl %r9d
.LrearrangeStringp3next:
    incl %ecx
    jmp .LrearrangeStringp3
.LrearrangeStringdone:
    movslq %r9d, %rax
    movb $0, (%r8,%rax,1)
    movq %r8, %rax
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

