; LeetCode 2303. Calculate Amount Paid in Taxes
; double calculateTax(int **brackets, int bracketsSize, int *bracketsColSize, int income)
; 按区间累加“金额 × 税率”。用整数计算总税额的百分之一，最后除以 100.0 得到 double。
;
; System V AMD64 ABI: rdi = brackets, esi = bracketsSize,
;                     rdx = bracketsColSize, ecx = income

default rel

section .text
global calculateTax
calculateTax:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi
    mov     r14d, ecx
    xor     r15, r15                ; total hundredths
    xor     ebx, ebx                ; previous upper bound
    xor     ebp, ebp                ; bracket index

.loop:
    cmp     ebp, r13d
    jge     .done
    cmp     r14d, ebx
    jle     .done

    mov     rax, qword [r12 + rbp*8]
    mov     r8d, dword [rax]        ; upper
    mov     r9d, dword [rax + 4]    ; percent

    mov     eax, r14d
    cmp     eax, r8d
    jle     .use_income
    mov     eax, r8d
.use_income:
    sub     eax, ebx                ; taxable amount in this bracket
    movsxd  rax, eax
    movsxd  r9, r9d
    imul    rax, r9
    add     r15, rax                ; amount * percent

    mov     ebx, r8d
    cmp     r14d, r8d
    jle     .done
    inc     ebp
    jmp     .loop

.done:
    mov     rax, r15
    cvtsi2sd xmm0, rax
    mov     rax, 0x4059000000000000 ; 100.0
    movq    xmm1, rax
    divsd   xmm0, xmm1

    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
