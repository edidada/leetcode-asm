; LeetCode 3765. Complete Prime Number
; bool completePrime(int num)
; 检查所有前缀与所有后缀是否都是素数。
;
; System V AMD64 ABI: edi = num

default rel

section .bss
align 4
cp_digits:  resd 12

section .text
; 判断 edi 是否为素数，返回 eax = 0/1
is_prime:
    cmp     edi, 2
    jl      .no
    mov     ecx, 2
.loop:
    mov     eax, ecx
    imul    eax, ecx
    cmp     eax, edi
    jg      .yes
    mov     eax, edi
    xor     edx, edx
    div     ecx
    test    edx, edx
    jz      .no
    inc     ecx
    jmp     .loop
.yes:
    mov     eax, 1
    ret
.no:
    xor     eax, eax
    ret

global completePrime
completePrime:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12d, edi               ; num
    lea     r13, [rel cp_digits]
    mov     eax, r12d
    xor     r14d, r14d              ; 位数
.ext:
    xor     edx, edx
    mov     r8d, 10
    div     r8d
    mov     dword [r13 + r14*4], edx
    inc     r14d
    test    eax, eax
    jnz     .ext

    xor     r15d, r15d              ; 已处理位数
    xor     ebx, ebx                ; 累积前缀
.prefix:
    cmp     r15d, r14d
    jge     .suffix_prep
    mov     eax, r14d
    sub     eax, r15d
    dec     eax
    cdqe
    mov     edx, dword [r13 + rax*4]
    imul    ebx, ebx, 10
    add     ebx, edx
    mov     edi, ebx
    call    is_prime
    test    eax, eax
    jz      .false
    inc     r15d
    jmp     .prefix

.suffix_prep:
    mov     ebx, 10                 ; 10 的幂（num % 10 起）
    xor     r15d, r15d
.suffix:
    cmp     r15d, r14d
    jge     .true
    mov     eax, r12d
    xor     edx, edx
    div     ebx
    mov     edi, edx
    call    is_prime
    test    eax, eax
    jz      .false
    imul    ebx, ebx, 10
    inc     r15d
    jmp     .suffix

.true:
    mov     eax, 1
    jmp     .ret
.false:
    xor     eax, eax
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits