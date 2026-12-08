; LeetCode 3399. Smallest Substring With Identical Characters II
; int minLength(char *s, int numOps)
; 二分答案 L，判定用贪心：
;   - L == 1 时，目标是没有相邻相同字符，只能是 '0'/'1' 交替，
;     取两种交替模式里失配数的较小者；
;   - L >= 2 时，每段连续相同字符长度 run 需要 run / (L + 1) 次翻转。
;
; System V AMD64 ABI: rdi = s, esi = numOps

default rel

section .text
global minLength
minLength:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r13d, esi                   ; numOps
    xor     eax, eax
.slen:
    cmp     byte [rdi + rax], 0
    je      .slen_done
    inc     eax
    jmp     .slen
.slen_done:
    mov     r12d, eax                   ; n
    mov     ebx, 1                      ; lo
    mov     ebp, r12d                   ; hi
.bs:
    cmp     ebx, ebp
    jge     .bs_done
    lea     r14d, [rbx + rbp]
    sar     r14d, 1                     ; mid
    mov     ecx, r14d
    call    ml2_check
    test    eax, eax
    jz      .bs_lo
    mov     ebp, r14d
    jmp     .bs
.bs_lo:
    lea     ebx, [r14 + 1]
    jmp     .bs
.bs_done:
    mov     eax, ebx
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; 判定：rdi = s，ecx = L，r12d = n，r13d = numOps；返回 eax = 1/0
ml2_check:
    cmp     ecx, 1
    jne     .general
    xor     r8d, r8d                    ; 与 "0101..." 的失配数
    xor     r9d, r9d
.alt:
    cmp     r9d, r12d
    jge     .alt_done
    mov     eax, r9d
    and     eax, 1
    add     eax, '0'
    cmp     al, byte [rdi + r9]
    je      .alt_next
    inc     r8d
.alt_next:
    inc     r9d
    jmp     .alt
.alt_done:
    mov     eax, r12d
    sub     eax, r8d                    ; 与 "1010..." 的失配数
    cmp     r8d, eax
    jle     .alt_use0
    mov     r8d, eax
.alt_use0:
    xor     eax, eax
    cmp     r8d, r13d
    jg      .cret
    mov     eax, 1
.cret:
    ret
.general:
    lea     r10d, [rcx + 1]             ; L + 1
    xor     r8d, r8d                    ; 需要的翻转总数
    xor     r9d, r9d
.gr_scan:
    cmp     r9d, r12d
    jge     .gr_done
    mov     al, byte [rdi + r9]
    mov     r11d, r9d
.gr_run:
    inc     r11d
    cmp     r11d, r12d
    jge     .gr_end
    cmp     al, byte [rdi + r11]
    je      .gr_run
.gr_end:
    mov     eax, r11d
    sub     eax, r9d
    xor     edx, edx
    div     r10d
    add     r8d, eax
    mov     r9d, r11d
    jmp     .gr_scan
.gr_done:
    xor     eax, eax
    cmp     r8d, r13d
    jg      .gret
    mov     eax, 1
.gret:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
