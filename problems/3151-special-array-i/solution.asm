; LeetCode 3151. Special Array I
; bool isArraySpecial(int *nums, int numsSize)
; 检查每一对相邻元素是否奇偶性不同。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 al

default rel

section .text
global isArraySpecial
isArraySpecial:
    mov     eax, 1                      ; assume special
    mov     ecx, 1
.loop:
    cmp     ecx, esi
    jge     .done
    mov     edx, dword [rdi + rcx*4]
    mov     r8d, dword [rdi + rcx*4 - 4]
    xor     edx, r8d
    test    edx, 1                      ; parity differs?
    jz      .not_special
    inc     ecx
    jmp     .loop

.not_special:
    xor     eax, eax
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
