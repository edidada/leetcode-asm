; LeetCode 3032. Count Numbers With Unique Digits II
; int numberCount(int a, int b)
; 逐个枚举 [a, b] 中的数字，用 10 位掩码检查是否有重复数字。
;
; System V AMD64 ABI: edi = a, esi = b, 返回值 eax

default rel

section .text
global numberCount
numberCount:
    push    rbx
    mov     r8d, edi                ; 当前数字
    mov     r9d, esi                ; b
    xor     edi, edi                ; 答案
.num_loop:
    cmp     r8d, r9d
    jg      .finish
    xor     ebx, ebx                ; 已出现数字的掩码
    mov     ecx, r8d
.digit_loop:
    test    ecx, ecx
    jz      .unique
    mov     eax, ecx
    xor     edx, edx
    mov     r10d, 10
    div     r10d
    mov     ecx, eax                ; 商
    bts     ebx, edx                ; 设置第 digit 位，CF = 原值
    jc      .next_num               ; 该数字已经出现过
    jmp     .digit_loop
.unique:
    inc     edi
.next_num:
    inc     r8d
    jmp     .num_loop
.finish:
    mov     eax, edi
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
