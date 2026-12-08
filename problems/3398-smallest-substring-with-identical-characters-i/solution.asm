; LeetCode 3398. Smallest Substring With Identical Characters I
; int minLength(char *s, int numOps)
; 从小到大枚举答案长度 L，对每一段连续相同字符（长度 run）
; 需要的最少翻转次数是 run / (L + 1)，总次数不超过 numOps 即合法。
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
    mov     r8d, 1                      ; L
.L:
    cmp     r8d, r12d
    jg      .ret_n
    lea     r14d, [r8 + 1]              ; L + 1
    xor     ebx, ebx                    ; 总翻转次数
    xor     r9d, r9d                    ; i
.scan:
    cmp     r9d, r12d
    jge     .scan_done
    mov     al, byte [rdi + r9]
    mov     r10d, r9d
.run:
    inc     r10d
    cmp     r10d, r12d
    jge     .run_end
    cmp     al, byte [rdi + r10]
    je      .run
.run_end:
    mov     eax, r10d
    sub     eax, r9d                    ; run 长度
    xor     edx, edx
    div     r14d
    add     ebx, eax
    mov     r9d, r10d
    jmp     .scan
.scan_done:
    cmp     ebx, r13d
    jle     .found
    inc     r8d
    jmp     .L
.found:
    mov     eax, r8d
    jmp     .out
.ret_n:
    mov     eax, r12d
.out:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
