; LeetCode 3179. Find the N-th Value After K Seconds
; int valueAfterKSeconds(int n, int k)
;
default rel

section .bss
align 4
vk:     resd 1005

section .text
global valueAfterKSeconds
valueAfterKSeconds:
    lea     r8, [rel vk]
    xor     ecx, ecx
.ini:
    cmp     ecx, edi
    jge     .inid
    mov     dword [r8 + rcx*4], 1
    inc     ecx
    jmp     .ini
.inid:
    xor     r9d, r9d
.kl:
    cmp     r9d, esi
    jge     .kd
    xor     r10d, r10d
    xor     ecx, ecx
.pl:
    cmp     ecx, edi
    jge     .pld
    mov     eax, r10d
    add     eax, [r8 + rcx*4]
    cmp     eax, 1000000007
    jl      .ok
    sub     eax, 1000000007
.ok:
    mov     r10d, eax
    mov     [r8 + rcx*4], eax
    inc     ecx
    jmp     .pl
.pld:
    inc     r9d
    jmp     .kl
.kd:
    mov     eax, edi
    dec     eax
    cdqe
    mov     eax, [r8 + rax*4]
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
