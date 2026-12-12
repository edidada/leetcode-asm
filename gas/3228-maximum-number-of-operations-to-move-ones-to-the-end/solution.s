# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3228. Maximum Number of Operations to Move Ones to the End
    # int maxOperations(char *s)
    # 每个连续的 0 段结束（下一个字符是 1 或字符串结束）时，
    # 此前出现过的每个 1 都可以依次跨过这一整段 0，贡献“此前 1 的个数”次操作。
    .text
    .globl maxOperations
maxOperations:
    xorl %eax, %eax  # 已见到的 1 的数量
    xorl %edx, %edx  # 操作总数
    xorl %ecx, %ecx  # 下标
.LmaxOperationsloop:
    movzbl (%rdi,%rcx,1), %r8d
    testb %r8b, %r8b
    jz .LmaxOperationsdone
    cmpb $49, %r8b
    jne .LmaxOperationszero
    incl %eax
    jmp .LmaxOperationsnext
.LmaxOperationszero:
    movzbl 1(%rdi,%rcx,1), %r9d
    testb %r9b, %r9b
    jz .LmaxOperationsadd_run
    cmpb $49, %r9b
    jne .LmaxOperationsnext
.LmaxOperationsadd_run:
    addl %eax, %edx
.LmaxOperationsnext:
    incl %ecx
    jmp .LmaxOperationsloop
.LmaxOperationsdone:
    movl %edx, %eax
    ret
    .section .note.GNU-stack,"",@progbits

