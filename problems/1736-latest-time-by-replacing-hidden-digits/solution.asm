; LeetCode 1736. Latest Time by Replacing Hidden Digits
; char *maximumTime(char *time)
; 从左到右把 '?' 替换成能得到的最大合法数字，直接原地修改。
;
; System V AMD64 ABI: rdi = time, 返回值 rax = 同一字符串指针

default rel

section .text
global maximumTime
maximumTime:
    mov     rax, rdi                ; 返回值就是原字符串

    cmp     byte [rdi], '?'         ; 小时十位
    jne     .hour_ones
    mov     byte [rdi], '2'
    cmp     byte [rdi + 1], '?'     ; 个位未知时保持 2
    je      .hour_ones
    cmp     byte [rdi + 1], '4'     ; 个位 >= 4 时十位只能取 1
    jl      .hour_ones
    mov     byte [rdi], '1'

.hour_ones:
    cmp     byte [rdi + 1], '?'
    jne     .minute_tens
    mov     byte [rdi + 1], '9'
    cmp     byte [rdi], '2'         ; 23 是最大小时
    jne     .minute_tens
    mov     byte [rdi + 1], '3'

.minute_tens:
    cmp     byte [rdi + 3], '?'
    jne     .minute_ones
    mov     byte [rdi + 3], '5'

.minute_ones:
    cmp     byte [rdi + 4], '?'
    jne     .done
    mov     byte [rdi + 4], '9'

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
