; LeetCode 1243. Array Transformation
; int *transformArray(int *arr, int arrSize, int *returnSize)
; 每天同时更新：比相邻元素都小的元素加一，比相邻元素都大的元素减一。
; 使用两个静态缓冲区交替读写，直到某一天没有元素发生变化。
;
; System V AMD64 ABI: rdi = arr, esi = arrSize, rdx = returnSize

default rel

section .bss
align 4
transform_buf1:
    resd 256
transform_buf2:
    resd 256

section .text
global transformArray
transformArray:
    push    r12
    mov     r12d, esi               ; n
    mov     r10, rdx                ; returnSize
    lea     r8, [rel transform_buf1]
    lea     r9, [rel transform_buf2]

    xor     ecx, ecx
.copy:
    cmp     ecx, r12d
    jge     .outer
    mov     eax, dword [rdi + rcx*4]
    mov     dword [r8 + rcx*4], eax
    inc     ecx
    jmp     .copy

.outer:
    xor     r11d, r11d              ; 本天是否发生变化
    test    r12d, r12d
    jle     .done

    ; 两端元素不会变化，直接复制
    mov     eax, dword [r8]
    mov     dword [r9], eax
    mov     ecx, r12d
    dec     ecx
    mov     eax, dword [r8 + rcx*4]
    mov     dword [r9 + rcx*4], eax

    mov     ecx, 1
.inner:
    mov     eax, ecx
    inc     eax
    cmp     eax, r12d
    jge     .inner_done

    mov     eax, dword [r8 + rcx*4]         ; 当前值
    mov     edx, dword [r8 + rcx*4 - 4]     ; 左邻居
    mov     esi, dword [r8 + rcx*4 + 4]     ; 右邻居

    cmp     eax, edx
    jge     .check_dec
    cmp     eax, esi
    jge     .store
    inc     eax
    mov     r11d, 1
    jmp     .store

.check_dec:
    cmp     eax, edx
    jle     .store
    cmp     eax, esi
    jle     .store
    dec     eax
    mov     r11d, 1

.store:
    mov     dword [r9 + rcx*4], eax
    inc     ecx
    jmp     .inner

.inner_done:
    xchg    r8, r9
    test    r11d, r11d
    jnz     .outer

.done:
    mov     dword [r10], r12d
    mov     rax, r8
    pop     r12
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
