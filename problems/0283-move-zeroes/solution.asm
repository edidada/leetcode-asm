; LeetCode 283. Move Zeroes
; void moveZeroes(int *nums, int numsSize)
; 双指针：非零元素前移，最后把剩余位置清零。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .text
global moveZeroes
moveZeroes:
    xor     eax, eax                ; write index
    xor     ecx, ecx                ; read index

.loop:
    cmp     ecx, esi
    jge     .fill
    mov     edx, dword [rdi + rcx*4]
    test    edx, edx
    jz      .skip
    mov     dword [rdi + rax*4], edx
    inc     eax

.skip:
    inc     ecx
    jmp     .loop

.fill:
    cmp     eax, esi
    jge     .done
    mov     dword [rdi + rax*4], 0
    inc     eax
    jmp     .fill

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
