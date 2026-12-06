; LeetCode 3606. Coupon Code Validator
; char **validateCoupons(char **code, char **line, unsigned char *active, int n, int *returnSize)
; 先校验标识符字符集与业务类别，再按类别顺序、类别内字典序做插入排序后返回。
;
; System V AMD64 ABI

default rel

section .bss
align 8
cv_out:
    resq 128
cv_rank:
    resd 128

section .text
; rdi = 字符串 -> eax 是否为合法标识符
cv_valid:
    xor     ecx, ecx
.ck:
    movzx   eax, byte [rdi + rcx]
    test    al, al
    jz      .end
    cmp     al, 95
    je      .ok
    cmp     al, 48
    jl      .bad
    cmp     al, 57
    jle     .ok
    cmp     al, 65
    jl      .bad
    cmp     al, 90
    jle     .ok
    cmp     al, 97
    jl      .bad
    cmp     al, 122
    jle     .ok
    jmp     .bad
.ok:
    inc     ecx
    jmp     .ck
.end:
    test    ecx, ecx
    jz      .bad
    mov     eax, 1
    ret
.bad:
    xor     eax, eax
    ret

; rdi, rsi -> eax 符号比较
cv_strcmp:
    xor     ecx, ecx
.cmp:
    mov     al, byte [rdi + rcx]
    mov     dl, byte [rsi + rcx]
    cmp     al, dl
    jne     .diff
    test    al, al
    jz      .same
    inc     ecx
    jmp     .cmp
.diff:
    movzx   eax, al
    movzx   edx, dl
    sub     eax, edx
    ret
.same:
    xor     eax, eax
    ret

; rdi = 字符串 -> eax 类别序号或 -1
cv_line:
    push    rdi
    lea     rsi, [rel lb0]
    call    cv_strcmp
    pop     rdi
    test    eax, eax
    jz      .r0
    push    rdi
    lea     rsi, [rel lb1]
    call    cv_strcmp
    pop     rdi
    test    eax, eax
    jz      .r1
    push    rdi
    lea     rsi, [rel lb2]
    call    cv_strcmp
    pop     rdi
    test    eax, eax
    jz      .r2
    push    rdi
    lea     rsi, [rel lb3]
    call    cv_strcmp
    pop     rdi
    test    eax, eax
    jz      .r3
    mov     eax, -1
    ret
.r0:
    xor     eax, eax
    ret
.r1:
    mov     eax, 1
    ret
.r2:
    mov     eax, 2
    ret
.r3:
    mov     eax, 3
    ret

global validateCoupons
validateCoupons:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 24
    mov     rbx, rdi
    mov     rbp, rsi
    mov     r12, rdx
    mov     r13d, ecx
    mov     [rsp + 8], r8
    lea     r14, [rel cv_out]
    lea     r15, [rel cv_rank]
    xor     ecx, ecx
    xor     r11d, r11d
.collect:
    cmp     ecx, r13d
    jge     .sort
    cmp     byte [r12 + rcx], 0
    je      .collect_next
    mov     rdi, [rbx + rcx * 8]
    mov     [rsp], ecx
    mov     [rsp + 16], r11d
    call    cv_valid
    mov     ecx, [rsp]
    mov     r11d, [rsp + 16]
    test    eax, eax
    jz      .collect_next
    mov     rdi, [rbp + rcx * 8]
    call    cv_line
    mov     ecx, [rsp]
    mov     r11d, [rsp + 16]
    cmp     eax, 0
    jl      .collect_next
    mov     [r15 + r11 * 4], eax
    mov     rdi, [rbx + rcx * 8]
    mov     [r14 + r11 * 8], rdi
    inc     r11d
.collect_next:
    inc     ecx
    jmp     .collect
.sort:
    mov     r13d, r11d
    mov     ecx, 1
.outer:
    cmp     ecx, r13d
    jge     .done
    mov     r8, [r14 + rcx * 8]
    mov     r9d, [r15 + rcx * 4]
    mov     r10d, ecx
    dec     r10d
.inner:
    cmp     r10d, 0
    jl      .place
    mov     eax, [r15 + r10 * 4]
    cmp     eax, r9d
    jg      .shift
    jl      .place
    mov     rdi, [r14 + r10 * 8]
    mov     rsi, r8
    mov     [rsp], r10d
    call    cv_strcmp
    mov     r10d, [rsp]
    test    eax, eax
    jle     .place
.shift:
    mov     rax, [r14 + r10 * 8]
    mov     [r14 + r10 * 8 + 8], rax
    mov     eax, [r15 + r10 * 4]
    mov     [r15 + r10 * 4 + 4], eax
    dec     r10d
    jmp     .inner
.place:
    inc     r10d
    mov     [r14 + r10 * 8], r8
    mov     [r15 + r10 * 4], r9d
    inc     ecx
    jmp     .outer
.done:
    mov     rax, [rsp + 8]
    mov     dword [rax], r13d
    mov     rax, r14
    add     rsp, 24
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .rodata
lb0: db "electronics", 0
lb1: db "grocery", 0
lb2: db "pharmacy", 0
lb3: db "restaurant", 0

section .note.GNU-stack noalloc noexec nowrite progbits
