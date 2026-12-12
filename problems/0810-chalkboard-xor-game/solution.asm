; LeetCode 810. Chalkboard XOR Game
; bool xorGame(int* nums, int numsSize)
;
; 结论：整体异或为 0，或元素个数为偶数时，先手必胜。

section .text
global xorGame
xorGame:
    xor     eax, eax
    xor     ecx, ecx
.l:
    cmp     ecx, esi
    jge     .d
    movsxd  rdx, ecx
    xor     eax, [rdi + rdx*4]
    inc     ecx
    jmp     .l
.d:
    test    eax, eax
    jz      .yes
    test    esi, 1
    jnz     .no
.yes:
    mov     eax, 1
    ret
.no:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits