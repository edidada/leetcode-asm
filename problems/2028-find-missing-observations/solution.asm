; LeetCode 2028. Find Missing Observations
; int *missingRolls(int *rolls, int rollsSize, int mean, int n, int *returnSize)
; 先算出剩余点数和，再尽量均匀地分配到 n 次投掷中。
;
; System V AMD64 ABI:
;   rdi = rolls, esi = rollsSize, edx = mean, ecx = n, r8 = returnSize

default rel

section .bss
align 4
missing_result:
    resd 100000

section .text
global missingRolls
missingRolls:
    mov     r9, r8                  ; returnSize
    mov     r10d, edx               ; mean
    mov     r11d, ecx               ; n
    test    r11d, r11d
    jz      .empty

    xor     rax, rax                ; sum of known rolls
    xor     ecx, ecx
.sum_loop:
    cmp     ecx, esi
    jge     .sum_done
    movsxd  rdx, dword [rdi + rcx*4]
    add     rax, rdx
    inc     ecx
    jmp     .sum_loop
.sum_done:
    mov     edx, esi
    add     edx, r11d               ; rollsSize + n
    movsxd  rdx, edx
    imul    rdx, r10                ; total sum
    sub     rdx, rax                ; remaining sum
    movsxd  rax, r11d
    cmp     rdx, rax
    jl      .empty
    mov     rcx, rax
    imul    rcx, 6
    cmp     rdx, rcx
    jg      .empty

    mov     rax, rdx
    xor     edx, edx
    mov     ecx, r11d
    div     rcx                     ; rax = base, rdx = extra
    lea     rdi, [rel missing_result]
    xor     ecx, ecx
.fill_loop:
    cmp     ecx, r11d
    jge     .filled
    mov     r8, rax
    cmp     rcx, rdx
    jge     .store
    inc     r8
.store:
    mov     dword [rdi + rcx*4], r8d
    inc     ecx
    jmp     .fill_loop
.filled:
    mov     dword [r9], r11d
    mov     rax, rdi
    ret

.empty:
    mov     dword [r9], 0
    lea     rax, [rel missing_result]
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
