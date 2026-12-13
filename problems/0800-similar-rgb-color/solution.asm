; LeetCode 800. Similar RGB Color
; char *similarRGB(char *color)
;
; 每个字节按 (v+8)/17 四舍五入到 17 的倍数（0x00,0x11,...,0xff）。
; 形如 0xXX 的值高、低半字节相同，所以把 q 的十六进制位输出两次即可。

default rel

section .bss
out800: resb 8

section .text

global similarRGB
similarRGB:
    push    rbp
    push    rbx
    push    r12
    mov     r12, rdi
    lea     rbp, [out800]
    mov     byte [rbp], '#'
    mov     ebx, 1
    mov     ecx, 1
    mov     r10d, 3
.loop:
    test    r10d, r10d
    jz      .done
    movzx   edi, byte [r12 + rcx]
    call    .hexv
    shl     eax, 4
    mov     esi, eax
    movzx   edi, byte [r12 + rcx + 1]
    call    .hexv
    add     esi, eax
    add     esi, 8
    mov     eax, esi
    xor     edx, edx
    mov     edi, 17
    div     edi
    cmp     eax, 15
    jbe     .ok
    mov     eax, 15
.ok:
    mov     edi, eax
    mov     esi, edi
    call    .emitd
    mov     esi, edi
    call    .emitd
    add     rcx, 2
    dec     r10d
    jmp     .loop
.done:
    mov     byte [rbp + rbx], 0
    mov     rax, rbp
    pop     r12
    pop     rbx
    pop     rbp
    ret
.hexv:
    mov     eax, edi
    sub     eax, '0'
    cmp     eax, 9
    jbe     .hv_r
    mov     eax, edi
    or      eax, 0x20
    sub     eax, 'a' - 10
.hv_r:
    ret
.emitd:
    mov     edx, esi
    cmp     edx, 10
    jb      .em1
    add     edx, 'a' - 10
    jmp     .em2
.em1:
    add     edx, '0'
.em2:
    mov     [rbp + rbx], dl
    inc     ebx
    ret
