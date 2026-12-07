; LeetCode 201. Bitwise AND of Numbers Range
; int rangeBitwiseAnd(int left, int right)
; 右移求公共前缀，再左移复位。
;
; System V AMD64 ABI: edi = left, esi = right

default rel

section .text
global rangeBitwiseAnd
rangeBitwiseAnd:
    mov     eax, edi
    xor     ecx, ecx
.loop:
    cmp     eax, esi
    je      .done
    shr     eax, 1
    shr     esi, 1
    inc     ecx
    jmp     .loop
.done:
    shl     eax, cl
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
