; LeetCode 57. Insert Interval
; int **insert(int **intervals, int n, int *colSize, int *newInterval, int newLen,
;              int *returnSize, int **returnColumnSizes)

default rel

%define MAXRES 10000

section .bss
align 8
ii_ns:   resd 1
ii_ne:   resd 1
ii_buf:  resd MAXRES * 2
ii_out:  resq MAXRES
ii_cols: resd MAXRES

section .text

; ii_emit(ecx = start, edx = end)；r15d = 当前条数
ii_emit:
    mov     eax, r15d
    shl     eax, 1
    movsxd  rax, eax
    lea     rsi, [rel ii_buf]
    lea     rsi, [rsi + rax*4]
    mov     [rsi], ecx
    mov     [rsi + 4], edx
    lea     rax, [rel ii_out]
    movsxd  rdi, r15d
    mov     [rax + rdi*8], rsi
    lea     rax, [rel ii_cols]
    mov     dword [rax + rdi*4], 2
    inc     r15d
    ret

global insert
insert:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     r12, rdi
    mov     r13d, esi
    mov     r14, rcx
    mov     r10, r9
    mov     r11, [rsp + 56]

    mov     eax, [r14]
    mov     [rel ii_ns], eax
    mov     eax, [r14 + 4]
    mov     [rel ii_ne], eax
    xor     r15d, r15d
    xor     r8d, r8d

.loop1:
    cmp     r8d, r13d
    jge     .merge
    movsxd  rax, r8d
    mov     rsi, [r12 + rax*8]
    mov     edx, [rsi + 4]
    cmp     edx, [rel ii_ns]
    jge     .merge
    mov     ecx, [rsi]
    call    ii_emit
    inc     r8d
    jmp     .loop1

.merge:
    cmp     r8d, r13d
    jge     .new
    movsxd  rax, r8d
    mov     rsi, [r12 + rax*8]
    mov     ecx, [rsi]
    cmp     ecx, [rel ii_ne]
    jg      .new
    cmp     ecx, [rel ii_ns]
    jge     .m1
    mov     [rel ii_ns], ecx
.m1:
    mov     edx, [rsi + 4]
    cmp     edx, [rel ii_ne]
    jle     .m2
    mov     [rel ii_ne], edx
.m2:
    inc     r8d
    jmp     .merge

.new:
    mov     ecx, [rel ii_ns]
    mov     edx, [rel ii_ne]
    call    ii_emit

.rest:
    cmp     r8d, r13d
    jge     .fin
    movsxd  rax, r8d
    mov     rsi, [r12 + rax*8]
    mov     ecx, [rsi]
    mov     edx, [rsi + 4]
    call    ii_emit
    inc     r8d
    jmp     .rest

.fin:
    mov     [r10], r15d
    lea     rax, [rel ii_cols]
    mov     [r11], rax
    lea     rax, [rel ii_out]

    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
