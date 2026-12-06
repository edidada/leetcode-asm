; LeetCode 1805. Number of Different Integers in a String
; int numDifferentIntegers(char *word)
; 扫描出所有连续数字串，去掉前导零后按字符串比较去重。
; 数字可能非常长，因此不能转换成整数，只保存指针和长度。
;
; System V AMD64 ABI: rdi = word, 返回值 eax

default rel

section .bss
align 8
num_tokens:
    resq 1024
num_lens:
    resw 1024

section .text
global numDifferentIntegers
numDifferentIntegers:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    lea     r10, [rel num_lens]
    lea     r11, [rel num_tokens]
    xor     r12d, r12d              ; 不同整数的个数
    xor     esi, esi                ; 扫描下标

.scan:
    movzx   eax, byte [rdi + rsi]
    test    al, al
    jz      .done
    cmp     al, '0'
    jb      .skip
    cmp     al, '9'
    ja      .skip

    mov     r13d, esi               ; 数字串起点
.advance:
    movzx   eax, byte [rdi + rsi]
    cmp     al, '0'
    jb      .token_end
    cmp     al, '9'
    ja      .token_end
    inc     esi
    jmp     .advance

.token_end:
    mov     r14d, esi               ; 终点（不含）
.trim:
    lea     eax, [r13 + 1]
    cmp     eax, r14d
    jge     .trimmed
    cmp     byte [rdi + r13], '0'   ; 去掉前导零，保留最后一位
    jne     .trimmed
    inc     r13d
    jmp     .trim
.trimmed:
    mov     r15d, r14d
    sub     r15d, r13d              ; 长度
    lea     r8, [rdi + r13]         ; 数字串指针
    xor     ebx, ebx                ; 已记录下标

.cmp_loop:
    cmp     ebx, r12d
    jge     .add
    movzx   eax, word [r10 + rbx*2]
    cmp     eax, r15d
    jne     .next_k
    mov     rcx, [r11 + rbx*8]
    xor     edx, edx
.byte_cmp:
    cmp     edx, r15d
    jge     .scan                   ; 完全相等，重复
    mov     al, byte [r8 + rdx]
    cmp     al, byte [rcx + rdx]
    jne     .next_k
    inc     edx
    jmp     .byte_cmp

.next_k:
    inc     ebx
    jmp     .cmp_loop

.add:
    mov     [r11 + r12*8], r8
    mov     [r10 + r12*2], r15w
    inc     r12d
    jmp     .scan

.skip:
    inc     esi
    jmp     .scan

.done:
    mov     eax, r12d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
