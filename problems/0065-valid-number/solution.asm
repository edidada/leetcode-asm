; LeetCode 65. Valid Number
; bool isNumber(char *s)

default rel

section .text

global isNumber
isNumber:
    push    rbx
    push    r12
    push    r13

    mov     r12, rdi
    xor     ecx, ecx
.lead:
    movsxd  rax, ecx
    cmp     byte [r12 + rax], 32
    jne     .body
    inc     ecx
    jmp     .lead
.body:
    mov     r8d, ecx
.end:
    movsxd  rax, r8d
    cmp     byte [r12 + rax], 0
    je      .end_done
    inc     r8d
    jmp     .end
.end_done:
.trim:
    cmp     r8d, ecx
    jle     .scan
    movsxd  rax, r8d
    cmp     byte [r12 + rax - 1], 32
    jne     .scan
    dec     r8d
    jmp     .trim

.scan:
    cmp     r8d, ecx
    jle     .bad
    xor     ebx, ebx
.each:
    cmp     ecx, r8d
    jge     .accept
    movsxd  rax, ecx
    movzx   edx, byte [r12 + rax]

    cmp     ebx, 0
    je      .s0
    cmp     ebx, 1
    je      .s1
    cmp     ebx, 2
    je      .s2
    cmp     ebx, 3
    je      .s3
    cmp     ebx, 4
    je      .s4
    cmp     ebx, 5
    je      .s5
    cmp     ebx, 6
    je      .s6
    cmp     ebx, 7
    je      .s7
    jmp     .s8

.s0:
    cmp     edx, 43
    je      .to1
    cmp     edx, 45
    je      .to1
    call    is_digit
    jc      .to2
    cmp     edx, 46
    je      .to4
    jmp     .bad
.s1:
    call    is_digit
    jc      .to2
    cmp     edx, 46
    je      .to4
    jmp     .bad
.s2:
    call    is_digit
    jc      .stay
    cmp     edx, 46
    je      .to3
    cmp     edx, 101
    je      .to6
    cmp     edx, 69
    je      .to6
    jmp     .bad
.s3:
    call    is_digit
    jc      .to5
    cmp     edx, 101
    je      .to6
    cmp     edx, 69
    je      .to6
    jmp     .bad
.s4:
    call    is_digit
    jc      .to5
    jmp     .bad
.s5:
    call    is_digit
    jc      .stay
    cmp     edx, 101
    je      .to6
    cmp     edx, 69
    je      .to6
    jmp     .bad
.s6:
    cmp     edx, 43
    je      .to7
    cmp     edx, 45
    je      .to7
    call    is_digit
    jc      .to8
    jmp     .bad
.s7:
    call    is_digit
    jc      .to8
    jmp     .bad
.s8:
    call    is_digit
    jc      .stay
    jmp     .bad

.stay:
    inc     ecx
    jmp     .each
.to1:
    mov     ebx, 1
    inc     ecx
    jmp     .each
.to2:
    mov     ebx, 2
    inc     ecx
    jmp     .each
.to3:
    mov     ebx, 3
    inc     ecx
    jmp     .each
.to4:
    mov     ebx, 4
    inc     ecx
    jmp     .each
.to5:
    mov     ebx, 5
    inc     ecx
    jmp     .each
.to6:
    mov     ebx, 6
    inc     ecx
    jmp     .each
.to7:
    mov     ebx, 7
    inc     ecx
    jmp     .each
.to8:
    mov     ebx, 8
    inc     ecx
    jmp     .each

.accept:
    cmp     ebx, 2
    je      .ok
    cmp     ebx, 3
    je      .ok
    cmp     ebx, 5
    je      .ok
    cmp     ebx, 8
    je      .ok
.bad:
    xor     eax, eax
    jmp     .out
.ok:
    mov     eax, 1
.out:
    pop     r13
    pop     r12
    pop     rbx
    ret

; 输入 edx = 字符，进位标志置 1 表示是数字（不改 edx/ecx/ebx）
is_digit:
    mov     r9d, edx
    sub     r9d, 48
    cmp     r9d, 9
    jbe     .yes
    clc
    ret
.yes:
    stc
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
