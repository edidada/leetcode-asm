; LeetCode 3542. Minimum Operations to Convert All Elements to Zero
; int minimumOperations(int *nums, int numsSize)
; 统计“比前一个元素严格更大”的次数（首个元素与 0 比较），每次这样的上升恰好多需要一次操作。
;
; System V AMD64 ABI

default rel

section .text
global minimumOperations
minimumOperations:
    xor     eax, eax
    xor     ecx, ecx
    xor     edx, edx
.loop:
    cmp     ecx, esi
    jge     .done
    mov     r8d, dword [rdi + rcx * 4]
    cmp     r8d, edx
    jle     .next
    inc     eax
.next:
    mov     edx, r8d
    inc     ecx
    jmp     .loop
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
