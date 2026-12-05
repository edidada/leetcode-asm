; LeetCode 2094. Finding 3-Digit Even Numbers
; int *findEvenNumbers(int *digits, int digitsSize, int *returnSize)
; 统计每个数字的出现次数，枚举 100..999 中的偶数，逐位检查计数，
; 检查时临时扣减、检查后恢复，避免重复使用同一个数字。
;
; System V AMD64 ABI: rdi = digits, esi = digitsSize, rdx = returnSize

default rel

section .bss
align 4
even_numbers_buffer:
    resd 1000

section .text
global findEvenNumbers
findEvenNumbers:
    lea     r8, [rel even_numbers_buffer]
    mov     r10, rdx                ; returnSize 指针
    sub     rsp, 40                 ; 10 个 int 的计数数组

    xor     eax, eax
.zero:
    cmp     eax, 10
    jge     .count
    mov     dword [rsp + rax*4], 0
    inc     eax
    jmp     .zero

.count:
    xor     ecx, ecx
.count_loop:
    cmp     ecx, esi
    jge     .try
    mov     eax, dword [rdi + rcx*4]
    inc     dword [rsp + rax*4]
    inc     ecx
    jmp     .count_loop

.try:
    xor     r9d, r9d                ; 结果个数
    mov     ecx, 100                ; 枚举 100..999
.try_loop:
    cmp     ecx, 999
    jg      .done
    test    cl, 1                   ; 只考虑偶数
    jnz     .next
    mov     eax, ecx
    xor     edx, edx
    mov     edi, 100
    div     edi                     ; eax = 百位, edx = 后两位
    mov     esi, eax                ; 百位
    mov     eax, edx
    xor     edx, edx
    mov     edi, 10
    div     edi                     ; eax = 十位, edx = 个位
    mov     r11d, eax               ; 十位

    mov     edi, dword [rsp + rsi*4]
    test    edi, edi
    jz      .next
    dec     dword [rsp + rsi*4]

    mov     edi, dword [rsp + r11*4]
    test    edi, edi
    jz      .restore_h
    dec     dword [rsp + r11*4]

    mov     edi, edx                ; 个位
    mov     eax, dword [rsp + rdi*4]
    test    eax, eax
    jz      .restore_ht
    dec     dword [rsp + rdi*4]

    mov     dword [r8 + r9*4], ecx
    inc     r9d

    inc     dword [rsp + rdi*4]     ; 恢复个位计数
.restore_ht:
    inc     dword [rsp + r11*4]     ; 恢复十位计数
.restore_h:
    inc     dword [rsp + rsi*4]     ; 恢复百位计数
.next:
    inc     ecx
    jmp     .try_loop

.done:
    mov     dword [r10], r9d
    mov     rax, r8
    add     rsp, 40
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
