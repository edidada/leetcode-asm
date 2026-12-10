; LeetCode 1414. Find the Minimum Number of Fibonacci Numbers Whose Sum Is K
; int findMinFibonacciNumbers(int k)
;
; 规模由小到大生成斐波那契数，再从大到小贪心扣除。

section .bss
align 16
fb14: resd 64

section .text
global findMinFibonacciNumbers
findMinFibonacciNumbers:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12d, edi                 ; k
    lea     r13, [rel fb14]
    mov     dword [r13], 1
    mov     dword [r13 + 4], 1
    mov     r14d, 2
.gen:
    mov     eax, r14d
    dec     eax
    movsxd  rax, eax
    mov     ecx, [r13 + rax*4]
    dec     eax
    movsxd  rax, eax
    add     ecx, [r13 + rax*4]
    cmp     ecx, r12d
    jg      .gend
    movsxd  rax, r14d
    mov     [r13 + rax*4], ecx
    inc     r14d
    jmp     .gen
.gend:
    mov     r15d, r14d
    dec     r15d                      ; 最大的不超过 k 的下标
    xor     ebx, ebx                  ; 计数
.l:
    cmp     r12d, 0
    jle     .fin
    test    r15d, r15d
    js      .fin
    movsxd  rax, r15d
    mov     ecx, [r13 + rax*4]
    cmp     ecx, r12d
    jg      .nx
    sub     r12d, ecx
    inc     ebx
    jmp     .l
.nx:
    dec     r15d
    jmp     .l
.fin:
    mov     eax, ebx
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
