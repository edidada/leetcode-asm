; LeetCode 1217. Minimum Cost to Move Chips to The Same Position
; int minCostToMoveChips(int* position, int positionSize)
;
; 移动 2 格免费、移动 1 格花 1。所以奇偶内部可任意免费聚合，
; 答案 = min(奇数个数, 偶数个数)。

section .text
global minCostToMoveChips
minCostToMoveChips:
    xor     eax, eax                  ; 偶数计数
    xor     ecx, ecx                  ; 奇数计数
    xor     edx, edx
.l:
    cmp     edx, esi
    jge     .d
    movsxd  r8, edx
    mov     r8d, [rdi + r8*4]
    test    r8d, 1
    jnz     .odd
    inc     eax
    jmp     .n
.odd:
    inc     ecx
.n:
    inc     edx
    jmp     .l
.d:
    cmp     eax, ecx
    jle     .ret
    mov     eax, ecx
.ret:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits