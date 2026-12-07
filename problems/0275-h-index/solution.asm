; LeetCode 275. H-Index
; int hIndex(int *citations, int n)
; 计数数组 + 后缀和。
;
; System V AMD64 ABI: rdi = citations, esi = n

default rel

section .bss
align 8
hi_cnt:
    resd 10002

section .text
global hIndex
hIndex:
    lea     r8, [rel hi_cnt]
    xor     ecx, ecx
.zero:
    cmp     ecx, esi
    jg      .fill
    mov     dword [r8 + rcx * 4], 0
    inc     ecx
    jmp     .zero
.fill:
    xor     ecx, ecx
.loop:
    cmp     ecx, esi
    jge     .scan_setup
    mov     eax, dword [rdi + rcx * 4]
    cmp     eax, esi
    jle     .clamped
    mov     eax, esi
.clamped:
    inc     dword [r8 + rax * 4]
    inc     ecx
    jmp     .loop
.scan_setup:
    xor     edx, edx
    mov     ecx, esi
.scan:
    cmp     ecx, 0
    jl      .zero_ret
    mov     eax, dword [r8 + rcx * 4]
    add     edx, eax
    cmp     edx, ecx
    jl      .scan_next
    mov     eax, ecx
    ret
.scan_next:
    dec     ecx
    jmp     .scan
.zero_ret:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
