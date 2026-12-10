; LeetCode 848. Shifting Letters
; char* shiftingLetters(char* s, int* shifts, int shiftsSize)
;
; 第 i 位累计位移 = shifts[i] + ... + shifts[n-1]，对 26 取模后循环移位。

section .text
global shiftingLetters
shiftingLetters:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi
    mov     r12, rsi
    mov     r13d, edx

    xor     r14, r14
    xor     ecx, ecx
.sum:
    cmp     ecx, r13d
    jge     .sumd
    movsxd  rax, ecx
    movsxd  rdx, dword [r12 + rax*4]
    add     r14, rdx
    inc     ecx
    jmp     .sum
.sumd:
    xor     r15, r15           ; 前缀和
    xor     ecx, ecx
.ap:
    cmp     ecx, r13d
    jge     .fin
    mov     r9, r14
    sub     r9, r15            ; 当前累计位移
    movsxd  rax, ecx
    movsxd  r10, dword [r12 + rax*4]
    add     r15, r10
    ; r9 % 26
    mov     rax, r9
    xor     edx, edx
    mov     r8d, 26
    div     r8
    mov     r9, rdx
    ; 字符移位
    movsxd  rax, ecx
    movzx   edx, byte [rbx + rax]
    sub     edx, 'a'
    add     edx, r9d
    mov     eax, edx
    xor     edx, edx
    div     r8d
    add     dl, 'a'
    movsxd  rax, ecx
    mov     [rbx + rax], dl
    inc     ecx
    jmp     .ap
.fin:
    mov     rax, rbx
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits