; LeetCode 1185. Day of the Week
; char *dayOfTheWeek(int day, int month, int year)
; 使用 Zeller 同余公式计算星期几，再把名称复制到静态缓冲区。
;
; System V AMD64 ABI: edi = day, esi = month, edx = year, 返回值 rax

default rel

section .rodata
align 1
; 固定 10 字节一个名称，方便按索引复制
day_names:
    db "Saturday", 0, 0
    db "Sunday", 0, 0, 0, 0
    db "Monday", 0, 0, 0, 0
    db "Tuesday", 0, 0, 0
    db "Wednesday", 0
    db "Thursday", 0, 0
    db "Friday", 0, 0, 0, 0

section .bss
day_name_buffer:
    resb 10

section .text
global dayOfTheWeek
dayOfTheWeek:
    ; 1、2 月看作上一年的 13、14 月
    cmp     esi, 3
    jge     .month_ok
    add     esi, 12
    dec     edx
.month_ok:
    ; J = year / 100, K = year % 100
    mov     eax, edx
    xor     edx, edx
    mov     r8d, 100
    div     r8d
    mov     r9d, eax                ; J
    mov     r10d, edx               ; K

    ; h = q + 13*(m+1)/5 + K + K/4 + J/4 + 5*J
    mov     eax, esi
    inc     eax
    imul    eax, eax, 13
    xor     edx, edx
    mov     r8d, 5
    div     r8d
    add     eax, edi                ; + day
    add     eax, r10d               ; + K
    mov     r11d, r10d
    shr     r11d, 2
    add     eax, r11d               ; + K/4
    mov     r11d, r9d
    shr     r11d, 2
    add     eax, r11d               ; + J/4
    imul    r9d, r9d, 5
    add     eax, r9d                ; + 5*J

    xor     edx, edx
    mov     r8d, 7
    div     r8d
    mov     eax, edx                ; h: 0=Sat, 1=Sun, ...

    lea     r8, [rel day_names]
    imul    eax, eax, 10
    add     r8, rax
    lea     r9, [rel day_name_buffer]
    xor     ecx, ecx
.copy:
    cmp     ecx, 10
    jge     .done
    mov     dl, byte [r8 + rcx]
    mov     byte [r9 + rcx], dl
    inc     ecx
    jmp     .copy

.done:
    mov     rax, r9
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
