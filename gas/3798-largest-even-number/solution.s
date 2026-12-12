# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3798. Largest Even Number
    # char *largestEvenNumber(char *s)
    # 偶数必须以 2 结尾，保留到最后一个字符 '2' 的前缀即为最大偶数；没有 '2' 时返回空串。
    #
    # System V AMD64 ABI
    .bss
    .balign 8
le_out:
    .zero 128 * 1
    .text
    .globl largestEvenNumber
largestEvenNumber:
    leaq le_out(%rip), %r8
    movb $0, (%r8)
    xorl %ecx, %ecx
    movl $-1, %r9d
.LlargestEvenNumberscan:
    movzbl (%rdi,%rcx,1), %eax
    testb %al, %al
    jz .LlargestEvenNumberscan_done
    cmpb $50, %al
    jne .LlargestEvenNumberscan_next
    movl %ecx, %r9d
.LlargestEvenNumberscan_next:
    incl %ecx
    jmp .LlargestEvenNumberscan
.LlargestEvenNumberscan_done:
    cmpl $0, %r9d
    jl .LlargestEvenNumberdone
    xorl %ecx, %ecx
.LlargestEvenNumbercopy:
    cmpl %r9d, %ecx
    jg .LlargestEvenNumberterm
    movb (%rdi,%rcx,1), %al
    movb %al, (%r8,%rcx,1)
    incl %ecx
    jmp .LlargestEvenNumbercopy
.LlargestEvenNumberterm:
    movb $0, (%r8,%rcx,1)
.LlargestEvenNumberdone:
    movq %r8, %rax
    ret
    .section .note.GNU-stack,"",@progbits

