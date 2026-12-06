; LeetCode 3682. Minimum Index Sum of Common Elements
; int minimumIndexSum(int *nums1, int *nums2, int numsSize)
; 用下标表记录 nums1 中每个值首次出现的下标，再扫 nums2，取 i+j 的最小值。
;
; System V AMD64 ABI

default rel

section .bss
align 8
mi_idx:
    resd 200001

section .text
global minimumIndexSum
minimumIndexSum:
    lea     r8, [rel mi_idx]
    xor     ecx, ecx
.fill:
    cmp     ecx, 200001
    jge     .first
    mov     dword [r8 + rcx * 4], -1
    inc     ecx
    jmp     .fill
.first:
    xor     ecx, ecx
.first_loop:
    cmp     ecx, edx
    jge     .scan
    mov     eax, dword [rdi + rcx * 4]
    add     eax, 100000
    cmp     dword [r8 + rax * 4], -1
    jne     .first_next
    mov     dword [r8 + rax * 4], ecx
.first_next:
    inc     ecx
    jmp     .first_loop
.scan:
    mov     r9d, 0x7fffffff
    xor     ecx, ecx
.scan_loop:
    cmp     ecx, edx
    jge     .done
    mov     eax, dword [rsi + rcx * 4]
    add     eax, 100000
    mov     r10d, dword [r8 + rax * 4]
    cmp     r10d, -1
    je      .scan_next
    mov     r11d, r10d
    add     r11d, ecx
    cmp     r11d, r9d
    jge     .scan_next
    mov     r9d, r11d
.scan_next:
    inc     ecx
    jmp     .scan_loop
.done:
    mov     eax, r9d
    cmp     eax, 0x7fffffff
    jne     .ret
    mov     eax, -1
.ret:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
