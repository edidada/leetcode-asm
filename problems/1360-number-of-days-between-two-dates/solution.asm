; LeetCode 1360. Number of Days Between Two Dates
; int daysBetweenDates(char *date1, char *date2)
; 解析 YYYY-MM-DD，把日期换算成从公元 1 年 1 月 1 日起的天数，再相减取绝对值。
;
; System V AMD64 ABI: rdi = date1, rsi = date2, 返回值 eax

default rel

section .rodata
align 4
month_prefix:
    dd 0, 0, 31, 59, 90, 120, 151, 181, 212, 243, 273, 304, 334

section .text
global daysBetweenDates
daysBetweenDates:
    push    rbx
    push    r12
    mov     rbx, rsi                ; 保存 date2
    call    date_to_day
    mov     r12d, eax
    mov     rdi, rbx
    call    date_to_day
    sub     eax, r12d
    mov     edx, eax
    sar     edx, 31
    xor     eax, edx
    sub     eax, edx                ; 取绝对值
    pop     r12
    pop     rbx
    ret

; 把 "YYYY-MM-DD" 转换成天数（公元 1 年 1 月 1 日为第 1 天）
; 输入: rdi = 日期字符串；输出: eax
date_to_day:
    xor     r10d, r10d
    xor     ecx, ecx
.parse_year:
    movzx   eax, byte [rdi + rcx]
    sub     eax, '0'
    imul    r10d, r10d, 10
    add     r10d, eax
    inc     ecx
    cmp     ecx, 4
    jl      .parse_year             ; r10d = year

    movzx   eax, byte [rdi + 5]
    sub     eax, '0'
    imul    eax, eax, 10
    movzx   ecx, byte [rdi + 6]
    sub     ecx, '0'
    add     eax, ecx
    mov     r8d, eax                ; month

    movzx   eax, byte [rdi + 8]
    sub     eax, '0'
    imul    eax, eax, 10
    movzx   ecx, byte [rdi + 9]
    sub     ecx, '0'
    add     eax, ecx
    mov     r11d, eax               ; day

    mov     eax, r10d
    dec     eax                     ; year - 1
    imul    r9d, eax, 365
    mov     esi, eax
    xor     edx, edx
    mov     ecx, 4
    div     ecx
    add     r9d, eax
    mov     eax, esi
    xor     edx, edx
    mov     ecx, 100
    div     ecx
    sub     r9d, eax
    mov     eax, esi
    xor     edx, edx
    mov     ecx, 400
    div     ecx
    add     r9d, eax                ; 之前整年的天数

    lea     rdx, [rel month_prefix]
    mov     ecx, r8d
    mov     eax, dword [rdx + rcx*4]
    add     r9d, eax                ; 当月之前的天数

    cmp     r8d, 2
    jle     .add_day
    mov     eax, r10d
    test    eax, 3
    jnz     .add_day
    xor     edx, edx
    mov     ecx, 400
    div     ecx
    test    edx, edx
    jz      .leap
    mov     eax, r10d
    xor     edx, edx
    mov     ecx, 100
    div     ecx
    test    edx, edx
    jz      .add_day
.leap:
    inc     r9d                     ; 闰年 3 月以后补一天

.add_day:
    add     r9d, r11d
    mov     eax, r9d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
