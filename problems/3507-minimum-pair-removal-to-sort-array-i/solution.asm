; LeetCode 3507. Minimum Pair Removal to Sort Array I
; int minimumPairRemoval(int *nums, int numsSize)
; 反复模拟：每次挑和最小的相邻对（并列取最左）合并，直到数组非递减，统计操作次数。
;
; System V AMD64 ABI

default rel

section .bss
align 8
mp_buf:
    resd 64

section .text
global minimumPairRemoval
minimumPairRemoval:
    lea     r8, [rel mp_buf]
    xor     ecx, ecx
.copy:
    cmp     ecx, esi
    jge     .loop_setup
    mov     eax, dword [rdi + rcx * 4]
    mov     dword [r8 + rcx * 4], eax
    inc     ecx
    jmp     .copy
.loop_setup:
    xor     r9d, r9d
.loop:
    cmp     esi, 1
    jle     .done
    xor     ecx, ecx
.sorted_chk:
    mov     edx, esi
    dec     edx
    cmp     ecx, edx
    jge     .done
    mov     eax, dword [r8 + rcx * 4 + 4]
    cmp     eax, dword [r8 + rcx * 4]
    jl      .pick
    inc     ecx
    jmp     .sorted_chk
.pick:
    mov     ecx, dword [r8]
    add     ecx, dword [r8 + 4]
    xor     edx, edx
    mov     r11d, 1
.find_min:
    mov     eax, esi
    dec     eax
    cmp     r11d, eax
    jge     .merge
    mov     eax, dword [r8 + r11 * 4]
    add     eax, dword [r8 + r11 * 4 + 4]
    cmp     eax, ecx
    jge     .find_next
    mov     ecx, eax
    mov     edx, r11d
.find_next:
    inc     r11d
    jmp     .find_min
.merge:
    mov     dword [r8 + rdx * 4], ecx
    mov     r11d, edx
    inc     r11d
.shift:
    mov     eax, esi
    dec     eax
    cmp     r11d, eax
    jge     .shift_done
    mov     eax, dword [r8 + r11 * 4 + 4]
    mov     dword [r8 + r11 * 4], eax
    inc     r11d
    jmp     .shift
.shift_done:
    dec     esi
    inc     r9d
    jmp     .loop
.done:
    mov     eax, r9d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
