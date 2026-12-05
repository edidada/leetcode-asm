; LeetCode 1154. Day of the Year
; int dayOfYear(char *date)
; 解析 YYYY-MM-DD，累加当月之前的天数并加上日期；
; 闰年且月份大于 2 时额外加 1。
;
; System V AMD64 ABI: rdi = date, 返回值 eax

default rel

section .rodata
align 4
month_prefix:
    dd 0, 0, 31, 59, 90, 120, 151, 181, 212, 243, 273, 304, 334

section .text
global dayOfYear
dayOfYear:
    ; 解析年份（4 位）
    xor     eax, eax
    xor     ecx, ecx
.parse_year:
    movzx   edx, byte [rdi + rcx]
    sub     edx, '0'
    imul    eax, eax, 10
    add     eax, edx
    inc     ecx
    cmp     ecx, 4
    jl      .parse_year
    mov     r8d, eax                ; year

    ; 判断闰年: y%4==0 && (y%100!=0 || y%400==0)
    xor     r9d, r9d                ; leap = 0
    mov     eax, r8d
    xor     edx, edx
    mov     ecx, 4
    div     ecx
    test    edx, edx
    jnz     .not_leap
    mov     eax, r8d
    xor     edx, edx
    mov     ecx, 100
    div     ecx
    test    edx, edx
    jnz     .is_leap
    mov     eax, r8d
    xor     edx, edx
    mov     ecx, 400
    div     ecx
    test    edx, edx
    jz      .is_leap
.not_leap:
    jmp     .parse_month
.is_leap:
    mov     r9d, 1

.parse_month:
    ; 解析月份（第 5、6 个字符）
    movzx   ecx, byte [rdi + 5]
    sub     ecx, '0'
    imul    ecx, ecx, 10
    movzx   edx, byte [rdi + 6]
    sub     edx, '0'
    add     ecx, edx                ; month

    ; 解析日期（第 8、9 个字符）
    movzx   edx, byte [rdi + 8]
    sub     edx, '0'
    imul    edx, edx, 10
    movzx   esi, byte [rdi + 9]
    sub     esi, '0'
    add     edx, esi                ; day

    lea     r10, [rel month_prefix]
    mov     eax, dword [r10 + rcx*4]
    add     eax, edx

    cmp     ecx, 2
    jle     .done
    test    r9d, r9d
    jz      .done
    inc     eax

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
