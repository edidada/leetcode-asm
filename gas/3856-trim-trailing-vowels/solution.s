# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3856. Trim Trailing Vowels
    # char *trimTrailingVowels(char *s)
    # 从末尾开始把连续的元音全部截掉，遇到非元音就停。
    #
    # System V AMD64 ABI: rdi = s
    .text
    .globl trimTrailingVowels
trimTrailingVowels:
    movq %rdi, %rax  # 返回原指针
    xorl %ecx, %ecx
.LtrimTrailingVowelslen:
    cmpb $0, (%rdi,%rcx,1)
    je .LtrimTrailingVowelstrim
    incl %ecx
    jmp .LtrimTrailingVowelslen
.LtrimTrailingVowelstrim:
    testl %ecx, %ecx
    jz .LtrimTrailingVowelsfin
    movslq %ecx, %rdx
    movzbl -1(%rdi,%rdx,1), %esi
    cmpl $97, %esi
    je .LtrimTrailingVowelscut
    cmpl $101, %esi
    je .LtrimTrailingVowelscut
    cmpl $105, %esi
    je .LtrimTrailingVowelscut
    cmpl $111, %esi
    je .LtrimTrailingVowelscut
    cmpl $117, %esi
    je .LtrimTrailingVowelscut
    jmp .LtrimTrailingVowelsfin
.LtrimTrailingVowelscut:
    decl %ecx
    movslq %ecx, %rdx
    movb $0, (%rdi,%rdx,1)
    jmp .LtrimTrailingVowelstrim
.LtrimTrailingVowelsfin:
    ret
    .section .note.GNU-stack,"",@progbits

