; LeetCode 504. Base 7
; char *convertToBase7(int num)
; 反复除以 7 取余，最后反转字符串。
;
; System V AMD64 ABI: edi = num, 返回值 rax

default rel

section .bss
base7_buffer:
    resb 16

section .text
global convertToBase7
convertToBase7:
    lea     r8, [rel base7_buffer]
    test    edi, edi
    jnz     .convert
    mov     byte [r8], '0'
    mov     byte [r8 + 1], 0
    mov     rax, r8
    ret

.convert:
    mov     eax, edi
    xor     ecx, ecx                ; output length
    xor     r9d, r9d                ; negative flag
    test    eax, eax
    jns     .digits
    mov     r9d, 1
    neg     eax

.digits:
    test    eax, eax
    jz      .sign
    xor     edx, edx
    mov     r10d, 7
    div     r10d
    add     dl, '0'
    mov     byte [r8 + rcx], dl
    inc     ecx
    jmp     .digits

.sign:
    test    r9d, r9d
    jz      .reverse
    mov     byte [r8 + rcx], '-'
    inc     ecx

.reverse:
    xor     eax, eax
    lea     edx, [rcx - 1]
.rev_loop:
    cmp     eax, edx
    jge     .finish
    mov     r10b, byte [r8 + rax]
    mov     r11b, byte [r8 + rdx]
    mov     byte [r8 + rax], r11b
    mov     byte [r8 + rdx], r10b
    inc     eax
    dec     edx
    jmp     .rev_loop

.finish:
    mov     byte [r8 + rcx], 0
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
