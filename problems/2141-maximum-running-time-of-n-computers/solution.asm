; LeetCode 2141. Maximum Running Time of N Computers
; long long maxRunTime(int n, int* batteries, int batteriesSize)
;
; 答案二分：给定 t，可运行总时长 = Σ min(b_i, t)，只需判断是否 >= n*t。

section .text
global maxRunTime
maxRunTime:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    push    rbp
    mov     r12d, edi                ; n
    mov     rbx, rsi
    mov     r13d, edx                ; m
    xor     r14, r14                 ; 总和
    xor     ecx, ecx
.sum:
    cmp     ecx, r13d
    jge     .sumd
    movsxd  rax, ecx
    movsxd  rdx, dword [rbx + rax*4]
    add     r14, rdx
    inc     ecx
    jmp     .sum
.sumd:
    xor     r15, r15                 ; lo = 1
    inc     r15
    mov     rax, r14
    xor     rdx, rdx
    movsxd  rcx, r12d
    div     rcx                      ; hi = sum / n
    mov     rbp, rax
.bs:
    cmp     r15, rbp
    jg      .bsd
    mov     rax, r15
    add     rax, rbp
    shr     rax, 1                   ; mid
    ; 检查 mid
    xor     r8, r8                   ; 可用总量
    xor     ecx, ecx
.chk:
    cmp     ecx, r13d
    jge     .chkd
    movsxd  rdx, ecx
    movsxd  r9, dword [rbx + rdx*4]
    cmp     r9, rax
    jle     .addv
    mov     r9, rax
.addv:
    add     r8, r9
    inc     ecx
    jmp     .chk
.chkd:
    mov     r10, rax
    movsxd  r11, r12d
    imul    r10, r11                 ; need = mid*n
    cmp     r8, r10
    jl      .lower
    mov     r15, rax
    inc     r15
    jmp     .bs
.lower:
    mov     rbp, rax
    dec     rbp
    jmp     .bs
.bsd:
    mov     rax, rbp
    pop     rbp
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
