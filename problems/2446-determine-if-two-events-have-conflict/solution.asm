; LeetCode 2446. Determine if Two Events Have Conflict
; bool haveConflict(char **event1, int *event1Size, char **event2, int *event2Size)
; 把 "HH:MM" 转成分钟数，再用区间重叠条件判断。
;
; System V AMD64 ABI: rdi = event1, rsi = event1Size, rdx = event2,
;                    rcx = event2Size, 返回值 al

default rel

section .text
; rdi = "HH:MM" -> eax = 分钟数
ev_parse:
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
    ret

global haveConflict
haveConflict:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi                ; event1
    mov     rbp, rdx                ; event2

    mov     rdi, qword [rbx]
    call    ev_parse
    mov     r12d, eax               ; start1
    mov     rdi, qword [rbx + 8]
    call    ev_parse
    mov     r13d, eax               ; end1
    mov     rdi, qword [rbp]
    call    ev_parse
    mov     r14d, eax               ; start2
    mov     rdi, qword [rbp + 8]
    call    ev_parse
    mov     r15d, eax               ; end2

    xor     eax, eax
    cmp     r12d, r15d
    jg      .ret
    cmp     r14d, r13d
    jg      .ret
    mov     eax, 1
.ret:
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
