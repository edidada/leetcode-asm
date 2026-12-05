; LeetCode 3226. Number of Bit Changes to Make Two Integers Equal
; int minChanges(int n, int k)
; k 中为 1 的每一位在 n 中也必须为 1，否则不可能相等，返回 -1。
; 否则答案是 n 与 k 不同二进制位的个数，即 popcount(n XOR k)。
;
; System V AMD64 ABI: edi = n, esi = k, 返回值 eax

default rel

section .text
global minChanges
minChanges:
    mov     eax, edi
    not     eax
    and     eax, esi                    ; ~n & k
    test    eax, eax
    jnz     .impossible

    mov     eax, edi
    xor     eax, esi                    ; n ^ k
    xor     edx, edx                    ; popcount
.pop_loop:
    test    eax, eax
    je      .done
    mov     ecx, eax
    and     ecx, 1
    add     edx, ecx
    shr     eax, 1
    jmp     .pop_loop

.done:
    mov     eax, edx
    ret

.impossible:
    mov     eax, -1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
