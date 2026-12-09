; LeetCode 925. Long Pressed Name
; bool isLongPressedName(char *name, char *typed)
; 双指针：typed 中同一字符重复次数不得少于 name 中对应字符的重复次数。
;
; System V AMD64 ABI: rdi = name, rsi = typed

default rel

section .text
global isLongPressedName
isLongPressedName:
    xor     ecx, ecx                ; name 指针
    xor     edx, edx                ; typed 指针
.loop:
    movzx   eax, byte [rdi + rcx]
    test    eax, eax
    jz      .nameend
    movzx   r8d, byte [rsi + rdx]
    cmp     eax, r8d
    jne     .no
    ; 统计 name 中该字符个数
    mov     r9d, ecx
.nrun:
    movzx   eax, byte [rdi + r9]
    cmp     eax, r8d
    jne     .nrunend
    inc     r9d
    jmp     .nrun
.nrunend:
    mov     r10d, edx
.trun:
    movzx   eax, byte [rsi + r10]
    cmp     eax, r8d
    jne     .trunend
    inc     r10d
    jmp     .trun
.trunend:
    mov     eax, r10d
    sub     eax, edx                ; typed 连续个数
    mov     r11d, r9d
    sub     r11d, ecx               ; name 连续个数
    cmp     eax, r11d
    jl      .no
    mov     ecx, r9d
    mov     edx, r10d
    jmp     .loop
.nameend:
    cmp     byte [rsi + rdx], 0
    jne     .no
    mov     eax, 1
    ret
.no:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits