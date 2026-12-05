; LeetCode 3285. Find Indices of Stable Mountains
; int *stableMountains(int *height, int heightSize, int threshold, int *returnSize)
; 山 i（i >= 1）是稳定的当且仅当 height[i-1] > threshold。
; 结果写入静态数组。
;
; System V AMD64 ABI:
;   rdi = height, esi = heightSize, edx = threshold, rcx = returnSize

default rel

section .bss
stable_buf:
    resd 100

section .text
global stableMountains
stableMountains:
    lea     r8, [rel stable_buf]
    xor     eax, eax                    ; result count
    mov     dword [rcx], 0
    mov     r9d, 1                      ; i = 1

.loop:
    cmp     r9d, esi
    jge     .done
    mov     r10d, dword [rdi + r9*4 - 4] ; height[i - 1]
    cmp     r10d, edx
    jle     .next
    mov     dword [r8 + rax*4], r9d
    inc     eax
.next:
    inc     r9d
    jmp     .loop

.done:
    mov     dword [rcx], eax
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
