; LeetCode 3069. Distribute Elements Into Two Arrays I
; int *resultArray(int *nums, int numsSize, int *returnSize)
; 按规则把元素追加到 arr1 或 arr2，最后把 arr1、arr2 拼接进静态结果数组。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize

default rel

section .bss
align 4
result_array:   resd 1024
arr2_buf:       resd 1024

section .text
global resultArray
resultArray:
    push    rbx
    mov     rbx, rdx                ; returnSize
    lea     r8, [rel result_array]  ; arr1
    lea     r9, [rel arr2_buf]      ; arr2

    cmp     esi, 2
    jge     .start
    ; 长度不足 2 时直接复制
    xor     ecx, ecx
.copy_short:
    cmp     ecx, esi
    jge     .short_done
    mov     eax, dword [rdi + rcx*4]
    mov     dword [r8 + rcx*4], eax
    inc     ecx
    jmp     .copy_short
.short_done:
    mov     dword [rbx], esi
    mov     rax, r8
    pop     rbx
    ret

.start:
    mov     eax, dword [rdi]
    mov     dword [r8], eax
    mov     eax, dword [rdi + 4]
    mov     dword [r9], eax
    mov     ecx, 1                  ; n1
    mov     edx, 1                  ; n2
    mov     r10d, 2                 ; i = 2

.loop:
    cmp     r10d, esi
    jge     .concat
    mov     eax, dword [r8 + rcx*4 - 4]    ; arr1 末尾
    mov     r11d, dword [r9 + rdx*4 - 4]   ; arr2 末尾
    cmp     eax, r11d
    jle     .to_arr2

    mov     eax, dword [rdi + r10*4]
    mov     dword [r8 + rcx*4], eax
    inc     ecx
    jmp     .next

.to_arr2:
    mov     eax, dword [rdi + r10*4]
    mov     dword [r9 + rdx*4], eax
    inc     edx

.next:
    inc     r10d
    jmp     .loop

.concat:
    xor     r10d, r10d
.copy_arr2:
    cmp     r10d, edx
    jge     .concat_done
    mov     eax, dword [r9 + r10*4]
    lea     r11d, [rcx + r10]
    mov     dword [r8 + r11*4], eax
    inc     r10d
    jmp     .copy_arr2

.concat_done:
    add     ecx, edx
    mov     dword [rbx], ecx
    mov     rax, r8
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
