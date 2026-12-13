; LeetCode 553. Optimal Division
; char *optimalDivision(int *nums, int numsSize)
; 除第一个数外全部加括号做分母即可得到最大值。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 rax

default rel

section .text
global optimalDivision
optimalDivision:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi
    lea     r14, [rel buf553]
    mov     r15, r14
    mov     eax, [r12]
    mov     rdi, r15
    call    itoa553
    mov     r15, rdi
    cmp     r13d, 1
    jle     .end
    mov     byte [r15], 47
    inc     r15
    cmp     r13d, 2
    jne     .paren
    mov     eax, [r12 + 4]
    mov     rdi, r15
    call    itoa553
    mov     r15, rdi
    jmp     .end
.paren:
    mov     byte [r15], 40
    inc     r15
    mov     ebx, 1
.loop:
    cmp     ebx, r13d
    jge     .closed
    mov     eax, [r12 + rbx*4]
    mov     rdi, r15
    call    itoa553
    mov     r15, rdi
    inc     ebx
    cmp     ebx, r13d
    jge     .loop
    mov     byte [r15], 47
    inc     r15
    jmp     .loop
.closed:
    mov     byte [r15], 41
    inc     r15
.end:
    mov     byte [r15], 0
    mov     rax, r14
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

itoa553:
    test    eax, eax
    jge     .pos
    mov     byte [rdi], 45
    inc     rdi
    neg     eax
.pos:
    lea     rsi, [rel tmp553 + 16]
    mov     byte [rsi], 0
    mov     ecx, 10
.conv:
    xor     edx, edx
    div     ecx
    add     dl, 48
    dec     rsi
    mov     [rsi], dl
    test    eax, eax
    jnz     .conv
.copy:
    mov     al, [rsi]
    test    al, al
    jz      .cd
    mov     [rdi], al
    inc     rdi
    inc     rsi
    jmp     .copy
.cd:
    ret

section .bss
buf553: resb 512
tmp553: resb 32

section .note.GNU-stack noalloc noexec nowrite progbits