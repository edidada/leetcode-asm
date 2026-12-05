; LeetCode 2614. Prime In Diagonal
; int diagonalPrime(int **nums, int numsSize, int *numsColSize)
; 扫描主对角线和副对角线上的所有元素，用试除法判断素数，记录最大素数。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = numsColSize

default rel

section .text

; 本地辅助函数：edi = 待判断的数，返回 eax = 1（素数）/ 0（非素数）
is_prime:
    cmp     edi, 2
    jl      .no
    mov     ecx, 2
.loop:
    mov     eax, ecx
    imul    eax, ecx
    cmp     eax, edi
    jg      .yes
    mov     eax, edi
    xor     edx, edx
    div     ecx
    test    edx, edx
    jz      .no
    inc     ecx
    jmp     .loop
.yes:
    mov     eax, 1
    ret
.no:
    xor     eax, eax
    ret

global diagonalPrime
diagonalPrime:
    push    rbx
    push    r12
    push    r13

    mov     r11, rdi                ; 矩阵
    mov     r12d, esi               ; n
    xor     ebx, ebx                ; 最大素数
    xor     r8d, r8d                ; 行下标

.loop:
    cmp     r8d, r12d
    jge     .done
    mov     r9, qword [r11 + r8*8]

    mov     r10d, dword [r9 + r8*4] ; 主对角线元素
    mov     edi, r10d
    call    is_prime
    test    eax, eax
    jz      .second
    cmp     r10d, ebx
    jle     .second
    mov     ebx, r10d

.second:
    lea     eax, [r12 - 1]
    sub     eax, r8d                ; 副对角线列号 n - 1 - i
    mov     r9, qword [r11 + r8*8]
    mov     r10d, dword [r9 + rax*4]
    mov     edi, r10d
    call    is_prime
    test    eax, eax
    jz      .next
    cmp     r10d, ebx
    jle     .next
    mov     ebx, r10d

.next:
    inc     r8d
    jmp     .loop

.done:
    mov     eax, ebx
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
