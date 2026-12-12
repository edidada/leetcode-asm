# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3662. Filter Characters by Frequency
    # char *filterCharacters(char *s, int k)
    # 先统计 26 个字母的出现次数，再按原顺序保留出现次数小于 k 的字符。
    #
    # System V AMD64 ABI
    .bss
    .balign 8
fc_cnt:
    .zero 26 * 4
fc_out:
    .zero 1024 * 1
    .text
    .globl filterCharacters
filterCharacters:
    leaq fc_cnt(%rip), %r8
    xorl %ecx, %ecx
.LfilterCharacterszero:
    cmpl $26, %ecx
    jge .LfilterCharacterscount
    movl $0, (%r8,%rcx,4)
    incl %ecx
    jmp .LfilterCharacterszero
.LfilterCharacterscount:
    xorl %ecx, %ecx
.LfilterCharacterscount_loop:
    movzbl (%rdi,%rcx,1), %eax
    testb %al, %al
    jz .LfilterCharactersbuild
    subl $97, %eax
    incl (%r8,%rax,4)
    incl %ecx
    jmp .LfilterCharacterscount_loop
.LfilterCharactersbuild:
    leaq fc_out(%rip), %r9
    xorl %ecx, %ecx
    xorl %edx, %edx
.LfilterCharactersbuild_loop:
    movzbl (%rdi,%rcx,1), %eax
    testb %al, %al
    jz .LfilterCharactersdone
    movl %eax, %r10d
    subl $97, %r10d
    cmpl %esi, (%r8,%r10,4)
    jge .LfilterCharactersbuild_next
    movb %al, (%r9,%rdx,1)
    incl %edx
.LfilterCharactersbuild_next:
    incl %ecx
    jmp .LfilterCharactersbuild_loop
.LfilterCharactersdone:
    movb $0, (%r9,%rdx,1)
    movq %r9, %rax
    ret
    .section .note.GNU-stack,"",@progbits

