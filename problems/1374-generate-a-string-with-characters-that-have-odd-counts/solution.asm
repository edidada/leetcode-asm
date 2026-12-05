; LeetCode 1374. Generate a String With Characters That Have Odd Counts
; char *generateTheString(int n)
; 先写入 n-1 个 'a'；n 为偶数时末位写 'b'，否则再写一个 'a'。
;
; System V AMD64 ABI: edi = n, 返回值 rax = 字符串指针

default rel

section .bss
align 1
odd_string_buffer:
    resb 512

section .text
global generateTheString
generateTheString:
    lea     r8, [rel odd_string_buffer]
    lea     ecx, [rdi - 1]          ; n - 1
    xor     edx, edx                ; index

.fill:
    cmp     edx, ecx
    jge     .last
    mov     byte [r8 + rdx], 'a'
    inc     edx
    jmp     .fill

.last:
    test    edi, 1
    jz      .even
    mov     byte [r8 + rdx], 'a'    ; odd: n 个 'a'
    jmp     .term
.even:
    mov     byte [r8 + rdx], 'b'    ; even: (n-1) 个 'a' + 'b'

.term:
    inc     edx
    mov     byte [r8 + rdx], 0
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
