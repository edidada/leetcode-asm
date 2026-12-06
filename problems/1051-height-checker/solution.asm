; LeetCode 1051. Height Checker
; int heightChecker(int *heights, int heightsSize)
; 身高范围 1..100，用计数排序得到有序序列，再与原数组逐位比较统计错位个数。
;
; System V AMD64 ABI

default rel

section .bss
align 4
hc_cnt:
    resd 101

section .text
global heightChecker
heightChecker:
    lea     r8, [rel hc_cnt]
    xor     ecx, ecx
.clr:
    mov     dword [r8 + rcx * 4], 0
    inc     ecx
    cmp     ecx, 101
    jl      .clr
    xor     ecx, ecx
.fill:
    cmp     ecx, esi
    jge     .scan_setup
    mov     eax, dword [rdi + rcx * 4]
    inc     dword [r8 + rax * 4]
    inc     ecx
    jmp     .fill
.scan_setup:
    xor     ecx, ecx
    xor     edx, edx
    xor     r9d, r9d
.vloop:
    cmp     edx, 100
    jg      .done
    mov     eax, dword [r8 + rdx * 4]
    test    eax, eax
    jz      .next_v
.rep:
    mov     r10d, dword [rdi + rcx * 4]
    cmp     r10d, edx
    je      .ok
    inc     r9d
.ok:
    inc     ecx
    dec     eax
    jnz     .rep
.next_v:
    inc     edx
    jmp     .vloop
.done:
    mov     eax, r9d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
