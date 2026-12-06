; LeetCode 274. H-Index
; int hIndex(int *citations, int citationsSize)
; 计数排序统计每个引用次数出现频次，从高到低累加论文数，第一个满足累计数不小于当前次数的地方即 h。
;
; System V AMD64 ABI

default rel

section .bss
align 4
hi_cnt:
    resd 100001

section .text
global hIndex
hIndex:
    lea     r8, [rel hi_cnt]
    mov     ecx, esi
    inc     ecx
    xor     eax, eax
.clr:
    mov     dword [r8 + rax * 4], 0
    inc     eax
    cmp     eax, ecx
    jl      .clr
    xor     ecx, ecx
.fill:
    cmp     ecx, esi
    jge     .scan_setup
    mov     eax, dword [rdi + rcx * 4]
    cmp     eax, esi
    jle     .store
    mov     eax, esi
.store:
    inc     dword [r8 + rax * 4]
    inc     ecx
    jmp     .fill
.scan_setup:
    xor     edx, edx
    mov     ecx, esi
.scan:
    cmp     ecx, 0
    jl      .none
    add     edx, dword [r8 + rcx * 4]
    cmp     edx, ecx
    jge     .found
    dec     ecx
    jmp     .scan
.found:
    mov     eax, ecx
    ret
.none:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
