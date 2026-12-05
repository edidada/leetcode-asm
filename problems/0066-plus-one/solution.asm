; LeetCode 66. Plus One
; int *plusOne(int *digits, int digitsSize, int *returnSize)
; 复制到静态缓冲区后从末位加一，处理连续进位。
;
; System V AMD64 ABI: rdi = digits, esi = digitsSize, rdx = returnSize

default rel

section .bss
align 4
plus_one_buffer:
    resd 101

section .text
global plusOne
plusOne:
    lea     r8, [rel plus_one_buffer]
    xor     ecx, ecx

.copy:
    cmp     ecx, esi
    jge     .add_one
    mov     eax, dword [rdi + rcx*4]
    mov     dword [r8 + rcx*4], eax
    inc     ecx
    jmp     .copy

.add_one:
    mov     ecx, esi
    dec     ecx

.carry_loop:
    test    ecx, ecx
    js      .overflow
    mov     eax, dword [r8 + rcx*4]
    cmp     eax, 9
    jne     .increment
    mov     dword [r8 + rcx*4], 0
    dec     ecx
    jmp     .carry_loop

.increment:
    inc     eax
    mov     dword [r8 + rcx*4], eax
    mov     dword [rdx], esi
    mov     rax, r8
    ret

.overflow:
    mov     ecx, esi
    mov     dword [r8 + rcx*4], 0   ; 清掉缓冲区中可能残留的旧值
    mov     dword [r8], 1
    lea     eax, [rsi + 1]
    mov     dword [rdx], eax
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
