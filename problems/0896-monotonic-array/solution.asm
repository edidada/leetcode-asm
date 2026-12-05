; LeetCode 896. Monotonic Array
; bool isMonotonic(int *nums, int numsSize)
; 同时维护“可能递增”和“可能递减”两个标志。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 al

default rel

section .text
global isMonotonic
isMonotonic:
    mov     edx, 1                  ; increasing possible
    mov     ecx, 1                  ; decreasing possible
    xor     eax, eax                ; index

.loop:
    cmp     eax, esi
    jge     .check
    test    eax, eax
    jz      .next
    mov     r8d, dword [rdi + rax*4]
    cmp     r8d, dword [rdi + rax*4 - 4]
    jg      .greater
    jl      .less
    jmp     .next

.greater:
    xor     ecx, ecx
    jmp     .next

.less:
    xor     edx, edx

.next:
    inc     eax
    jmp     .loop

.check:
    or      edx, ecx
    setne   al
    movzx   eax, al
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
