# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3304. Find the K-th Character in String Game I
    # char kthCharacter(int k)
    # 从 "a" 开始，每次把「每个字符 +1」追加到串尾，返回第 k 个字符。
    #
    # System V AMD64 ABI: edi = k, 返回值 al
    .bss
char_buf:
    .zero 1024 * 1
    .text
    .globl kthCharacter
kthCharacter:
    leaq char_buf(%rip), %r9
    movb $97, (%r9)
    movl $1, %ecx  # 当前串长度
.LkthCharactergrow:
    cmpl %edi, %ecx
    jge .LkthCharacterdone
    xorl %edx, %edx
.LkthCharactercopy:
    cmpl %ecx, %edx
    jge .LkthCharactercopied
    movb (%r9,%rdx,1), %al
    incb %al
    movl %edx, %r8d
    addl %ecx, %r8d
    movb %al, (%r9,%r8,1)
    incl %edx
    jmp .LkthCharactercopy
.LkthCharactercopied:
    addl %ecx, %ecx  # 长度翻倍
    jmp .LkthCharactergrow
.LkthCharacterdone:
    leal -1(%rdi), %eax
    movzbl (%r9,%rax,1), %eax
    ret
    .section .note.GNU-stack,"",@progbits

