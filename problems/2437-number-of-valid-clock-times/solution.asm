; LeetCode 2437. Number of Valid Clock Times
; int countTime(char *time)
; 枚举 00:00 到 23:59 的所有 1440 个时刻，逐位与模式比较，
; '?' 可以匹配任意数字，':' 必须匹配。
;
; System V AMD64 ABI: rdi = time, 返回值 eax

default rel

section .text
global countTime
countTime:
    push    r12
    push    r13

    mov     r12, rdi                ; time
    xor     r8d, r8d                ; 合法时刻数
    xor     r9d, r9d                ; 小时
.hour:
    cmp     r9d, 24
    jge     .done
    xor     r10d, r10d              ; 分钟
.minute:
    cmp     r10d, 60
    jge     .next_hour

    mov     eax, r9d                ; 小时的十位、个位
    xor     edx, edx
    mov     ecx, 10
    div     ecx
    add     al, '0'
    mov     r13b, dl
    add     r13b, '0'

    cmp     byte [r12], '?'
    je      .hour_tens_ok
    cmp     byte [r12], al
    jne     .next_minute
.hour_tens_ok:
    cmp     byte [r12 + 1], '?'
    je      .hour_ones_ok
    cmp     byte [r12 + 1], r13b
    jne     .next_minute
.hour_ones_ok:
    cmp     byte [r12 + 2], ':'
    jne     .next_minute

    mov     eax, r10d               ; 分钟的十位、个位
    xor     edx, edx
    div     ecx                     ; ecx 仍为 10
    add     al, '0'
    mov     r13b, dl
    add     r13b, '0'

    cmp     byte [r12 + 3], '?'
    je      .minute_tens_ok
    cmp     byte [r12 + 3], al
    jne     .next_minute
.minute_tens_ok:
    cmp     byte [r12 + 4], '?'
    je      .match
    cmp     byte [r12 + 4], r13b
    jne     .next_minute
.match:
    inc     r8d
.next_minute:
    inc     r10d
    jmp     .minute
.next_hour:
    inc     r9d
    jmp     .hour
.done:
    mov     eax, r8d
    pop     r13
    pop     r12
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
