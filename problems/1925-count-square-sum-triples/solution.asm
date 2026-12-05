; LeetCode 1925. Count Square Sum Triples
; int countTriples(int n)
; 先建立 c^2 -> c 的静态映射，再枚举 a、b，若 a^2+b^2 是完全平方数且 c<=n 则计数。
;
; System V AMD64 ABI: edi = n, 返回值 eax

default rel

section .bss
align 4
count_triples_roots:
    resd 62501                     ; (250 + 1)^2，满足题目 n <= 250

section .text
global countTriples
countTriples:
    lea     r8, [rel count_triples_roots]
    mov     r9d, edi
    imul    r9d, r9d               ; n^2

    mov     ecx, 1
.build:
    cmp     ecx, edi
    jg      .loops
    mov     eax, ecx
    imul    eax, eax
    mov     dword [r8 + rax*4], ecx
    inc     ecx
    jmp     .build

.loops:
    xor     r11d, r11d             ; count = 0
    mov     r10d, 1                ; a = 1

.outer_a:
    cmp     r10d, edi
    jg      .done
    mov     ecx, 1                 ; b = 1

.inner_b:
    cmp     ecx, edi
    jg      .next_a
    mov     eax, r10d
    imul    eax, eax
    mov     edx, ecx
    imul    edx, edx
    add     eax, edx               ; a^2 + b^2
    cmp     eax, r9d
    jg      .next_b
    mov     edx, dword [r8 + rax*4]
    test    edx, edx
    jz      .next_b
    inc     r11d

.next_b:
    inc     ecx
    jmp     .inner_b

.next_a:
    inc     r10d
    jmp     .outer_a

.done:
    mov     eax, r11d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
