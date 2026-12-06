; LeetCode 442. Find All Duplicates in an Array
; int *findAllDuplicates(int *nums, int numsSize, int *returnSize)
; 把值 v 映射到下标 v-1 并用符号位打标记，再次遇到已被标记的位置即为重复值。
;
; System V AMD64 ABI

default rel

section .bss
align 4
fd_res:
    resd 50001

section .text
global findDuplicates
findDuplicates:
    lea     r8, [rel fd_res]
    mov     dword [rdx], 0
    xor     r9d, r9d
    xor     ecx, ecx
.loop:
    cmp     ecx, esi
    jge     .done
    mov     eax, dword [rdi + rcx * 4]
    mov     r10d, eax
    sar     r10d, 31
    xor     eax, r10d
    sub     eax, r10d
    dec     eax
    mov     r11d, dword [rdi + rax * 4]
    test    r11d, r11d
    jle     .dup
    neg     r11d
    mov     dword [rdi + rax * 4], r11d
    jmp     .next
.dup:
    mov     r11d, eax
    inc     r11d
    mov     dword [r8 + r9 * 4], r11d
    inc     r9d
.next:
    inc     ecx
    jmp     .loop
.done:
    mov     dword [rdx], r9d
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
