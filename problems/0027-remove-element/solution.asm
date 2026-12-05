; LeetCode 27. Remove Element
; int removeElement(int *nums, int numsSize, int val)
; 快慢指针，保留所有不等于 val 的元素。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = val

default rel

section .text
global removeElement
removeElement:
    xor     eax, eax                ; write index
    xor     ecx, ecx                ; read index

.loop:
    cmp     ecx, esi
    jge     .done
    mov     r8d, dword [rdi + rcx*4]
    cmp     r8d, edx
    je      .skip
    mov     dword [rdi + rax*4], r8d
    inc     eax

.skip:
    inc     ecx
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
