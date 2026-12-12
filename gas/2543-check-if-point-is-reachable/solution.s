# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2543. Check if Point Is Reachable
    # bool isReachable(int targetX, int targetY)
    #
    # (x,y) -> (x, y-x) / (x-y, y) / (2x, y) / (x, 2y)：gcd 只能乘以 2 或保持不变，
    # 因此目标可达当且仅当 gcd(targetX, targetY) 是 2 的幂。
    .text
    .globl isReachable
isReachable:
    movl %edi, %eax
    movl %esi, %ecx
.LisReachableg:
    testl %ecx, %ecx
    jz .LisReachablegd
    xorl %edx, %edx
    divl %ecx
    movl %ecx, %eax
    movl %edx, %ecx
    jmp .LisReachableg
.LisReachablegd:
    # eax = gcd
    testl %eax, %eax
    jz .LisReachableno
    movl %eax, %ecx
    decl %ecx
    testl %ecx, %eax
    jnz .LisReachableno
    movl $1, %eax
    ret
.LisReachableno:
    xorl %eax, %eax
    ret
    .section .note.GNU-stack,"",@progbits

