; LeetCode 2470. Number of Subarrays With LCM Equal to K
; int subarrayLCM(int *nums, int numsSize, int k)
; 枚举左端点并向右扩展，维护当前子数组的 LCM。LCM 单调不减，
; 一旦超过 k 就可以停止扩展；等于 k 时计数加一。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, 返回值 eax

default rel

section .text
global subarrayLCM
subarrayLCM:
    push    rbx
    push    rbp
    push    r12

    mov     r12d, edx               ; k
    xor     r8d, r8d                ; answer
    xor     ecx, ecx                ; i

.outer:
    cmp     ecx, esi
    jge     .done
    mov     r9, 1                   ; current lcm
    mov     ebp, ecx                ; j

.inner:
    cmp     ebp, esi
    jge     .next_outer
    mov     r10d, dword [rdi + rbp*4]   ; x

    ; gcd(lcm, x)
    mov     rbx, r9
    mov     r11, r10
.gcd:
    test    r11, r11
    jz      .gcd_done
    mov     rax, rbx
    xor     edx, edx
    div     r11
    mov     rbx, r11
    mov     r11, rdx
    jmp     .gcd
.gcd_done:
    mov     rax, r9
    xor     edx, edx
    div     rbx                     ; lcm / gcd
    imul    rax, r10                ; * x
    mov     r9, rax
    cmp     r9, r12
    jg      .next_outer             ; LCM 已超过 k，后续只会更大
    jne     .cont
    inc     r8d
.cont:
    inc     ebp
    jmp     .inner

.next_outer:
    inc     ecx
    jmp     .outer

.done:
    mov     eax, r8d
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
