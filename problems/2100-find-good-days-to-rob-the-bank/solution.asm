; LeetCode 2100. Find Good Days to Rob the Bank
; int *goodDaysToRobBank(int *security, int securitySize, int time,
;                        int *returnSize)
; pre[i]：到 i 为止连续非递增的天数；
; suf[i]：从 i 开始连续非递减的天数；
; 当 pre[i] >= time 且 suf[i] >= time 时，第 i 天是合适的日子。
;
; System V AMD64 ABI: rdi = security, esi = securitySize, edx = time
;                     rcx = returnSize

default rel

section .bss
pre_buf:
    resd 100005
suf_buf:
    resd 100005
days_buf:
    resd 100005

section .text
global goodDaysToRobBank
goodDaysToRobBank:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14

    mov     r12, rdi                ; security
    mov     r13d, esi               ; n
    mov     r14d, edx               ; time
    mov     rbx, rcx                ; returnSize
    lea     rbp, [rel pre_buf]
    lea     r8, [rel suf_buf]
    lea     r9, [rel days_buf]

    ; ---- pre ----
    mov     dword [rbp], 0
    mov     ecx, 1
.pre_loop:
    cmp     ecx, r13d
    jge     .pre_done
    mov     eax, dword [r12 + rcx*4]
    mov     edx, dword [r12 + rcx*4 - 4]
    cmp     edx, eax
    jl      .pre_zero               ; 出现上升，连续性中断
    mov     edx, dword [rbp + rcx*4 - 4]
    inc     edx
    mov     dword [rbp + rcx*4], edx
    jmp     .pre_next
.pre_zero:
    mov     dword [rbp + rcx*4], 0
.pre_next:
    inc     ecx
    jmp     .pre_loop
.pre_done:

    ; ---- suf ----
    mov     eax, r13d
    dec     eax
    mov     dword [r8 + rax*4], 0
    dec     eax
.suf_loop:
    test    eax, eax
    js      .suf_done
    mov     edx, dword [r12 + rax*4]
    mov     esi, dword [r12 + rax*4 + 4]
    cmp     edx, esi
    jg      .suf_zero               ; 出现下降，连续性中断
    mov     esi, dword [r8 + rax*4 + 4]
    inc     esi
    mov     dword [r8 + rax*4], esi
    jmp     .suf_next
.suf_zero:
    mov     dword [r8 + rax*4], 0
.suf_next:
    dec     eax
    jmp     .suf_loop
.suf_done:

    ; ---- 扫描答案 ----
    xor     ecx, ecx                ; i
    xor     edx, edx                ; count
.scan:
    cmp     ecx, r13d
    jge     .scan_done
    cmp     dword [rbp + rcx*4], r14d
    jl      .scan_next
    cmp     dword [r8 + rcx*4], r14d
    jl      .scan_next
    mov     dword [r9 + rdx*4], ecx
    inc     edx
.scan_next:
    inc     ecx
    jmp     .scan
.scan_done:
    mov     dword [rbx], edx
    mov     rax, r9

    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
