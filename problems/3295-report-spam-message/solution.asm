; LeetCode 3295. Report Spam Message
; bool reportSpam(char **message, int messageSize,
;                 char **bannedWords, int bannedWordsSize)
; 统计 message 中出现在 bannedWords 里的单词个数（按出现次数计），
; 达到 2 个即返回 true。
;
; System V AMD64 ABI: rdi = message, esi = messageSize,
;                     rdx = bannedWords, ecx = bannedWordsSize, 返回值 eax

default rel

section .text
global reportSpam
reportSpam:
    push    rbx
    push    rbp
    xor     r8d, r8d                ; 命中次数
    xor     r9d, r9d                ; message 下标
.msg_loop:
    cmp     r9d, esi
    jge     .done
    mov     r10, qword [rdi + r9*8]
    xor     r11d, r11d
.ban_loop:
    cmp     r11d, ecx
    jge     .next_msg
    mov     rbp, qword [rdx + r11*8]
    xor     ebx, ebx
.cmp:
    mov     al, byte [r10 + rbx]
    cmp     al, byte [rbp + rbx]
    jne     .diff
    test    al, al
    jz      .match
    inc     ebx
    jmp     .cmp
.diff:
    inc     r11d
    jmp     .ban_loop
.match:
    inc     r8d
    cmp     r8d, 2
    jge     .true
.next_msg:
    inc     r9d
    jmp     .msg_loop
.done:
    xor     eax, eax
    cmp     r8d, 2
    setge   al
    pop     rbp
    pop     rbx
    ret
.true:
    mov     eax, 1
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
