; LeetCode 2708. Maximum Strength of a Group
; long long maxStrength(int *nums, int numsSize)
; 非零元素全部相乘；若负数个数为奇数，去掉绝对值最小的负数。
; 同时处理只有一个负数 / 全为 0 等边界。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize，返回值 rax

default rel

section .text
global maxStrength
maxStrength:
    cmp     esi, 1
    jne     .multi
    movsxd  rax, dword [rdi]
    ret

.multi:
    mov     r8, 1                   ; 乘积
    xor     r9d, r9d                ; 负数个数
    mov     r10, 0x8000000000000000 ; 最接近 0 的负数
    xor     r11d, r11d              ; 非零个数
    xor     ecx, ecx

.loop:
    cmp     ecx, esi
    jge     .after
    movsxd  rax, dword [rdi + rcx*4]
    test    rax, rax
    jz      .next
    inc     r11d
    imul    r8, rax
    test    rax, rax
    jns     .next
    inc     r9d
    cmp     rax, r10
    jle     .next
    mov     r10, rax
.next:
    inc     ecx
    jmp     .loop

.after:
    test    r11d, r11d
    jz      .zero
    test    r9d, 1
    jz      .ret
    cmp     r11d, 1
    je      .zero
    mov     rax, r8
    cqo
    idiv    r10
    mov     r8, rax
.ret:
    mov     rax, r8
    ret
.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
