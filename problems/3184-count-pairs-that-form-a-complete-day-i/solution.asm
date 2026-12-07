; LeetCode 3184. Count Pairs That Form a Complete Day I
; int countCompleteDayPairs(int *hours, int hoursSize)
; 枚举所有 i < j，若 hours[i] + hours[j] 是 24 的倍数就计数。
;
; System V AMD64 ABI: rdi = hours, esi = hoursSize, 返回值 eax

default rel

section .text
global countCompleteDayPairs
countCompleteDayPairs:
    xor     r10d, r10d              ; count = 0
    xor     ecx, ecx                ; i = 0
.outer:
    lea     r11d, [rcx + 1]         ; j = i + 1
.inner:
    cmp     r11d, esi
    jge     .next_i
    movsxd  rax, dword [rdi + rcx*4]
    movsxd  r8, dword [rdi + r11*4]
    add     rax, r8
    xor     edx, edx
    mov     r8, 24
    div     r8                      ; rdx = sum % 24
    test    rdx, rdx
    jnz     .next_j
    inc     r10d

.next_j:
    inc     r11d
    jmp     .inner

.next_i:
    inc     ecx
    cmp     ecx, esi
    jl      .outer
    mov     eax, r10d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
