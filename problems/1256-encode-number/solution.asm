; LeetCode 1256. Encode Number
; char *encode(int num)
; 把 num+1 写成二进制，然后去掉最高位的 1，剩下的比特串就是答案。
;
; System V AMD64 ABI: edi = num, 返回值 rax = 字符串指针

default rel

section .bss
align 1
encode_buffer:
    resb 64

section .text
global encode
encode:
    lea     r9, [rel encode_buffer]
    lea     eax, [rdi + 1]          ; n = num + 1
    mov     r8d, 1                  ; 最高位掩码

.find:
    lea     edx, [r8 + r8]
    cmp     edx, eax
    ja      .found
    mov     r8d, edx
    jmp     .find

.found:
    shr     r8d, 1                  ; 跳过最高位的 1
    xor     ecx, ecx
.loop:
    test    r8d, r8d
    jz      .term
    mov     edx, eax
    and     edx, r8d
    setnz   dl
    add     dl, '0'
    mov     byte [r9 + rcx], dl
    inc     ecx
    shr     r8d, 1
    jmp     .loop

.term:
    mov     byte [r9 + rcx], 0
    mov     rax, r9
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
