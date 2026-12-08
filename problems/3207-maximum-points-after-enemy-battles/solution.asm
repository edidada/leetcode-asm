; LeetCode 3207. Maximum Points After Enemy Battles
; long long maximumPoints(int *enemyEnergy, int enemyEnergySize, int currentEnergy)
; 最优策略：始终打最弱的敌人，并把其余敌人（从强到弱）转化为能量。
; 设最小能量为 mn，能量总和为 sum：
;   若 currentEnergy < mn，则无法开始，答案为 0；
;   否则答案为 (currentEnergy + sum - mn) / mn。

default rel

section .text
global maximumPoints
maximumPoints:
    test    esi, esi
    jle     .zero
    mov     ecx, 0x7fffffff         ; mn
    xor     r8d, r8d                ; sum (64 位)
    xor     eax, eax
.loop:
    cmp     eax, esi
    jge     .calc
    mov     r9d, dword [rdi + rax * 4]
    movsxd  r10, r9d
    add     r8, r10
    cmp     r9d, ecx
    jge     .next
    mov     ecx, r9d
.next:
    inc     eax
    jmp     .loop
.calc:
    cmp     edx, ecx
    jl      .zero
    movsxd  r10, ecx                ; mn
    movsxd  rax, edx                ; currentEnergy
    sub     r8, r10
    add     r8, rax
    mov     rax, r8
    cqo
    idiv    r10
    ret
.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
