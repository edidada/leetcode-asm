; LeetCode 2606. Find the Substring With Maximum Cost
; int maximumCostSubstring(char *s, char *chars, int *vals, int valsSize)
; 先建立字母价值表，然后用 Kadane 算法求最大子数组和（空子串价值为 0）。
;
; System V AMD64 ABI: rdi = s, rsi = chars, rdx = vals, ecx = valsSize

default rel

section .bss
align 4
mcs_value: resd 26

section .text
global maximumCostSubstring
maximumCostSubstring:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13, rsi
    mov     r14, rdx
    mov     r15d, ecx
    lea     rbx, [rel mcs_value]

    ; 默认价值 a=1, b=2, ..., z=26
    xor     ecx, ecx
.defaults:
    cmp     ecx, 26
    jge     .overrides
    lea     eax, [rcx + 1]
    mov     dword [rbx + rcx*4], eax
    inc     ecx
    jmp     .defaults

.overrides:
    xor     ecx, ecx
.over_loop:
    cmp     ecx, r15d
    jge     .kadane
    movzx   eax, byte [r13 + rcx]
    sub     eax, 'a'
    mov     edx, dword [r14 + rcx*4]
    mov     dword [rbx + rax*4], edx
    inc     ecx
    jmp     .over_loop

.kadane:
    xor     r8d, r8d                ; index
    xor     r9d, r9d                ; best
    xor     r10d, r10d              ; current
.loop:
    movzx   eax, byte [r12 + r8]
    test    eax, eax
    jz      .done
    sub     eax, 'a'
    mov     eax, dword [rbx + rax*4]
    add     r10d, eax
    test    r10d, r10d
    jns     .positive
    xor     r10d, r10d
.positive:
    cmp     r10d, r9d
    jle     .next
    mov     r9d, r10d
.next:
    inc     r8
    jmp     .loop

.done:
    mov     eax, r9d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
