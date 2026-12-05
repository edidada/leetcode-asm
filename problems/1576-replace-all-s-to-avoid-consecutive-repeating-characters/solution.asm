; LeetCode 1576. Replace All ?'s to Avoid Consecutive Repeating Characters
; char *modifyString(char *s)
; 原地替换每个 '?'：从 'a' 开始找第一个不等于左右相邻字符的字母。
;
; System V AMD64 ABI: rdi = s, 返回值 rax = s

default rel

section .text
global modifyString
modifyString:
    xor     ecx, ecx                ; i = 0

.loop:
    mov     dl, byte [rdi + rcx]
    test    dl, dl
    jz      .done
    cmp     dl, '?'
    jne     .next

    mov     dl, 'a'

.try:
    test    ecx, ecx
    jz      .check_next
    cmp     byte [rdi + rcx - 1], dl
    je      .bump

.check_next:
    mov     r8b, byte [rdi + rcx + 1]
    test    r8b, r8b
    jz      .store
    cmp     r8b, dl
    je      .bump

.store:
    mov     byte [rdi + rcx], dl
    jmp     .next

.bump:
    inc     dl
    jmp     .try

.next:
    inc     ecx
    jmp     .loop

.done:
    mov     rax, rdi
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
