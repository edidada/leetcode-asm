; LeetCode 2716. Minimize String Length
; int minimizedStringLength(char *s)
; 统计出现过的不同字符数量。
;
; System V AMD64 ABI: rdi = s, 返回值 eax

default rel

section .bss
minimized_seen:
    resb 256

section .text
global minimizedStringLength
minimizedStringLength:
    lea     r8, [rel minimized_seen]
    xor     ecx, ecx
.zero:
    cmp     ecx, 256
    jge     .start
    mov     byte [r8 + rcx], 0
    inc     ecx
    jmp     .zero

.start:
    xor     eax, eax                ; 不同字符数
.loop:
    mov     cl, byte [rdi]
    test    cl, cl
    jz      .done
    movzx   edx, cl
    cmp     byte [r8 + rdx], 0
    jne     .skip
    mov     byte [r8 + rdx], 1
    inc     eax
.skip:
    inc     rdi
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
