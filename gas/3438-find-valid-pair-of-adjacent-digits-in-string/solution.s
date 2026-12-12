# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3438. Find Valid Pair of Adjacent Digits in String
    # char *findValidPair(char *s)
    # 先统计每个数字出现次数，再扫描相邻字符：两者不同，且各自出现次数
    # 恰好等于该数字本身时即为答案。结果写入静态缓冲区。
    #
    # System V AMD64 ABI: rdi = s, 返回值 rax
    .bss
    .balign 4
digit_counts:
    .zero 10 * 4
pair_buffer:
    .zero 3 * 1
    .text
    .globl findValidPair
findValidPair:
    leaq digit_counts(%rip), %r8
    xorl %ecx, %ecx
.LfindValidPairzero:
    movl $0, (%r8,%rcx,4)
    incl %ecx
    cmpl $10, %ecx
    jl .LfindValidPairzero
    xorl %ecx, %ecx
.LfindValidPaircount:
    movzbl (%rdi,%rcx,1), %eax
    testl %eax, %eax
    je .LfindValidPairscan
    subl $48, %eax
    incl (%r8,%rax,4)
    incl %ecx
    jmp .LfindValidPaircount
.LfindValidPairscan:
    xorl %ecx, %ecx
.LfindValidPairpair:
    movzbl (%rdi,%rcx,1), %eax
    testl %eax, %eax
    je .LfindValidPairnone
    movzbl 1(%rdi,%rcx,1), %edx
    testl %edx, %edx
    je .LfindValidPairnone
    cmpl %edx, %eax
    je .LfindValidPairnext  # 两个数字必须不同
    subl $48, %eax
    subl $48, %edx
    cmpl %eax, (%r8,%rax,4)
    jne .LfindValidPairnext
    cmpl %edx, (%r8,%rdx,4)
    jne .LfindValidPairnext
    leaq pair_buffer(%rip), %r9  # 构造结果
    addl $48, %eax
    addl $48, %edx
    movb %al, (%r9)
    movb %dl, 1(%r9)
    movb $0, 2(%r9)
    movq %r9, %rax
    ret
.LfindValidPairnext:
    incl %ecx
    jmp .LfindValidPairpair
.LfindValidPairnone:
    leaq pair_buffer(%rip), %rax
    movb $0, (%rax)
    ret
    .section .note.GNU-stack,"",@progbits

