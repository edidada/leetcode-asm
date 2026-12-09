; LeetCode 1447. Simplified Fractions
; char **simplifiedFractions(int n, int *returnSize)
; 枚举 1 <= num < den <= n，只保留 gcd(num, den) == 1 的组合，拼成 "num/den"。
;
; System V AMD64 ABI: edi = n, rsi = returnSize

default rel

section .bss
align 8
sf_pool: resb 32000
sf_ptrs: resq 4000

section .text
global simplifiedFractions
simplifiedFractions:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12d, edi               ; n
    mov     r13, rsi                ; returnSize
    lea     rbx, [rel sf_pool]
    xor     r14d, r14d              ; 答案个数
    mov     r15d, 2                 ; den
.denloop:
    cmp     r15d, r12d
    jg      .done
    mov     ebp, 1                  ; num
.numloop:
    cmp     ebp, r15d
    jge     .nextden
    ; gcd(num, den)
    mov     eax, ebp
    mov     ecx, r15d
.gcd:
    test    ecx, ecx
    jz      .gcddone
    xor     edx, edx
    div     ecx
    mov     eax, ecx
    mov     ecx, edx
    jmp     .gcd
.gcddone:
    cmp     eax, 1
    jne     .nextnum
    ; 写入 "num/den"
    mov     r10, rbx                ; 记录起点
    mov     rdi, rbx
    mov     eax, ebp
    call    putnum
    mov     byte [rdi], '/'
    inc     rdi
    mov     eax, r15d
    call    putnum
    mov     byte [rdi], 0
    mov     rbx, rdi
    inc     rbx
    lea     rax, [rel sf_ptrs]
    movsxd  rdx, r14d
    mov     [rax + rdx*8], r10
    inc     r14d
.nextnum:
    inc     ebp
    jmp     .numloop
.nextden:
    inc     r15d
    jmp     .denloop
.done:
    mov     [r13], r14d
    lea     rax, [rel sf_ptrs]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; putnum：eax = 值（<=100），rdi = 目标指针；返回 rdi 前进后的位置
putnum:
    mov     r8d, 100
    xor     edx, edx
    div     r8d                     ; eax = 百位, edx = 余数
    test    eax, eax
    jz      .nohundred
    add     al, '0'
    mov     [rdi], al
    inc     rdi
    mov     eax, edx
    mov     r8d, 10
    xor     edx, edx
    div     r8d
    add     al, '0'
    mov     [rdi], al
    inc     rdi
    mov     eax, edx
    add     al, '0'
    mov     [rdi], al
    inc     rdi
    ret
.nohundred:
    mov     eax, edx
    mov     r8d, 10
    xor     edx, edx
    div     r8d
    test    eax, eax
    jz      .one
    add     al, '0'
    mov     [rdi], al
    inc     rdi
    mov     eax, edx
    add     al, '0'
    mov     [rdi], al
    inc     rdi
    ret
.one:
    mov     eax, edx
    add     al, '0'
    mov     [rdi], al
    inc     rdi
    ret

section .note.GNU-stack noalloc noexec nowrite progbits