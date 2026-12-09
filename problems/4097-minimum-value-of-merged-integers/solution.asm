; LeetCode 4097. Minimum Value of Merged Integers
; int minMergedInteger(int *nums, int numsSize)
; 拼接 = a * 10^len(b) + b，逐对计算取最小。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .text
global minMergedInteger
minMergedInteger:
    mov     r9d, 0x7fffffff         ; 当前最小
    xor     ecx, ecx                ; 对下标
.pair:
    lea     eax, [rcx*2]
    cmp     eax, esi
    jge     .done
    movsxd  rax, eax
    mov     r10d, [rdi + rax*4]     ; a
    mov     r11d, [rdi + rax*4 + 4] ; b
    ; 10^len(b)：至少 10，随后按数量级递增
    mov     edx, 10
    cmp     r11d, 10
    jl      .calc
    mov     edx, 100
    cmp     r11d, 100
    jl      .calc
    mov     edx, 1000
    cmp     r11d, 1000
    jl      .calc
    mov     edx, 10000
    cmp     r11d, 10000
    jl      .calc
    mov     edx, 100000
    cmp     r11d, 100000
    jl      .calc
    mov     edx, 1000000
    cmp     r11d, 1000000
    jl      .calc
    mov     edx, 10000000
    cmp     r11d, 10000000
    jl      .calc
    mov     edx, 100000000
    cmp     r11d, 100000000
    jl      .calc
    mov     edx, 1000000000
.calc:
    imul    r10d, edx
    add     r10d, r11d
    cmp     r10d, r9d
    jge     .next
    mov     r9d, r10d
.next:
    inc     ecx
    jmp     .pair
.done:
    mov     eax, r9d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits