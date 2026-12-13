; LeetCode 412. Fizz Buzz
; char **fizzBuzz(int n, int *returnSize)
;
; 1..n 逐个判断 15/3/5 的整除性，命中的返回静态字符串，否则把数字写入静态缓冲区。

default rel

section .rodata
fb412: db "FizzBuzz", 0
fz412: db "Fizz", 0
bz412: db "Buzz", 0

section .bss
out412: resq 10001
buf412: resb 80000

section .text

global fizzBuzz
fizzBuzz:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12d, edi
    mov     r13, rsi
    lea     r14, [out412]
    lea     r15, [buf412]
    mov     ebx, 1
.loop:
    cmp     ebx, r12d
    jg      .done
    mov     eax, ebx
    xor     edx, edx
    mov     ecx, 15
    div     ecx
    test    edx, edx
    jz      .fb
    mov     eax, ebx
    xor     edx, edx
    mov     ecx, 3
    div     ecx
    test    edx, edx
    jz      .fz
    mov     eax, ebx
    xor     edx, edx
    mov     ecx, 5
    div     ecx
    test    edx, edx
    jz      .bz
    lea     rax, [out412]
    mov     [rax + rbx*8 - 8], r15
    mov     eax, ebx
    call    .wnum
    mov     byte [r15], 0
    inc     r15
    jmp     .next
.fb:
    lea     rax, [out412]
    lea     rdx, [fb412]
    mov     [rax + rbx*8 - 8], rdx
    jmp     .next
.fz:
    lea     rax, [out412]
    lea     rdx, [fz412]
    mov     [rax + rbx*8 - 8], rdx
    jmp     .next
.bz:
    lea     rax, [out412]
    lea     rdx, [bz412]
    mov     [rax + rbx*8 - 8], rdx
.next:
    inc     ebx
    jmp     .loop
.done:
    mov     [r13], r12d
    lea     rax, [out412]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
.wnum:
    mov     r9d, 10
    xor     r8d, r8d
.d1:
    xor     edx, edx
    div     r9d
    add     dl, 48
    push    rdx
    inc     r8d
    test    eax, eax
    jnz     .d1
.d2:
    pop     rdx
    mov     [r15], dl
    inc     r15
    dec     r8d
    jnz     .d2
    ret
