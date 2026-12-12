; LeetCode 8. String to Integer (atoi)
; int myAtoi(char *s)
;
; 跳过前导空格 -> 读符号 -> 逐位累加到 64 位寄存器；
; 一旦累计值超过 2^31 立即按符号钳制到 INT_MIN / INT_MAX。
;
; System V AMD64 ABI: rdi = s

default rel

section .text

global myAtoi
myAtoi:
    mov     rsi, rdi                ; 指针
.skip:
    movzx   eax, byte [rsi]
    cmp     al, ' '
    jne     .sign
    inc     rsi
    jmp     .skip
.sign:
    mov     r8d, 1                  ; 符号
    cmp     al, '-'
    jne     .plus
    mov     r8d, -1
    inc     rsi
    jmp     .digits
.plus:
    cmp     al, '+'
    jne     .digits
    inc     rsi
.digits:
    xor     r9d, r9d
    mov     r10d, 0x80000000        ; 2^31
.dl:
    movzx   ecx, byte [rsi]
    sub     ecx, '0'
    cmp     ecx, 9
    ja      .end
    imul    r9, r9, 10
    movsxd  rcx, ecx
    add     r9, rcx
    inc     rsi
    cmp     r9, r10
    jbe     .dl
    cmp     r8d, 1
    je      .max
    mov     eax, -2147483648
    ret
.max:
    mov     eax, 2147483647
    ret
.end:
    mov     rax, r9
    cmp     r8d, 1
    je      .pos
    neg     rax                     ; r9 <= 2^31，取负不会越界
    ret
.pos:
    cmp     rax, 2147483647
    jle     .ret
    mov     eax, 2147483647
.ret:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
