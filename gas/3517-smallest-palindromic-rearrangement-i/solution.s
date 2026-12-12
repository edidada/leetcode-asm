# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3517. Smallest Palindromic Rearrangement I
    # char *smallestPalindrome(char *s)
    # 统计字符频次。若奇数频次字符超过 1 个则无法构成回文，返回空串；
    # 否则把每个字符的一半按升序放入前半部分，补上中心字符，再镜像后半部分。
    #
    # System V AMD64 ABI: rdi = s
    .bss
    .balign 4
sp_cnt:
    .zero 26 * 4
    .balign 1
sp_buf:
    .zero 100005 * 1
    .text
    .globl smallestPalindrome
smallestPalindrome:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # s
    leaq sp_buf(%rip), %r13
    leaq sp_cnt(%rip), %r14
    # 清空缓冲区与计数数组
    xorl %ecx, %ecx
.LsmallestPalindromeclr_buf:
    movb $0, (%r13,%rcx,1)
    incl %ecx
    cmpl $100005, %ecx
    jl .LsmallestPalindromeclr_buf
    xorl %ecx, %ecx
.LsmallestPalindromeclr_cnt:
    cmpl $26, %ecx
    jge .LsmallestPalindromeclr_done
    movl $0, (%r14,%rcx,4)
    incl %ecx
    jmp .LsmallestPalindromeclr_cnt
.LsmallestPalindromeclr_done:
    # 长度与频次
    xorl %r15d, %r15d
.LsmallestPalindromelen:
    movzbl (%r12,%r15,1), %eax
    testl %eax, %eax
    jz .LsmallestPalindromelen_done
    subl $97, %eax
    addl $1, (%r14,%rax,4)
    incl %r15d
    jmp .LsmallestPalindromelen
.LsmallestPalindromelen_done:
    # 奇数频次字符个数
    xorl %ebx, %ebx
    xorl %ecx, %ecx
.LsmallestPalindromechk:
    cmpl $26, %ecx
    jge .LsmallestPalindromechk_done
    movl (%r14,%rcx,4), %eax
    testl $1, %eax
    jz .LsmallestPalindromechk_next
    incl %ebx
.LsmallestPalindromechk_next:
    incl %ecx
    jmp .LsmallestPalindromechk
.LsmallestPalindromechk_done:
    cmpl $1, %ebx
    jle .LsmallestPalindromebuild
    movb $0, (%r13)
    movq %r13, %rax
    jmp .LsmallestPalindromeret
.LsmallestPalindromebuild:
    movl %r15d, %r8d
    shrl $1, %r8d  # 前半长度
    xorl %ecx, %ecx  # 字符
    xorl %r9d, %r9d  # 位置
.LsmallestPalindromehalf:
    cmpl $26, %ecx
    jge .LsmallestPalindromehalf_done
    movl (%r14,%rcx,4), %eax
    shrl $1, %eax
.LsmallestPalindromehrep:
    testl %eax, %eax
    jz .LsmallestPalindromehnext
    leal 97(%rcx), %edx
    movb %dl, (%r13,%r9,1)
    incl %r9d
    decl %eax
    jmp .LsmallestPalindromehrep
.LsmallestPalindromehnext:
    incl %ecx
    jmp .LsmallestPalindromehalf
.LsmallestPalindromehalf_done:
    # 中心字符
    xorl %ecx, %ecx
.LsmallestPalindromecenter:
    cmpl $26, %ecx
    jge .LsmallestPalindromemirror_start
    movl (%r14,%rcx,4), %eax
    testl $1, %eax
    jz .LsmallestPalindromecnext
    leal 97(%rcx), %edx
    movb %dl, (%r13,%r8,1)
.LsmallestPalindromecnext:
    incl %ecx
    jmp .LsmallestPalindromecenter
.LsmallestPalindromemirror_start:
    xorl %ecx, %ecx
.LsmallestPalindromemirror:
    cmpl %r8d, %ecx
    jge .LsmallestPalindrometerm
    movb (%r13,%rcx,1), %al
    movl %r15d, %edx
    decl %edx
    subl %ecx, %edx
    movslq %edx, %rdx
    movb %al, (%r13,%rdx,1)
    incl %ecx
    jmp .LsmallestPalindromemirror
.LsmallestPalindrometerm:
    movslq %r15d, %rax
    movb $0, (%r13,%rax,1)
    movq %r13, %rax
.LsmallestPalindromeret:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

