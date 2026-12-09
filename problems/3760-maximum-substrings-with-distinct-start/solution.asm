; LeetCode 3760. Maximum Substrings With Distinct Start
; int maxDistinct(char *s)
; 每个子串的首字符必须互不相同，所以答案就是字符串中不同字符的个数。
;
; System V AMD64 ABI: rdi = s

default rel

section .bss
align 4
seen_char:  resd 26

section .text
global maxDistinct
maxDistinct:
    lea     r11, [rel seen_char]
    xor     eax, eax
    xor     r8d, r8d
.clr:
    cmp     eax, 26
    jge     .scan
    mov     dword [r11 + rax*4], 0
    inc     eax
    jmp     .clr
.scan:
    movzx   ecx, byte [rdi]
    test    ecx, ecx
    jz      .done
    sub     ecx, 97
    movsxd  rcx, ecx
    cmp     dword [r11 + rcx*4], 0
    jne     .next
    mov     dword [r11 + rcx*4], 1
    inc     r8d
.next:
    inc     rdi
    jmp     .scan
.done:
    mov     eax, r8d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits