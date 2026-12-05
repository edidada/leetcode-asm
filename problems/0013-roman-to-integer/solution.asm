; LeetCode 13. Roman to Integer
; int romanToInt(char *s)
; 若当前字符小于下一个字符则减去当前值，否则加上当前值。
;
; System V AMD64 ABI: rdi = s, 返回值 eax

default rel

section .text
global romanToInt
romanToInt:
    push    rbx
    push    r12
    push    r13
    mov     rbx, rdi                ; s
    xor     r12d, r12d              ; index
    xor     r13d, r13d              ; sum

.loop:
    movzx   edi, byte [rbx + r12]
    test    dil, dil
    jz      .done
    call    roman_value
    mov     r9d, eax                ; current value

    movzx   edi, byte [rbx + r12 + 1]
    test    dil, dil
    jz      .add
    call    roman_value
    cmp     r9d, eax
    jl      .subtract

.add:
    add     r13d, r9d
    jmp     .next

.subtract:
    sub     r13d, r9d

.next:
    inc     r12d
    jmp     .loop

.done:
    mov     eax, r13d
    pop     r13
    pop     r12
    pop     rbx
    ret

; 输入：dil = 罗马数字字符；输出：eax = 数值（未知字符返回 0）
roman_value:
    xor     eax, eax
    cmp     dil, 'I'
    je      .i
    cmp     dil, 'V'
    je      .v
    cmp     dil, 'X'
    je      .x
    cmp     dil, 'L'
    je      .l
    cmp     dil, 'C'
    je      .c
    cmp     dil, 'D'
    je      .d
    cmp     dil, 'M'
    je      .m
    ret
.i:
    mov     eax, 1
    ret
.v:
    mov     eax, 5
    ret
.x:
    mov     eax, 10
    ret
.l:
    mov     eax, 50
    ret
.c:
    mov     eax, 100
    ret
.d:
    mov     eax, 500
    ret
.m:
    mov     eax, 1000
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
