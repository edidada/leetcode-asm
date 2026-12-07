; LeetCode 3114. Latest Time You Can Obtain After Replacing Characters
; char *findLatestTime(char *s)
; 原地贪心替换：先确定小时十位，再确定小时个位，最后替换分钟。
;
; System V AMD64 ABI: rdi = s, 返回值 rax

default rel

section .text
global findLatestTime
findLatestTime:
    cmp     byte [rdi], '?'
    jne     .hour_tens_done
    mov     al, byte [rdi + 1]
    cmp     al, '?'
    je      .set_two
    cmp     al, '3'
    jle     .set_two
    mov     byte [rdi], '1'
    jmp     .hour_tens_done
.set_two:
    mov     byte [rdi], '2'

.hour_tens_done:
    cmp     byte [rdi + 1], '?'
    jne     .hour_ones_done
    cmp     byte [rdi], '2'
    jne     .set_nine
    mov     byte [rdi + 1], '3'
    jmp     .hour_ones_done
.set_nine:
    mov     byte [rdi + 1], '9'

.hour_ones_done:
    cmp     byte [rdi + 3], '?'
    jne     .minute_tens_done
    mov     byte [rdi + 3], '5'
.minute_tens_done:
    cmp     byte [rdi + 4], '?'
    jne     .done
    mov     byte [rdi + 4], '9'
.done:
    mov     rax, rdi
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
