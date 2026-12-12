# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3561. Resulting String After Adjacent Removals
    # char *resultingString(char *s)
    # 用栈扫描：栈顶与当前字符在字母表上相邻（含 a/z 环绕）就弹出，否则入栈，栈内容即最终结果。
    #
    # System V AMD64 ABI
    .bss
    .balign 8
ra_buf:
    .zero 100002 * 1
    .text
    .globl resultingString
resultingString:
    leaq ra_buf(%rip), %r8
    xorl %ecx, %ecx
    xorl %edx, %edx
.LresultingStringloop:
    movzbl (%rdi,%rdx,1), %eax
    testb %al, %al
    jz .LresultingStringdone
    testl %ecx, %ecx
    jz .LresultingStringpush
    movzbl -1(%r8,%rcx,1), %r9d
    movl %eax, %r10d
    subl %r9d, %r10d
    cmpl $1, %r10d
    je .LresultingStringpop
    cmpl $-1, %r10d
    je .LresultingStringpop
    cmpl $25, %r10d
    je .LresultingStringpop
    cmpl $-25, %r10d
    je .LresultingStringpop
.LresultingStringpush:
    movb %al, (%r8,%rcx,1)
    incl %ecx
    incl %edx
    jmp .LresultingStringloop
.LresultingStringpop:
    decl %ecx
    incl %edx
    jmp .LresultingStringloop
.LresultingStringdone:
    movb $0, (%r8,%rcx,1)
    movq %r8, %rax
    ret
    .section .note.GNU-stack,"",@progbits

