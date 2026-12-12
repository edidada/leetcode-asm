# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3307. Find the K-th Character in String Game II
    # char kthCharacter(long long k, int *operations, int operationsSize)
    # 从最后一次操作倒推：第 i 次操作把长度翻倍，后半段由该操作生成。
    # 若 k 落在后半段则减去一半，并在 operations[i] == 1 时累加字符偏移。
    #
    # System V AMD64 ABI: rdi = k, rsi = operations, edx = operationsSize
    .text
    .globl kthCharacter
kthCharacter:
    xorl %eax, %eax  # 字符偏移
    movl %edx, %ecx
    decl %ecx  # i = operationsSize - 1
.LkthCharacterloop:
    testl %ecx, %ecx
    js .LkthCharacterdone
    cmpl $62, %ecx
    ja .LkthCharacternext  # 2^i 已超过 k 的上界，必然落在前半段
    movq $1, %r8
    shlq %cl, %r8  # half = 1 << i
    cmpq %r8, %rdi
    jle .LkthCharacternext
    subq %r8, %rdi  # 进入后半段
    cmpl $0, (%rsi,%rcx,4)
    je .LkthCharacternext
    incl %eax
    cmpq $1, %rdi
    je .LkthCharacterdone
.LkthCharacternext:
    decl %ecx
    jmp .LkthCharacterloop
.LkthCharacterdone:
    movl $26, %ecx
    xorl %edx, %edx
    divl %ecx
    leal 97(%rdx), %eax
    ret
    .section .note.GNU-stack,"",@progbits

