; LeetCode 868. Binary Gap
; int binaryGap(int n)
; 逐位扫描二进制表示，记录上一个 1 的下标并更新最大间距。
;
; System V AMD64 ABI

default rel

section .text
global binaryGap
binaryGap:
    xor     eax, eax
    mov     ecx, -1
    xor     edx, edx
.loop:
    test    edi, edi
    jz      .done
    test    edi, 1
    jz      .next
    cmp     ecx, 0
    jl      .first
    mov     r8d, edx
    sub     r8d, ecx
    cmp     r8d, eax
    jle     .first
    mov     eax, r8d
.first:
    mov     ecx, edx
.next:
    shr     edi, 1
    inc     edx
    jmp     .loop
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
