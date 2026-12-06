; LeetCode 1823. Find the Winner of the Circular Game
; int findTheWinner(int n, int k)
; 约瑟夫环递推：f(1) = 0，f(i) = (f(i-1) + k) % i，最后加 1。
;
; System V AMD64 ABI: edi = n, esi = k

default rel

section .text
global findTheWinner
findTheWinner:
    xor     eax, eax                ; res = 0
    mov     ecx, 2                  ; i = 2
.loop:
    cmp     ecx, edi
    jg      .done
    add     eax, esi
    xor     edx, edx
    div     ecx                     ; eax = (res + k) / i, edx = 余数
    mov     eax, edx
    inc     ecx
    jmp     .loop
.done:
    inc     eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
