; LeetCode 3079. Find the Sum of Encrypted Integers
; int sumOfEncryptedInt(int *nums, int numsSize)
; 对每个数求出最大数位和位数，用最大数位重复构成加密值并累加。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global sumOfEncryptedInt
sumOfEncryptedInt:
    push    r12
    xor     r12d, r12d              ; total = 0
    xor     ecx, ecx                ; i = 0

.outer:
    cmp     ecx, esi
    jge     .done
    mov     r8d, dword [rdi + rcx*4] ; x
    xor     r9d, r9d                ; 最大数位
    xor     r10d, r10d              ; 位数
    test    r8d, r8d
    jz      .next
    mov     r11d, 10

.conv:
    mov     eax, r8d
    xor     edx, edx
    div     r11d                    ; eax = x / 10, edx = x % 10
    mov     r8d, eax
    cmp     edx, r9d
    jle     .skip_max
    mov     r9d, edx
.skip_max:
    inc     r10d
    test    r8d, r8d
    jnz     .conv

    xor     eax, eax                ; 加密后的值
.build:
    test    r10d, r10d
    jz      .add
    imul    eax, eax, 10
    add     eax, r9d
    dec     r10d
    jmp     .build

.add:
    add     r12d, eax

.next:
    inc     ecx
    jmp     .outer

.done:
    mov     eax, r12d
    pop     r12
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
