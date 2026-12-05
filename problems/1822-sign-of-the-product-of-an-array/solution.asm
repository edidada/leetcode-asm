; LeetCode 1822. Sign of the Product of an Array
; int arraySign(int *nums, int numsSize)
; 乘积的符号由负数的个数决定；出现 0 时乘积为 0。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global arraySign
arraySign:
    xor     eax, eax                ; 负数个数的奇偶性
    xor     ecx, ecx

.loop:
    cmp     ecx, esi
    jge     .done
    mov     edx, dword [rdi + rcx*4]
    test    edx, edx
    jz      .zero
    jns     .next
    xor     eax, 1

.next:
    inc     ecx
    jmp     .loop

.done:
    test    eax, eax
    jz      .positive
    mov     eax, -1
    ret

.positive:
    mov     eax, 1
    ret

.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
