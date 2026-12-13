; LeetCode 600. Non-negative Integers without Consecutive Ones
; int findIntegers(int n)
; 用斐波那契计数：f[i] 为 i 位内不含连续 1 的二进制串数量，逐位判断并累加。
;
; System V AMD64 ABI: edi = n, 返回值 eax

default rel

section .text
global findIntegers
findIntegers:
    lea     r8, [rel f600]
    mov     dword [r8], 1
    mov     dword [r8 + 4], 2
    mov     ecx, 2
.f:
    cmp     ecx, 32
    jge     .fd
    mov     eax, [r8 + rcx*4 - 4]
    add     eax, [r8 + rcx*4 - 8]
    mov     [r8 + rcx*4], eax
    inc     ecx
    jmp     .f
.fd:
    xor     eax, eax
    xor     r9d, r9d
    mov     ecx, 30
.loop:
    test    ecx, ecx
    js      .ld
    mov     edx, edi
    shr     edx, cl
    and     edx, 1
    test    edx, edx
    jz      .zero
    movsxd  r10, ecx
    add     eax, [r8 + r10*4]
    test    r9d, r9d
    jnz     .ret
    mov     r9d, 1
    jmp     .next
.zero:
    xor     r9d, r9d
.next:
    dec     ecx
    jmp     .loop
.ld:
    inc     eax
.ret:
    ret

section .bss
f600: resd 32

section .note.GNU-stack noalloc noexec nowrite progbits
