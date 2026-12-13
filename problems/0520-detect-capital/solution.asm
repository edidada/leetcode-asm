; LeetCode 520. Detect Capital
; bool detectCapitalUse(char *word)
;
; 合法情形：全小写、全大写、仅首字母大写。

default rel

section .text

global detectCapitalUse
detectCapitalUse:
    xor     eax, eax                 ; 大写字母数
    xor     ecx, ecx                 ; 长度
    xor     r8d, r8d                 ; 首字母是否大写
.loop:
    movsx   edx, byte [rdi + rcx]
    test    edx, edx
    jz      .done
    cmp     dl, 'A'
    jb      .next
    cmp     dl, 'Z'
    ja      .next
    inc     eax
    test    ecx, ecx
    jnz     .next
    mov     r8d, 1
.next:
    inc     ecx
    jmp     .loop
.done:
    test    eax, eax
    jz      .yes
    cmp     eax, ecx
    je      .yes
    cmp     eax, 1
    jne     .no
    test    r8d, r8d
    jz      .no
.yes:
    mov     eax, 1
    ret
.no:
    xor     eax, eax
    ret