; LeetCode 1507. Reformat Date
; char *reformatDate(char *date)
; 解析 "日 月 年" 格式，输出 "YYYY-MM-DD"。
;
; System V AMD64 ABI: rdi = date, 返回值 rax = 结果字符串

default rel

section .rodata
month_names:
    db "Jan", 0
    db "Feb", 0
    db "Mar", 0
    db "Apr", 0
    db "May", 0
    db "Jun", 0
    db "Jul", 0
    db "Aug", 0
    db "Sep", 0
    db "Oct", 0
    db "Nov", 0
    db "Dec", 0

section .bss
align 1
reformat_date_buffer:
    resb 16

section .text
global reformatDate
reformatDate:
    lea     rsi, [rel reformat_date_buffer]

    ; 解析日
    xor     r8d, r8d
    xor     ecx, ecx
.parse_day:
    movzx   eax, byte [rdi + rcx]
    sub     eax, '0'
    cmp     eax, 9
    ja      .day_done
    imul    r8d, r8d, 10
    add     r8d, eax
    inc     ecx
    jmp     .parse_day
.day_done:
    ; 找到第一个空格，月份紧随其后
.skip_to_month:
    cmp     byte [rdi + rcx], ' '
    je      .month_start
    inc     ecx
    jmp     .skip_to_month
.month_start:
    inc     ecx
    lea     r9, [rel month_names]
    xor     r10d, r10d
.month_loop:
    mov     eax, r10d
    shl     eax, 2
    movzx   edx, byte [r9 + rax]
    cmp     dl, byte [rdi + rcx]
    jne     .month_next
    movzx   edx, byte [r9 + rax + 1]
    cmp     dl, byte [rdi + rcx + 1]
    jne     .month_next
    movzx   edx, byte [r9 + rax + 2]
    cmp     dl, byte [rdi + rcx + 2]
    jne     .month_next
    jmp     .month_found
.month_next:
    inc     r10d
    cmp     r10d, 12
    jl      .month_loop
    xor     r10d, r10d              ; 理论上不会到这里
.month_found:
    inc     r10d                    ; 1..12

    ; 跳到年份
    add     ecx, 3
    cmp     byte [rdi + rcx], ' '
    jne     .year_start
    inc     ecx
.year_start:
    xor     r11d, r11d
    mov     edx, 4
.parse_year:
    movzx   eax, byte [rdi + rcx]
    sub     eax, '0'
    imul    r11d, r11d, 10
    add     r11d, eax
    inc     ecx
    dec     edx
    jnz     .parse_year

    ; 写年份
    mov     eax, r11d
    xor     edx, edx
    mov     ecx, 1000
    div     ecx
    add     al, '0'
    mov     byte [rsi], al
    mov     eax, edx
    xor     edx, edx
    mov     ecx, 100
    div     ecx
    add     al, '0'
    mov     byte [rsi + 1], al
    mov     eax, edx
    xor     edx, edx
    mov     ecx, 10
    div     ecx
    add     al, '0'
    mov     byte [rsi + 2], al
    add     dl, '0'
    mov     byte [rsi + 3], dl

    mov     byte [rsi + 4], '-'

    ; 写月份
    mov     eax, r10d
    xor     edx, edx
    mov     ecx, 10
    div     ecx
    add     al, '0'
    mov     byte [rsi + 5], al
    add     dl, '0'
    mov     byte [rsi + 6], dl

    mov     byte [rsi + 7], '-'

    ; 写日
    mov     eax, r8d
    xor     edx, edx
    mov     ecx, 10
    div     ecx
    add     al, '0'
    mov     byte [rsi + 8], al
    add     dl, '0'
    mov     byte [rsi + 9], dl

    mov     byte [rsi + 10], 0
    mov     rax, rsi
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
