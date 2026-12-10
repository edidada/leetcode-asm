; LeetCode 1359. Count All Valid Pickup and Delivery Options
; int countOrders(int n)
;
; 答案 = prod_{i=1..n} i*(2i-1) mod 1e9+7

section .text
global countOrders
countOrders:
    mov     r8d, 1000000007
    mov     eax, 1
    mov     ecx, 1
.l:
    cmp     ecx, edi
    jg      .d
    mov     r9d, ecx
    add     r9d, r9d
    dec     r9d                       ; 2i-1
    imul    rax, r9
    xor     edx, edx
    div     r8                        ; 取余
    mov     rax, rdx
    mov     r9d, ecx
    imul    rax, r9
    xor     edx, edx
    div     r8
    mov     rax, rdx
    inc     ecx
    jmp     .l
.d:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits