; LeetCode 551. Student Attendance Record I
; bool checkRecord(char *s)
; 最多一个 'A'，且不能出现连续三个 'L'。
;
; System V AMD64 ABI: rdi = s, 返回值 al

default rel

section .text
global checkRecord
checkRecord:
    xor     eax, eax                ; 'A' count
    xor     ecx, ecx                ; index
    xor     edx, edx                ; consecutive 'L'

.loop:
    mov     r8b, byte [rdi + rcx]
    test    r8b, r8b
    jz      .true
    cmp     r8b, 'A'
    jne     .not_absent
    inc     eax
    cmp     eax, 1
    jg      .false
    xor     edx, edx
    jmp     .next

.not_absent:
    cmp     r8b, 'L'
    jne     .reset_late
    inc     edx
    cmp     edx, 3
    jge     .false
    jmp     .next

.reset_late:
    xor     edx, edx

.next:
    inc     ecx
    jmp     .loop

.true:
    mov     eax, 1
    ret

.false:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
