; LeetCode 779. K-th Symbol in Grammar
; int kthGrammar(int n, int k)
;
; 第 n 行第 k 个（k 从 1 开始）等于 popcount(k-1) 的奇偶性。

section .text
global kthGrammar
kthGrammar:
    lea     eax, [rsi - 1]
    xor     ecx, ecx
.cnt:
    test    eax, eax
    jz      .done
    mov     edx, eax
    and     edx, 1
    add     ecx, edx
    shr     eax, 1
    jmp     .cnt
.done:
    and     ecx, 1
    mov     eax, ecx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits