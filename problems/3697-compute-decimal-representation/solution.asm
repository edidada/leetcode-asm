; LeetCode 3697. Compute Decimal Representation
; int *decimalRepresentation(int n, int *returnSize)
; 从低位到高位拆出非零数位，写入静态缓冲区后反转，得到降序结果。
;
; System V AMD64 ABI: edi = n, rsi = returnSize, 返回值 rax

default rel

section .bss
align 4
decimal_representation_result:
    resd 10

section .text
global decimalRepresentation
decimalRepresentation:
    lea     r8, [rel decimal_representation_result]
    xor     ecx, ecx                ; result count
    test    edi, edi
    jg      .split

    mov     dword [r8], 0           ; 防御性处理非正数
    mov     dword [rsi], 1
    mov     rax, r8
    ret

.split:
    mov     r9d, edi                ; remaining = n
    mov     r10d, 1                 ; place = 1
    mov     r11d, 10                ; divisor

.digit_loop:
    test    r9d, r9d
    jle     .reverse
    mov     eax, r9d
    xor     edx, edx
    div     r11d                    ; eax = remaining / 10, edx = digit
    mov     r9d, eax
    test    edx, edx
    jz      .next_digit
    imul    edx, r10d               ; digit * place
    mov     dword [r8 + rcx*4], edx
    inc     ecx

.next_digit:
    imul    r10d, 10
    jmp     .digit_loop

.reverse:
    xor     eax, eax                ; left
    lea     edx, [rcx - 1]          ; right

.reverse_loop:
    cmp     eax, edx
    jge     .done
    mov     r9d, dword [r8 + rax*4]
    mov     r10d, dword [r8 + rdx*4]
    mov     dword [r8 + rax*4], r10d
    mov     dword [r8 + rdx*4], r9d
    inc     eax
    dec     edx
    jmp     .reverse_loop

.done:
    mov     dword [rsi], ecx
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
