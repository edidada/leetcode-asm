; LeetCode 3582. Generate Tag for Video Caption
; char *generateTag(char *caption)
; 按空格切词，首词全小写、其余词仅首字母大写，拼接后加 #，并截断到 100 个字符。
;
; System V AMD64 ABI

default rel

section .bss
align 8
gt_out:
    resb 128

section .text
global generateTag
generateTag:
    lea     r8, [rel gt_out]
    mov     byte [r8], 35
    mov     ecx, 1
    xor     edx, edx
    xor     r9d, r9d
    mov     r10d, 1
.scan:
    cmp     ecx, 100
    jge     .done
    movzx   eax, byte [rdi + rdx]
    test    al, al
    jz      .done
    inc     edx
    cmp     al, 32
    jne     .char
    mov     r10d, 1
    jmp     .scan
.char:
    cmp     al, 65
    jl      .store
    cmp     al, 90
    jg      .maybe_lower
    test    r10d, r10d
    jz      .to_lower
    test    r9d, r9d
    jz      .to_lower
    jmp     .store
.maybe_lower:
    cmp     al, 97
    jl      .store
    cmp     al, 122
    jg      .store
    test    r10d, r10d
    jz      .store
    test    r9d, r9d
    jz      .store
    sub     al, 32
    jmp     .store
.to_lower:
    add     al, 32
.store:
    mov     byte [r8 + rcx], al
    inc     ecx
    test    r10d, r10d
    jz      .scan
    mov     r10d, 0
    inc     r9d
    jmp     .scan
.done:
    mov     byte [r8 + rcx], 0
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
