# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 925. Long Pressed Name
    # bool isLongPressedName(char *name, char *typed)
    # 双指针：typed 中同一字符重复次数不得少于 name 中对应字符的重复次数。
    #
    # System V AMD64 ABI: rdi = name, rsi = typed
    .text
    .globl isLongPressedName
isLongPressedName:
    xorl %ecx, %ecx  # name 指针
    xorl %edx, %edx  # typed 指针
.LisLongPressedNameloop:
    movzbl (%rdi,%rcx,1), %eax
    testl %eax, %eax
    jz .LisLongPressedNamenameend
    movzbl (%rsi,%rdx,1), %r8d
    cmpl %r8d, %eax
    jne .LisLongPressedNameno
    # 统计 name 中该字符个数
    movl %ecx, %r9d
.LisLongPressedNamenrun:
    movzbl (%rdi,%r9,1), %eax
    cmpl %r8d, %eax
    jne .LisLongPressedNamenrunend
    incl %r9d
    jmp .LisLongPressedNamenrun
.LisLongPressedNamenrunend:
    movl %edx, %r10d
.LisLongPressedNametrun:
    movzbl (%rsi,%r10,1), %eax
    cmpl %r8d, %eax
    jne .LisLongPressedNametrunend
    incl %r10d
    jmp .LisLongPressedNametrun
.LisLongPressedNametrunend:
    movl %r10d, %eax
    subl %edx, %eax  # typed 连续个数
    movl %r9d, %r11d
    subl %ecx, %r11d  # name 连续个数
    cmpl %r11d, %eax
    jl .LisLongPressedNameno
    movl %r9d, %ecx
    movl %r10d, %edx
    jmp .LisLongPressedNameloop
.LisLongPressedNamenameend:
    cmpb $0, (%rsi,%rdx,1)
    jne .LisLongPressedNameno
    movl $1, %eax
    ret
.LisLongPressedNameno:
    xorl %eax, %eax
    ret
    .section .note.GNU-stack,"",@progbits

