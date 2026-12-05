; LeetCode 709. To Lower Case
; char *toLowerCase(char *s)
; 遍历字符串，把 'A'..'Z' 原地转换成小写。
;
; System V AMD64 ABI: rdi = s, 返回值 rax = s

default rel

section .text
global toLowerCase
toLowerCase:
    mov     rax, rdi
    xor     ecx, ecx

.loop:
    mov     dl, byte [rdi + rcx]
    test    dl, dl
    jz      .done
    cmp     dl, 'A'
    jb      .next
    cmp     dl, 'Z'
    ja      .next
    add     dl, 32
    mov     byte [rdi + rcx], dl

.next:
    inc     ecx
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
