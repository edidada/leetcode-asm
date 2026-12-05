; LeetCode 169. Majority Element
; int majorityElement(int *nums, int numsSize)
; Boyer-Moore 投票算法：不同元素互相抵消，剩下的就是多数元素。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global majorityElement
majorityElement:
    mov     eax, dword [rdi]        ; candidate
    xor     edx, edx                ; count
    xor     ecx, ecx

.loop:
    cmp     ecx, esi
    jge     .done
    mov     r8d, dword [rdi + rcx*4]
    test    edx, edx
    jnz     .compare
    mov     eax, r8d

.compare:
    cmp     r8d, eax
    jne     .decrement
    inc     edx
    jmp     .next

.decrement:
    dec     edx

.next:
    inc     ecx
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
