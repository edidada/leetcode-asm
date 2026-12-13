; LeetCode 520. Detect Capital
; bool detectCapitalUse(char *word)
;
; 统计大写字母个数，合法情况只有三种：全大写、全小写、仅首字母大写。

default rel

section .text

global detectCapitalUse
detectCapitalUse:
    xor     ecx, ecx
    xor     edx, edx
.loop:
    movzx   eax, byte [rdi + rdx]
    test    al, al
    jz      .done
    inc     edx
    cmp     al, 65
    jb      .next
    cmp     al, 90
    ja      .next
    inc     ecx
.next:
    jmp     .loop
.done:
    test    ecx, ecx
    jz      .yes
    cmp     ecx, edx
    je      .yes
    cmp     ecx, 1
    jne     .no
    movzx   eax, byte [rdi]
    cmp     al, 65
    jb      .no
    cmp     al, 90
    ja      .no
.yes:
    mov     eax, 1
    ret
.no:
    xor     eax, eax
    ret
