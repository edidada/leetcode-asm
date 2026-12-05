; LeetCode 520. Detect Capital
; bool detectCapitalUse(char *word)
; 合法情况：全大写、全小写、或只有首字母大写。
;
; System V AMD64 ABI: rdi = word, 返回值 al

default rel

section .text
global detectCapitalUse
detectCapitalUse:
    xor     ecx, ecx                ; length
    xor     edx, edx                ; uppercase count
    xor     r9d, r9d                ; first char uppercase?

    mov     al, byte [rdi]
    cmp     al, 'A'
    jb      .scan
    cmp     al, 'Z'
    ja      .scan
    mov     r9d, 1

.scan:
    mov     al, byte [rdi + rcx]
    test    al, al
    jz      .check
    cmp     al, 'A'
    jb      .next
    cmp     al, 'Z'
    ja      .next
    inc     edx

.next:
    inc     ecx
    jmp     .scan

.check:
    test    edx, edx
    jz      .true
    cmp     edx, ecx
    je      .true
    cmp     edx, 1
    jne     .false
    test    r9d, r9d
    jz      .false

.true:
    mov     eax, 1
    ret

.false:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
