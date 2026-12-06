; LeetCode 2409. Count Days Spent Together
; int countDaysTogether(char *arriveAlice, char *leaveAlice,
;                       char *arriveBob, char *leaveBob)
; 把 "MM-DD" 转成一年中的第几天，然后求两个区间的交集长度。
; 2023 年不是闰年，2 月按 28 天计算。
;
; System V AMD64 ABI: rdi, rsi, rdx, rcx = 四个日期字符串，返回值 eax

default rel

section .rodata
align 2
month_cum:
    dw 0, 31, 59, 90, 120, 151, 181, 212, 243, 273, 304, 334

section .text

; 把 "MM-DD" 转成一年中的第几天；rdi = 字符串，返回 eax
doy:
    movzx   eax, byte [rdi]
    sub     eax, '0'
    imul    eax, eax, 10
    movzx   ecx, byte [rdi + 1]
    sub     ecx, '0'
    add     eax, ecx                ; 月份
    movzx   edx, byte [rdi + 3]
    sub     edx, '0'
    imul    edx, edx, 10
    movzx   ecx, byte [rdi + 4]
    sub     ecx, '0'
    add     edx, ecx                ; 日
    lea     rsi, [rel month_cum]
    dec     eax
    movzx   eax, word [rsi + rax*2] ; 本月之前的天数
    add     eax, edx
    ret

global countDaysTogether
countDaysTogether:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; arriveAlice
    mov     r13, rsi                ; leaveAlice
    mov     r14, rdx                ; arriveBob
    mov     r15, rcx                ; leaveBob

    mov     rdi, r12
    call    doy
    mov     r8d, eax                ; alice 到达
    mov     rdi, r14
    call    doy
    cmp     eax, r8d
    jge     .start_b
    mov     r9d, r8d                ; start = max
    jmp     .end_side
.start_b:
    mov     r9d, eax

.end_side:
    mov     rdi, r13
    call    doy
    mov     r10d, eax               ; alice 离开
    mov     rdi, r15
    call    doy
    cmp     eax, r10d
    jle     .end_b
    mov     r11d, r10d              ; end = min
    jmp     .finish
.end_b:
    mov     r11d, eax

.finish:
    mov     eax, r11d
    sub     eax, r9d
    inc     eax                     ; 区间长度
    cmp     eax, 0
    jg      .ret
    xor     eax, eax
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
