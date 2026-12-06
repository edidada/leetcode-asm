; LeetCode 482. License Key Formatting
; char *licenseKeyFormatting(char *s, int k)
; 先统计字母数字个数得到首组长度，再逐字符大写写入并按组插入连字符。
;
; System V AMD64 ABI

default rel

section .bss
lkf_buf:
    resb 20002

section .text
global licenseKeyFormatting
licenseKeyFormatting:
    lea     r9, [rel lkf_buf]
    xor     r8d, r8d
    xor     eax, eax
.cnt:
    mov     cl, byte [rdi + rax]
    test    cl, cl
    jz      .cnt_done
    cmp     cl, 45
    je      .cnt_next
    inc     r8d
.cnt_next:
    inc     eax
    jmp     .cnt
.cnt_done:
    test    r8d, r8d
    jz      .empty
    mov     eax, r8d
    xor     edx, edx
    mov     ecx, esi
    div     ecx
    mov     r10d, edx
    test    r10d, r10d
    jnz     .group_ok
    mov     r10d, esi
.group_ok:
    xor     ecx, ecx
    xor     r11d, r11d
    mov     r8d, 1
.loop:
    movzx   eax, byte [rdi + rcx]
    test    al, al
    jz      .done
    cmp     al, 45
    je      .next
    test    r8d, r8d
    jz      .no_first
    xor     r8d, r8d
    jmp     .write
.no_first:
    test    r10d, r10d
    jnz     .write
    mov     byte [r9 + r11], 45
    inc     r11d
    mov     r10d, esi
.write:
    cmp     al, 97
    jb      .upper_done
    cmp     al, 122
    ja      .upper_done
    sub     eax, 32
.upper_done:
    mov     byte [r9 + r11], al
    inc     r11d
    dec     r10d
.next:
    inc     ecx
    jmp     .loop
.done:
    mov     byte [r9 + r11], 0
    mov     rax, r9
    ret
.empty:
    mov     byte [r9], 0
    mov     rax, r9
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
