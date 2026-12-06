; LeetCode 1573. Number of Ways to Split a String
; int numWays(char *s)
; 三段中 1 的个数必须相等。若 1 的总数不是 3 的倍数则无解；若没有 1，
; 答案是 C(n-1, 2)。否则第一刀可以在第 part 个 1 之后的零区间内选择，
; 第二刀同理，答案为两段可选位置数之积，对 1e9+7 取模。
;
; System V AMD64 ABI: rdi = s

default rel

section .text
global numWays
numWays:
    xor     ecx, ecx                ; 下标
    xor     r8d, r8d                ; 1 的总数
.count:
    mov     al, byte [rdi + rcx]
    test    al, al
    jz      .count_done
    cmp     al, '1'
    jne     .count_next
    inc     r8d
.count_next:
    inc     ecx
    jmp     .count

.count_done:
    mov     eax, r8d
    xor     edx, edx
    mov     r9d, 3
    div     r9d
    test    edx, edx
    jnz     .zero
    test    r8d, r8d
    jnz     .split

    ; 没有 1：在 n-1 个空隙中选 2 个
    mov     eax, ecx
    sub     eax, 1
    mov     r8d, ecx
    sub     r8d, 2
    imul    rax, r8
    shr     rax, 1
    mov     rcx, 1000000007
    xor     edx, edx
    div     rcx
    mov     eax, edx
    ret

.split:
    mov     r9d, eax                ; part = 1 的总数 / 3
    xor     ecx, ecx                ; 下标
    xor     r10d, r10d              ; 已见 1 的个数
.find_first:
    mov     al, byte [rdi + rcx]
    test    al, al
    jz      .zero
    cmp     al, '1'
    jne     .first_next
    inc     r10d
    cmp     r10d, r9d
    je      .first_at
.first_next:
    inc     ecx
    jmp     .find_first
.first_at:
    inc     ecx
    xor     r11d, r11d              ; 第 part 个 1 之后的零个数
.first_zeros:
    mov     al, byte [rdi + rcx]
    cmp     al, '1'
    je      .first_done
    inc     r11d
    inc     ecx
    jmp     .first_zeros
.first_done:
    inc     r11d                    ; 第一刀的可选位置数
    lea     r8d, [r9*2]             ; 2 * part

.find_second:
    mov     al, byte [rdi + rcx]
    test    al, al
    jz      .zero
    cmp     al, '1'
    jne     .second_next
    inc     r10d
    cmp     r10d, r8d
    je      .second_at
.second_next:
    inc     ecx
    jmp     .find_second
.second_at:
    inc     ecx
    xor     edx, edx                ; 第 2*part 个 1 之后的零个数
.second_zeros:
    mov     al, byte [rdi + rcx]
    cmp     al, '1'
    je      .second_done
    inc     edx
    inc     ecx
    jmp     .second_zeros
.second_done:
    inc     edx
    mov     eax, r11d
    imul    rax, rdx
    mov     rcx, 1000000007
    xor     edx, edx
    div     rcx
    mov     eax, edx
    ret

.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
