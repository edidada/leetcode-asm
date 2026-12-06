; LeetCode 1884. Egg Drop With 2 Eggs and N Floors
; int twoEggDrop(int n)
; 用 k 次操作最多能覆盖 k(k+1)/2 层，找最小的 k 使该值不小于 n。
;
; System V AMD64 ABI: edi = n, 返回值 eax

default rel

section .text
global twoEggDrop
twoEggDrop:
    mov     eax, 1
.loop:
    mov     ecx, eax
    lea     edx, [rcx + 1]
    imul    ecx, edx
    shr     ecx, 1                  ; k(k+1)/2
    cmp     ecx, edi
    jge     .done
    inc     eax
    jmp     .loop
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
