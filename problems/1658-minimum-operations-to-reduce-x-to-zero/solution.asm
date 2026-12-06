; LeetCode 1658. Minimum Operations to Reduce X to Zero
; int minOperationsX(int *nums, int numsSize, int x)
; 每次只能从两端删除，等价于在数组中保留一段连续子数组，使其和为
; total - x。用滑动窗口求这段子数组的最大长度，答案即 n - 最大长度。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = x, 返回值 eax

default rel

section .text
global minOperationsX
minOperationsX:
    movsxd  r8, edx                 ; x
    xor     rax, rax                ; total
    xor     ecx, ecx
.total:
    cmp     ecx, esi
    jge     .total_done
    movsxd  r9, dword [rdi + rcx*4]
    add     rax, r9
    inc     ecx
    jmp     .total

.total_done:
    cmp     rax, r8
    jl      .not_found              ; 全部删除也不够
    sub     rax, r8                 ; target = total - x

    xor     r8d, r8d                ; left = 0
    xor     r9d, r9d                ; right = 0
    xor     r10, r10                ; 当前窗口和
    mov     r11d, -1                ; 最长窗口长度

.loop:
    cmp     r9d, esi
    jge     .endloop
    movsxd  rcx, dword [rdi + r9*4]
    add     r10, rcx

.shrink:
    cmp     r10, rax
    jle     .after_shrink
    movsxd  rcx, dword [rdi + r8*4]
    sub     r10, rcx
    inc     r8d
    jmp     .shrink

.after_shrink:
    cmp     r10, rax
    jne     .next
    mov     ecx, r9d
    sub     ecx, r8d
    inc     ecx                     ; 窗口长度
    cmp     ecx, r11d
    jle     .next
    mov     r11d, ecx

.next:
    inc     r9d
    jmp     .loop

.endloop:
    cmp     r11d, -1
    je      .not_found
    mov     eax, esi
    sub     eax, r11d
    ret

.not_found:
    mov     eax, -1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
