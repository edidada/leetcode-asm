; LeetCode 2815. Max Pair Sum in an Array
; int maxSum(int *nums, int numsSize)
; 两个数的“最大数字”相同才能配对。枚举所有数对，取同组中最大的和。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global maxSum
maxSum:
    mov     r11d, -1                ; 答案，未找到配对时为 -1
    xor     r8d, r8d                ; i

.outer:
    cmp     r8d, esi
    jge     .done
    mov     eax, dword [rdi + r8*4]
    call    .maxdigit
    mov     r10d, eax               ; nums[i] 的最大数字
    mov     r9d, r8d
    inc     r9d                     ; j = i + 1

.inner:
    cmp     r9d, esi
    jge     .next_i
    mov     eax, dword [rdi + r9*4]
    call    .maxdigit
    cmp     eax, r10d
    jne     .skip
    mov     eax, dword [rdi + r8*4]
    add     eax, dword [rdi + r9*4]
    cmp     eax, r11d
    jle     .skip
    mov     r11d, eax
.skip:
    inc     r9d
    jmp     .inner

.next_i:
    inc     r8d
    jmp     .outer

.done:
    mov     eax, r11d
    ret

; 输入 eax = 非负整数，输出 eax = 其十进制最大数字
; 保留 rcx、rdx、r8
.maxdigit:
    push    rcx
    push    rdx
    push    r8
    xor     ecx, ecx                ; 最大数字
    mov     r8d, 10
.md_loop:
    test    eax, eax
    jz      .md_done
    xor     edx, edx
    div     r8d
    cmp     edx, ecx
    jle     .md_skip
    mov     ecx, edx
.md_skip:
    jmp     .md_loop
.md_done:
    mov     eax, ecx
    pop     r8
    pop     rdx
    pop     rcx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
