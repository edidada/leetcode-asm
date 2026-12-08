; LeetCode 3271. Hash Divided String
; char *stringHash(char *s, int k)
; 把字符串按每 k 个字符分块，块内字母和模 26 得到结果字符，
; 结果写入静态缓冲区（每次调用清空）。
;
; System V AMD64 ABI: rdi = s, esi = k, 返回值 rax

default rel

section .bss
align 8
hd_out: resb 1024

section .text
global stringHash
stringHash:
    lea     r8, [rel hd_out]
    mov     byte [r8], 0

    ; 计算长度
    xor     ecx, ecx
.len:
    mov     al, byte [rdi + rcx]
    test    al, al
    jz      .len_done
    inc     ecx
    jmp     .len

.len_done:
    mov     eax, ecx
    xor     edx, edx
    div     esi                     ; eax = 块数
    mov     r9d, eax
    xor     r10d, r10d              ; 块下标
    xor     r11d, r11d              ; 源位置

.block:
    cmp     r10d, r9d
    jge     .done
    xor     edx, edx                ; 字母和
    xor     ecx, ecx                ; 块内偏移
.inner:
    cmp     ecx, esi
    jge     .emit
    movzx   eax, byte [rdi + r11]
    sub     eax, 97
    add     edx, eax
    inc     r11
    inc     ecx
    jmp     .inner
.emit:
    mov     eax, edx
    xor     edx, edx
    mov     ecx, 26
    div     ecx
    add     edx, 97
    mov     byte [r8 + r10], dl
    inc     r10d
    jmp     .block

.done:
    mov     byte [r8 + r10], 0
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
