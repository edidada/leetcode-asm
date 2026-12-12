; LeetCode 2543. Check if Point Is Reachable
; bool isReachable(int targetX, int targetY)
;
; (x,y) -> (x, y-x) / (x-y, y) / (2x, y) / (x, 2y)：gcd 只能乘以 2 或保持不变，
; 因此目标可达当且仅当 gcd(targetX, targetY) 是 2 的幂。

section .text
global isReachable
isReachable:
    mov     eax, edi
    mov     ecx, esi
.g:
    test    ecx, ecx
    jz      .gd
    xor     edx, edx
    div     ecx
    mov     eax, ecx
    mov     ecx, edx
    jmp     .g
.gd:
    ; eax = gcd
    test    eax, eax
    jz      .no
    mov     ecx, eax
    dec     ecx
    test    eax, ecx
    jnz     .no
    mov     eax, 1
    ret
.no:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
