; LeetCode 551. Student Attendance Record I
; bool checkRecord(char *s)
;
; 规则：'A' 不超过 1 次，且不出现连续三个 'L'。

default rel

section .text

global checkRecord
checkRecord:
    xor     eax, eax                 ; A 个数
    xor     ecx, ecx                 ; 连续 L
    xor     edx, edx                 ; 下标
.loop:
    movsx   r8d, byte [rdi + rdx]
    test    r8d, r8d
    jz      .ok
    cmp     r8b, 'A'
    jne     .chkL
    inc     eax
    cmp     eax, 1
    jg      .no
    xor     ecx, ecx
    jmp     .next
.chkL:
    cmp     r8b, 'L'
    jne     .reset
    inc     ecx
    cmp     ecx, 3
    jge     .no
    jmp     .next
.reset:
    xor     ecx, ecx
.next:
    inc     edx
    jmp     .loop
.ok:
    mov     eax, 1
    ret
.no:
    xor     eax, eax
    ret