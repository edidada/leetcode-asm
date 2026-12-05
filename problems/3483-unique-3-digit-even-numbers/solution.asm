; LeetCode 3483. Unique 3-Digit Even Numbers
; int totalNumbers(int *digits, int digitsSize)
; 枚举所有下标三元组，构造合法三位偶数，用 seen 数组去重后计数。
;
; System V AMD64 ABI: rdi = digits, esi = digitsSize

default rel

section .bss
align 1
seen_3digit:
    resb 1000

section .text
global totalNumbers
totalNumbers:
    push    rbx
    mov     ebx, esi                ; size
    lea     rdx, [rel seen_3digit]
    xor     eax, eax
.zero_seen:
    cmp     eax, 1000
    jge     .zero_done
    mov     byte [rdx + rax], 0
    inc     eax
    jmp     .zero_seen
.zero_done:
    xor     r11d, r11d              ; count = 0
    xor     r8d, r8d                ; i = hundreds index

.i_loop:
    cmp     r8d, ebx
    jge     .done
    mov     eax, dword [rdi + r8*4]
    test    eax, eax
    jz      .next_i                 ; hundreds digit must be nonzero
    xor     r9d, r9d                ; j = tens index

.j_loop:
    cmp     r9d, ebx
    jge     .next_i
    cmp     r9d, r8d
    je      .next_j
    xor     r10d, r10d              ; k = ones index

.k_loop:
    cmp     r10d, ebx
    jge     .next_j
    cmp     r10d, r8d
    je      .next_k
    cmp     r10d, r9d
    je      .next_k
    mov     ecx, dword [rdi + r10*4]
    test    ecx, 1
    jnz     .next_k                 ; last digit must be even
    imul    eax, dword [rdi + r8*4], 100
    mov     esi, dword [rdi + r9*4]
    imul    esi, esi, 10
    add     eax, esi
    add     eax, ecx
    cmp     byte [rdx + rax], 0
    jne     .next_k
    mov     byte [rdx + rax], 1
    inc     r11d

.next_k:
    inc     r10d
    jmp     .k_loop
.next_j:
    inc     r9d
    jmp     .j_loop
.next_i:
    inc     r8d
    jmp     .i_loop

.done:
    mov     eax, r11d
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
