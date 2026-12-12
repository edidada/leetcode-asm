# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1405. Longest Happy String
    # char* longestDiverseString(int a, int b, int c)
    #
    # 每步贪心地在「不会造成连续三个相同」的字符里选剩余最多的那个。
    .bss
    .balign 16
cn05:
    .zero 4 * 4
ob05:
    .zero 100005 * 1
    .text
    .globl longestDiverseString
longestDiverseString:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $40, %rsp
    leaq cn05(%rip), %r8
    movl %edi, (%r8)
    movl %esi, 4(%r8)
    movl %edx, 8(%r8)
    leaq ob05(%rip), %r9
    xorl %r10d, %r10d  # 长度
.LlongestDiverseStringloop:
    movl $-1, %r11d  # 选中字符
    movl $-1, %r12d  # 对应剩余数
    xorl %ecx, %ecx
.LlongestDiverseStringtry:
    cmpl $3, %ecx
    jge .LlongestDiverseStringtried
    movl (%r8,%rcx,4), %eax
    testl %eax, %eax
    jle .LlongestDiverseStringnx
    # 是否会造成三个连续相同
    cmpl $2, %r10d
    jl .LlongestDiverseStringok
    movl %r10d, %edx
    subl $1, %edx
    movslq %edx, %rdx
    movzbl (%r9,%rdx,1), %edx
    subl $97, %edx
    cmpl %ecx, %edx
    jne .LlongestDiverseStringok
    movl %r10d, %edx
    subl $2, %edx
    movslq %edx, %rdx
    movzbl (%r9,%rdx,1), %edx
    subl $97, %edx
    cmpl %ecx, %edx
    je .LlongestDiverseStringnx
.LlongestDiverseStringok:
    cmpl %r12d, %eax
    jle .LlongestDiverseStringnx
    movl %eax, %r12d
    movl %ecx, %r11d
.LlongestDiverseStringnx:
    incl %ecx
    jmp .LlongestDiverseStringtry
.LlongestDiverseStringtried:
    testl %r11d, %r11d
    js .LlongestDiverseStringfin
    leal 97(%r11), %eax
    movslq %r10d, %rdx
    movb %al, (%r9,%rdx,1)
    incl %r10d
    movslq %r11d, %rdx
    decl (%r8,%rdx,4)
    jmp .LlongestDiverseStringloop
.LlongestDiverseStringfin:
    movslq %r10d, %rax
    movb $0, (%r9,%rax,1)
    movq %r9, %rax
    addq $40, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

