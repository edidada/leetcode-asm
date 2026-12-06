; LeetCode 2165. Smallest Value of the Rearranged Number
; long long smallestNumber(long long num)
; 统计 0..9 每个数字出现的次数。
; 正数：升序排列，最小的非零数字放首位，然后放所有 0，再放其余数字；
; 负数：数字降序排列后取负，绝对值越大数值越小。

default rel

section .bss
align 4
digit_count:
    resd 10

section .text
global smallestNumber
smallestNumber:
    mov     rax, rdi
    test    rax, rax
    jnz     .nonzero
    xor     eax, eax
    ret

.nonzero:
    xor     r8d, r8d                ; 符号位，0 表示非负
    test    rax, rax
    jns     .abs_ready
    mov     r8d, 1
    neg     rax
.abs_ready:
    lea     r9, [rel digit_count]
    xor     ecx, ecx
.clear:
    mov     dword [r9 + rcx*4], 0
    inc     ecx
    cmp     ecx, 10
    jl      .clear

    mov     r10, 10
.extract:
    test    rax, rax
    jz      .build
    xor     edx, edx
    div     r10                     ; rax /= 10, rdx = 当前最低位
    inc     dword [r9 + rdx*4]
    jmp     .extract

.build:
    xor     eax, eax                ; 结果
    test    r8d, r8d
    jnz     .negative

    ; 正数：找到最小的非零数字作为首位
    mov     ecx, 1
.find_first:
    cmp     ecx, 9
    jg      .positive_rest
    cmp     dword [r9 + rcx*4], 0
    jg      .take_first
    inc     ecx
    jmp     .find_first
.take_first:
    mov     eax, ecx
    dec     dword [r9 + rcx*4]

.positive_rest:
    xor     ecx, ecx
.rest_loop:
    cmp     ecx, 10
    jge     .done
    cmp     dword [r9 + rcx*4], 0
    jle     .next_digit
    imul    rax, rax, 10
    add     rax, rcx
    dec     dword [r9 + rcx*4]
    jmp     .rest_loop
.next_digit:
    inc     ecx
    jmp     .rest_loop

.negative:
    mov     ecx, 9
.neg_loop:
    cmp     ecx, 0
    jl      .neg_done
    cmp     dword [r9 + rcx*4], 0
    jle     .neg_next
    imul    rax, rax, 10
    add     rax, rcx
    dec     dword [r9 + rcx*4]
    jmp     .neg_loop
.neg_next:
    dec     ecx
    jmp     .neg_loop
.neg_done:
    neg     rax
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
