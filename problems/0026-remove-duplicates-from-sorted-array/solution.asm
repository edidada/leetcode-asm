; LeetCode 26. Remove Duplicates from Sorted Array
; int removeDuplicates(int *nums, int numsSize)
; 快慢指针，把不同的元素依次写到前面。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global removeDuplicates
removeDuplicates:
    test    esi, esi
    jle     .zero
    mov     eax, 1                  ; write index / new length
    mov     ecx, 1                  ; read index

.loop:
    cmp     ecx, esi
    jge     .done
    mov     edx, dword [rdi + rcx*4]
    cmp     edx, dword [rdi + rax*4 - 4]
    je      .skip
    mov     dword [rdi + rax*4], edx
    inc     eax

.skip:
    inc     ecx
    jmp     .loop

.done:
    ret

.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
