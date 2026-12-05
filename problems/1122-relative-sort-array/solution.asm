; LeetCode 1122. Relative Sort Array
; int *relativeSortArray(int *arr1, int arr1Size, int *arr2, int arr2Size,
;                        int *returnSize)
; 先统计 arr1 中每个值出现的次数，再按 arr2 的顺序输出，
; 最后把剩余的值按升序输出。
;
; System V AMD64 ABI: rdi = arr1, esi = arr1Size, rdx = arr2,
;                     ecx = arr2Size, r8 = returnSize

default rel

section .bss
align 4
relative_sort_count:
    resd 1001
align 4
relative_sort_result:
    resd 1000

section .text
global relativeSortArray
relativeSortArray:
    lea     r9, [rel relative_sort_count]
    xor     eax, eax
.clear:
    cmp     eax, 1001
    jge     .count_init
    mov     dword [r9 + rax*4], 0
    inc     eax
    jmp     .clear

.count_init:
    xor     r10d, r10d
.count:
    cmp     r10d, esi
    jge     .emit_arr2_init
    mov     eax, dword [rdi + r10*4]
    inc     dword [r9 + rax*4]
    inc     r10d
    jmp     .count

.emit_arr2_init:
    lea     r11, [rel relative_sort_result]
    xor     r10d, r10d              ; 输出下标
    xor     edi, edi                ; arr2 下标（rdi 已不再需要）

.emit_arr2:
    cmp     edi, ecx
    jge     .emit_rest_init
    mov     esi, dword [rdx + rdi*4]    ; v = arr2[i]
    mov     eax, dword [r9 + rsi*4]     ; count[v]
    mov     dword [r9 + rsi*4], 0
.emit_same:
    test    eax, eax
    jz      .next_arr2
    mov     dword [r11 + r10*4], esi
    inc     r10d
    dec     eax
    jmp     .emit_same
.next_arr2:
    inc     edi
    jmp     .emit_arr2

.emit_rest_init:
    xor     eax, eax                ; 值 0..1000

.emit_rest:
    cmp     eax, 1001
    jge     .done
    mov     esi, dword [r9 + rax*4]
    test    esi, esi
    jz      .next_rest
.emit_rest_value:
    mov     dword [r11 + r10*4], eax
    inc     r10d
    dec     esi
    jnz     .emit_rest_value
.next_rest:
    inc     eax
    jmp     .emit_rest

.done:
    mov     dword [r8], r10d        ; returnSize
    mov     rax, r11
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
