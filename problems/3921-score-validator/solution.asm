; LeetCode 3921. Score Validator
; int *scoreValidator(char **events, int eventsSize, int *returnSize)
; 逐条处理：数字记分、W 记计数器（到 10 立刻停）、WD/NB 各 +1。
;
; System V AMD64 ABI: rdi = events, esi = eventsSize, rdx = returnSize

default rel

section .bss
align 8
sc_out:     resd 2

section .text
global scoreValidator
scoreValidator:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdx                ; returnSize
    xor     r14d, r14d              ; score
    xor     r15d, r15d              ; counter
    xor     ecx, ecx
.loop:
    cmp     ecx, esi
    jge     .done
    movsxd  rax, ecx
    mov     rbx, [rdi + rax*8]      ; 事件字符串
    movzx   eax, byte [rbx]
    cmp     eax, 87                 ; 'W'
    je      .w
    cmp     eax, 78                 ; 'N'
    je      .one
    sub     eax, 48                 ; 数字事件
    add     r14d, eax
    jmp     .next
.w:
    cmp     byte [rbx + 1], 0
    jne     .one                    ; "WD"
    inc     r15d
    cmp     r15d, 10
    jge     .done
    jmp     .next
.one:
    inc     r14d
.next:
    inc     ecx
    jmp     .loop
.done:
    lea     r13, [rel sc_out]
    mov     [r13], r14d
    mov     [r13 + 4], r15d
    mov     dword [r12], 2
    mov     rax, r13
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits