# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3582. Generate Tag for Video Caption
    # char *generateTag(char *caption)
    # 按空格切词，首词全小写、其余词仅首字母大写，拼接后加 #，并截断到 100 个字符。
    #
    # System V AMD64 ABI
    .bss
    .balign 8
gt_out:
    .zero 128 * 1
    .text
    .globl generateTag
generateTag:
    leaq gt_out(%rip), %r8
    movb $35, (%r8)
    movl $1, %ecx
    xorl %edx, %edx
    xorl %r9d, %r9d
    movl $1, %r10d
.LgenerateTagscan:
    cmpl $100, %ecx
    jge .LgenerateTagdone
    movzbl (%rdi,%rdx,1), %eax
    testb %al, %al
    jz .LgenerateTagdone
    incl %edx
    cmpb $32, %al
    jne .LgenerateTagchar
    movl $1, %r10d
    jmp .LgenerateTagscan
.LgenerateTagchar:
    cmpb $65, %al
    jl .LgenerateTagstore
    cmpb $90, %al
    jg .LgenerateTagmaybe_lower
    testl %r10d, %r10d
    jz .LgenerateTagto_lower
    testl %r9d, %r9d
    jz .LgenerateTagto_lower
    jmp .LgenerateTagstore
.LgenerateTagmaybe_lower:
    cmpb $97, %al
    jl .LgenerateTagstore
    cmpb $122, %al
    jg .LgenerateTagstore
    testl %r10d, %r10d
    jz .LgenerateTagstore
    testl %r9d, %r9d
    jz .LgenerateTagstore
    subb $32, %al
    jmp .LgenerateTagstore
.LgenerateTagto_lower:
    addb $32, %al
.LgenerateTagstore:
    movb %al, (%r8,%rcx,1)
    incl %ecx
    testl %r10d, %r10d
    jz .LgenerateTagscan
    movl $0, %r10d
    incl %r9d
    jmp .LgenerateTagscan
.LgenerateTagdone:
    movb $0, (%r8,%rcx,1)
    movq %r8, %rax
    ret
    .section .note.GNU-stack,"",@progbits

