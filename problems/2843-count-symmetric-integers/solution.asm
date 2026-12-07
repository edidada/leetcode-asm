; LeetCode 2843. Count Symmetric Integers
; int countSymmetricIntegers(int low, int high)
; 逐个数拆分数字，若位数为偶数且前后两半数字和相等则计数。
;
; System V AMD64 ABI: edi = low, esi = high, 返回值 eax

default rel

section .text
global countSymmetricIntegers
countSymmetricIntegers:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 64                 ; 数字拆分的栈上数组

    mov     r12d, edi               ; 当前数
    mov     r13d, esi               ; high
    xor     r11d, r11d              ; 答案

.loop:
    cmp     r12d, r13d
    jg      .done

    mov     r14d, r12d
    xor     r15d, r15d              ; 位数
.extract:
    test    r14d, r14d
    jz      .extracted
    mov     eax, r14d
    xor     edx, edx
    mov     ecx, 10
    div     ecx
    mov     dword [rsp + r15*4], edx ; 低位在前
    mov     r14d, eax
    inc     r15d
    jmp     .extract

.extracted:
    test    r15d, 1
    jnz     .next                   ; 奇数位不可能对称

    mov     r8d, r15d
    shr     r8d, 1                  ; 半长
    xor     r9d, r9d                ; 高半部分和
    mov     ecx, r15d
    dec     ecx
    mov     edx, r8d
.sum_high:
    test    edx, edx
    jz      .sum_low_init
    add     r9d, dword [rsp + rcx*4]
    dec     ecx
    dec     edx
    jmp     .sum_high

.sum_low_init:
    xor     r10d, r10d              ; 低半部分和
    xor     ecx, ecx
    mov     edx, r8d
.sum_low:
    test    edx, edx
    jz      .compare
    add     r10d, dword [rsp + rcx*4]
    inc     ecx
    dec     edx
    jmp     .sum_low

.compare:
    cmp     r9d, r10d
    jne     .next
    inc     r11d
.next:
    inc     r12d
    jmp     .loop

.done:
    mov     eax, r11d
    add     rsp, 64
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
