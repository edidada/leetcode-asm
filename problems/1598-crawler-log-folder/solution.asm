; LeetCode 1598. Crawler Log Folder
; int minOperations(char **logs, int logsSize)
; 维护当前目录深度：普通文件夹加一，"../" 减一（不小于 0），"./" 不变。
;
; System V AMD64 ABI: rdi = logs, esi = logsSize

default rel

section .text
global minOperations
minOperations:
    xor     eax, eax                ; depth = 0
    xor     ecx, ecx                ; i = 0

.loop:
    cmp     ecx, esi
    jge     .done
    mov     r8, qword [rdi + rcx*8]
    cmp     byte [r8], '.'
    jne     .up
    cmp     byte [r8 + 1], '.'
    jne     .next                   ; "./" -> no change
    test    eax, eax
    jz      .next                   ; already at root
    dec     eax
    jmp     .next

.up:
    inc     eax

.next:
    inc     ecx
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
