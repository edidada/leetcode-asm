# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2531. Make Number of Distinct Characters Equal
    # bool isItPossible(char* word1, char* word2)
    #
    # 统计两串每个字母的出现次数，枚举交换的字母对，检查交换后去重字符数是否相等。
    .bss
c1:
    .zero 32 * 4
c2:
    .zero 32 * 4
    .text
    .globl isItPossible
isItPossible:
    pushq %rbx
    pushq %r12
    movq %rdi, %rbx
    movq %rsi, %r12
    leaq c1(%rip), %r8
    xorl %ecx, %ecx
.LisItPossiblez:
    cmpl $64, %ecx
    jge .LisItPossiblezd
    movl $0, (%r8,%rcx,4)
    incl %ecx
    jmp .LisItPossiblez
.LisItPossiblezd:
    # 统计 word1
    xorl %ecx, %ecx
.LisItPossibles1:
    movzbl (%rbx,%rcx,1), %eax
    testl %eax, %eax
    jz .LisItPossibles1d
    subl $97, %eax
    movslq %eax, %rdx
    incl (%r8,%rdx,4)
    incl %ecx
    jmp .LisItPossibles1
.LisItPossibles1d:
    # 统计 word2
    leaq c2(%rip), %r8
    xorl %ecx, %ecx
.LisItPossibles2:
    movzbl (%r12,%rcx,1), %eax
    testl %eax, %eax
    jz .LisItPossibles2d
    subl $97, %eax
    movslq %eax, %rdx
    incl (%r8,%rdx,4)
    incl %ecx
    jmp .LisItPossibles2
.LisItPossibles2d:
    # 去重个数
    leaq c1(%rip), %r8
    leaq c2(%rip), %r9
    xorl %r10d, %r10d  # d1
    xorl %r11d, %r11d  # d2
    xorl %ecx, %ecx
.LisItPossibledc:
    cmpl $26, %ecx
    jge .LisItPossibledcd
    movslq %ecx, %rdx
    cmpl $0, (%r8,%rdx,4)
    je .LisItPossiblea1
    incl %r10d
.LisItPossiblea1:
    cmpl $0, (%r9,%rdx,4)
    je .LisItPossiblea2
    incl %r11d
.LisItPossiblea2:
    incl %ecx
    jmp .LisItPossibledc
.LisItPossibledcd:
    # 枚举 a in c1, b in c2
    xorl %ecx, %ecx  # a
.LisItPossibleea:
    cmpl $26, %ecx
    jge .LisItPossibleno
    movslq %ecx, %rdx
    cmpl $0, (%r8,%rdx,4)
    je .LisItPossiblenea
    xorl %ebx, %ebx  # b
.LisItPossibleeb:
    cmpl $26, %ebx
    jge .LisItPossiblenea
    movslq %ebx, %rdx
    cmpl $0, (%r9,%rdx,4)
    je .LisItPossibleneb
    # n1 = d1 - (cnt1[a]==1) + (cnt1[b]==0)
    movl %r10d, %eax
    movslq %ecx, %rdx
    cmpl $1, (%r8,%rdx,4)
    jne .LisItPossiblen1a
    decl %eax
.LisItPossiblen1a:
    movslq %ebx, %rdx
    cmpl $0, (%r8,%rdx,4)
    jne .LisItPossiblen1b
    incl %eax
.LisItPossiblen1b:
    # n2 = d2 - (cnt2[b]==1) + (cnt2[a]==0)
    movl %r11d, %edx
    movslq %ebx, %rsi
    cmpl $1, (%r9,%rsi,4)
    jne .LisItPossiblen2a
    decl %edx
.LisItPossiblen2a:
    movslq %ecx, %rsi
    cmpl $0, (%r9,%rsi,4)
    jne .LisItPossiblen2b
    incl %edx
.LisItPossiblen2b:
    cmpl %edx, %eax
    je .LisItPossibleyes
.LisItPossibleneb:
    incl %ebx
    jmp .LisItPossibleeb
.LisItPossiblenea:
    incl %ecx
    jmp .LisItPossibleea
.LisItPossibleyes:
    movl $1, %eax
    jmp .LisItPossibleret
.LisItPossibleno:
    xorl %eax, %eax
.LisItPossibleret:
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

