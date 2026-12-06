; LeetCode 1904. The Number of Full Rounds You Have Played
; int numberOfRounds(char *loginTime, char *logoutTime)
; 把时间解析成分钟。若登出时间早于登录时间则加一天。
; 登录时间向上取整到 15 分钟，登出时间向下取整到 15 分钟，
; 两者之差除以 15 即完整回合数。
;
; System V AMD64 ABI: rdi = loginTime, rsi = logoutTime, 返回值 eax

default rel

section .text
global numberOfRounds
numberOfRounds:
    ; 解析登录时间
    movzx   eax, byte [rdi]
    sub     eax, '0'
    imul    eax, eax, 10
    movzx   ecx, byte [rdi + 1]
    sub     ecx, '0'
    add     eax, ecx
    imul    eax, eax, 60
    movzx   ecx, byte [rdi + 3]
    sub     ecx, '0'
    imul    ecx, ecx, 10
    movzx   edx, byte [rdi + 4]
    sub     edx, '0'
    add     ecx, edx
    add     eax, ecx
    mov     r8d, eax                ; login 分钟数

    ; 解析登出时间
    movzx   eax, byte [rsi]
    sub     eax, '0'
    imul    eax, eax, 10
    movzx   ecx, byte [rsi + 1]
    sub     ecx, '0'
    add     eax, ecx
    imul    eax, eax, 60
    movzx   ecx, byte [rsi + 3]
    sub     ecx, '0'
    imul    ecx, ecx, 10
    movzx   edx, byte [rsi + 4]
    sub     edx, '0'
    add     ecx, edx
    add     eax, ecx
    mov     r9d, eax                ; logout 分钟数

    cmp     r9d, r8d
    jge     .no_day
    add     r9d, 1440
.no_day:
    mov     ecx, 15

    ; login 向上取整
    lea     eax, [r8 + 14]
    xor     edx, edx
    div     ecx
    imul    eax, eax, 15
    mov     r8d, eax

    ; logout 向下取整
    mov     eax, r9d
    xor     edx, edx
    div     ecx
    imul    eax, eax, 15
    mov     r9d, eax

    sub     r9d, r8d
    jle     .zero
    mov     eax, r9d
    xor     edx, edx
    div     ecx
    ret
.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
