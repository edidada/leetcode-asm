; LeetCode 3264. Final Array State After K Multiplication Operations I
; int *getFinalState(int *nums, int numsSize, int k, int multiplier, int *returnSize)
; 重复 k 次：找到最小值（相同取最靠前的下标），将其乘以 multiplier。
; 先复制到静态数组，返回该数组。
;
; System V AMD64 ABI:
;   rdi = nums, esi = numsSize, edx = k, ecx = multiplier, r8 = returnSize

default rel

section .bss
final_state_buf:
    resd 100

section .text
global getFinalState
getFinalState:
    lea     r9, [rel final_state_buf]
    mov     dword [r8], esi             ; *returnSize = numsSize

    xor     r11d, r11d
.copy:
    cmp     r11d, esi
    jge     .ops_init
    mov     eax, dword [rdi + r11*4]
    mov     dword [r9 + r11*4], eax
    inc     r11d
    jmp     .copy

.ops_init:
    xor     r11d, r11d                  ; operation counter
.op_loop:
    cmp     r11d, edx
    jge     .done

    xor     edi, edi                    ; best index = 0
    mov     eax, dword [r9]             ; best value
    mov     r8d, 1                      ; j = 1
.find:
    cmp     r8d, esi
    jge     .found
    cmp     dword [r9 + r8*4], eax
    jge     .not_better
    mov     eax, dword [r9 + r8*4]
    mov     edi, r8d
.not_better:
    inc     r8d
    jmp     .find

.found:
    imul    eax, ecx                    ; min * multiplier
    mov     dword [r9 + rdi*4], eax
    inc     r11d
    jmp     .op_loop

.done:
    mov     rax, r9
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
