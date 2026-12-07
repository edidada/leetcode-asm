; LeetCode 3167. Better Compression of String
; char *betterCompression(char *compressed)
; 解析每个 "字母+数字" 段，累加 26 个字母的计数，再按字母序输出。
;
; System V AMD64 ABI: rdi = compressed, 返回值 rax

default rel

section .bss
align 4
bc_counts:
    resd 26
bc_out:
    resb 1024

section .text
global betterCompression
betterCompression:
    lea     r8, [rel bc_counts]
    xor     eax, eax
.zero:
    mov     dword [r8 + rax*4], 0
    inc     eax
    cmp     eax, 26
    jl      .zero

.parse:
    movzx   eax, byte [rdi]
    test    al, al
    jz      .build
    sub     eax, 'a'
    inc     rdi
    xor     ecx, ecx                ; count
.digits:
    movzx   edx, byte [rdi]
    cmp     dl, '0'
    jb      .store
    cmp     dl, '9'
    ja      .store
    imul    ecx, ecx, 10
    sub     edx, '0'
    add     ecx, edx
    inc     rdi
    jmp     .digits
.store:
    add     dword [r8 + rax*4], ecx
    jmp     .parse

.build:
    lea     r9, [rel bc_out]
    xor     edx, edx                ; output index
    xor     ecx, ecx                ; letter index
.loop:
    cmp     ecx, 26
    jge     .done
    mov     eax, dword [r8 + rcx*4]
    test    eax, eax
    jz      .next
    lea     r10d, [rcx + 'a']
    mov     byte [r9 + rdx], r10b
    inc     edx

    ; 写十进制计数
    lea     r11, [r9 + rdx]
    mov     r10d, eax
    xor     esi, esi                ; digit count
.digit_loop:
    xor     edx, edx
    mov     eax, r10d
    mov     r10d, 10
    div     r10d
    add     dl, '0'
    push    rdx
    inc     esi
    mov     r10d, eax
    test    r10d, r10d
    jnz     .digit_loop
.write_digits:
    pop     rdx
    mov     byte [r11], dl
    inc     r11
    dec     esi
    jnz     .write_digits
    mov     rdx, r11
    sub     rdx, r9
.next:
    inc     ecx
    jmp     .loop

.done:
    mov     byte [r9 + rdx], 0
    mov     rax, r9
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
