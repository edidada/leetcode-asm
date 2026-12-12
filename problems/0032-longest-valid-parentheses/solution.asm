; LeetCode 32. Longest Valid Parentheses
; int longestValidParentheses(char *s)
;
; 栈存下标，先压哨兵 -1：
;   '(' 压栈；')' 弹栈，弹空则把当前下标压回去当作新的分界，
;   否则用 i - stk[top-1] 更新答案。
;
; System V AMD64 ABI: rdi = s

default rel

section .bss
align 8
stk: resd 32768

section .text

global longestValidParentheses
longestValidParentheses:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; s
    xor     r13d, r13d              ; n
.len:
    cmp     byte [r12 + r13], 0
    je      .len_done
    inc     r13d
    jmp     .len
.len_done:

    lea     rbx, [rel stk]
    mov     dword [rbx], -1
    mov     r15d, 1                 ; top
    xor     r14d, r14d              ; ans
    xor     ecx, ecx                ; i

.loop:
    cmp     ecx, r13d
    jge     .done
    movsxd  rax, ecx
    movzx   edx, byte [r12 + rax]
    cmp     edx, 40                 ; '('
    jne     .close

    mov     [rbx + r15*4], ecx
    inc     r15d
    jmp     .next

.close:
    dec     r15d
    test    r15d, r15d
    jnz     .calc
    mov     [rbx], ecx              ; 栈空：把 i 当作新分界
    mov     r15d, 1
    jmp     .next
.calc:
    mov     eax, r15d
    dec     eax
    mov     edx, [rbx + rax*4]
    mov     eax, ecx
    sub     eax, edx
    cmp     eax, r14d
    jle     .next
    mov     r14d, eax

.next:
    inc     ecx
    jmp     .loop

.done:
    mov     eax, r14d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
