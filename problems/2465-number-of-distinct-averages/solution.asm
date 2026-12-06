; LeetCode 2465. Number of Distinct Averages
; int distinctAverages(int *nums, int numsSize)
; 排序后每次取首尾两个数求和，用两两比较统计不同的和（和唯一决定平均数）。
;
; System V AMD64 ABI

default rel

section .bss
align 4
da_sum:
    resd 128

section .text
global distinctAverages
distinctAverages:
    sub     rsp, 8
    call    sort_int
    add     rsp, 8
    lea     r8, [rel da_sum]
    xor     ecx, ecx
    mov     edx, esi
    dec     edx
    xor     r9d, r9d
.gather:
    cmp     ecx, edx
    jge     .count_setup
    mov     eax, dword [rdi + rcx * 4]
    add     eax, dword [rdi + rdx * 4]
    mov     dword [r8 + r9 * 4], eax
    inc     ecx
    dec     edx
    inc     r9d
    jmp     .gather
.count_setup:
    xor     eax, eax
    xor     ecx, ecx
.outer:
    cmp     ecx, r9d
    jge     .done
    mov     edx, dword [r8 + rcx * 4]
    xor     r10d, r10d
.inner:
    cmp     r10d, ecx
    jge     .new_sum
    cmp     edx, dword [r8 + r10 * 4]
    je      .skip
    inc     r10d
    jmp     .inner
.new_sum:
    inc     eax
.skip:
    inc     ecx
    jmp     .outer
.done:
    ret

sort_int:
    mov     ecx, 1
.outer:
    cmp     ecx, esi
    jge     .done
    mov     eax, dword [rdi + rcx * 4]
    mov     edx, ecx
    dec     edx
.inner:
    cmp     edx, 0
    jl      .place
    mov     r8d, dword [rdi + rdx * 4]
    cmp     r8d, eax
    jle     .place
    mov     dword [rdi + rdx * 4 + 4], r8d
    dec     edx
    jmp     .inner
.place:
    mov     r9d, edx
    inc     r9d
    mov     dword [rdi + r9 * 4], eax
    inc     ecx
    jmp     .outer
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
