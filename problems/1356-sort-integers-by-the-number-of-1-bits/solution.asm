; LeetCode 1356. Sort Integers by The Number of 1 Bits
; int *sortByBits(int *arr, int arrSize, int *returnSize)
; 先复制数组并统计每个数的二进制中 1 的个数，再按 (1 的个数, 数值) 升序排序。
; 使用选择排序，结果写入静态缓冲区。
;
; System V AMD64 ABI: rdi = arr, esi = arrSize, rdx = returnSize

default rel

section .bss
align 4
sort_bits_values:
    resd 512
sort_bits_counts:
    resd 512

section .text
global sortByBits
sortByBits:
    push    rbx
    mov     rbx, rdx                ; returnSize
    lea     r8, [rel sort_bits_values]
    lea     r9, [rel sort_bits_counts]

    xor     ecx, ecx
.copy:
    cmp     ecx, esi
    jge     .sort_start
    mov     eax, dword [rdi + rcx*4]
    mov     dword [r8 + rcx*4], eax

    xor     edx, edx
.pc:
    test    eax, eax
    jz      .pc_done
    mov     r10d, eax
    and     r10d, 1
    add     edx, r10d
    shr     eax, 1
    jmp     .pc
.pc_done:
    mov     dword [r9 + rcx*4], edx
    inc     ecx
    jmp     .copy

.sort_start:
    xor     ecx, ecx
.outer:
    cmp     ecx, esi
    jge     .done
    mov     r10d, ecx               ; 当前最优下标
    lea     r11d, [rcx + 1]
.inner:
    cmp     r11d, esi
    jge     .after
    mov     eax, dword [r9 + r11*4]
    mov     edx, dword [r9 + r10*4]
    cmp     eax, edx
    jl      .better
    jg      .next_j
    mov     eax, dword [r8 + r11*4]
    cmp     eax, dword [r8 + r10*4]
    jge     .next_j
.better:
    mov     r10d, r11d
.next_j:
    inc     r11d
    jmp     .inner

.after:
    cmp     r10d, ecx
    je      .next_i
    mov     eax, dword [r8 + rcx*4]
    mov     edx, dword [r8 + r10*4]
    mov     dword [r8 + rcx*4], edx
    mov     dword [r8 + r10*4], eax
    mov     eax, dword [r9 + rcx*4]
    mov     edx, dword [r9 + r10*4]
    mov     dword [r9 + rcx*4], edx
    mov     dword [r9 + r10*4], eax
.next_i:
    inc     ecx
    jmp     .outer

.done:
    mov     dword [rbx], esi
    mov     rax, r8
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
