; LeetCode 4030. Check ASCII Palindromic
; bool isPalindromic(char *s)
; 每个字符展开成 8 位（高位在前），整体比较首尾位是否回文。
;
; System V AMD64 ABI: rdi = s

default rel

section .text
; bit_at(rdi=s, esi=pos) -> eax
bit_at:
    mov     eax, esi
    shr     eax, 3                  ; 字符下标
    movsxd  rax, eax
    movzx   eax, byte [rdi + rax]
    mov     ecx, esi
    and     ecx, 7                  ; 位偏移（0 表示最高位）
    mov     edx, 7
    sub     edx, ecx
    mov     ecx, edx
    shr     eax, cl
    and     eax, 1
    ret

global isPalindromic
isPalindromic:
    push    rbx
    push    r12
    mov     r12, rdi
    xor     ecx, ecx
.len:
    cmp     byte [r12 + rcx], 0
    je      .scan
    inc     ecx
    jmp     .len
.scan:
    shl     ecx, 3                  ; 总位数
    xor     ebx, ebx                ; 左指针
    mov     r8d, ecx
    dec     r8d                     ; 右指针
.loop:
    cmp     ebx, r8d
    jg      .yes
    mov     rdi, r12
    mov     esi, ebx
    call    bit_at
    mov     r9d, eax
    mov     rdi, r12
    mov     esi, r8d
    call    bit_at
    cmp     r9d, eax
    jne     .no
    inc     ebx
    dec     r8d
    jmp     .loop
.yes:
    mov     eax, 1
    jmp     .out
.no:
    xor     eax, eax
.out:
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits