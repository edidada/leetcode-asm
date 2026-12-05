; LeetCode 2729. Check if The Number is Fascinating
; bool isFascinating(int n)
; 把 n、2n、3n 的十进制数字逐位统计。要求每个数字 1..9 恰好出现一次，
; 且不能出现 0 或重复数字。
;
; System V AMD64 ABI: edi = n, 返回值 eax = 0/1

default rel

section .bss
fascinating_count:
    resb 10

section .text
global isFascinating
isFascinating:
    lea     r8, [rel fascinating_count]
    xor     ecx, ecx
.zero:
    cmp     ecx, 10
    jge     .init
    mov     byte [r8 + rcx], 0
    inc     ecx
    jmp     .zero

.init:
    mov     r9d, edi                ; n
    mov     r10d, 1                 ; 倍数

.outer:
    cmp     r10d, 3
    jg      .verify
    mov     eax, r9d
    imul    eax, r10d               ; value = n * multiplier

.digits:
    test    eax, eax
    jz      .next
    xor     edx, edx
    mov     ecx, 10
    div     ecx                     ; edx = 最低位数字
    test    edx, edx
    jz      .bad                    ; 出现 0 不合法
    cmp     byte [r8 + rdx], 0
    jne     .bad                    ; 数字重复
    mov     byte [r8 + rdx], 1
    jmp     .digits

.next:
    inc     r10d
    jmp     .outer

.verify:
    mov     ecx, 1
.verify_loop:
    cmp     ecx, 9
    jg      .yes
    cmp     byte [r8 + rcx], 1
    jne     .bad
    inc     ecx
    jmp     .verify_loop

.yes:
    mov     eax, 1
    ret
.bad:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
