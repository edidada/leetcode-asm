; LeetCode 3688. Bitwise OR of Even Numbers in an Array
; int evenNumberBitwiseORs(int *nums, int numsSize)
; 遍历数组，只把偶数按位或到结果中。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global evenNumberBitwiseORs
evenNumberBitwiseORs:
    xor     eax, eax                ; result = 0
    xor     ecx, ecx                ; i = 0

.loop:
    cmp     ecx, esi
    jge     .done
    mov     edx, dword [rdi + rcx*4]
    test    dl, 1                   ; 最低位为 1 则是奇数
    jnz     .skip
    or      eax, edx

.skip:
    inc     ecx
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
