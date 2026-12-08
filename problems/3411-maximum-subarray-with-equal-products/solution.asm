; LeetCode 3411. Maximum Subarray With Equal Products
; int maxLength(int *nums, int numsSize)
; 枚举左端点并向右扩展，同时维护乘积 product 与最小公倍数 lcm。
; 因为 lcm <= product，一旦 product 超过 1e9（题目中 nums[i] <= 10，
; lcm 最多 2520）就不可能再相等，直接结束本次扩展。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .text
global maxLength
maxLength:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     rbp, rdi                    ; nums
    mov     r11d, esi                   ; n
    mov     ebx, 1                      ; best = 1
    xor     r12d, r12d                  ; i
.outer:
    cmp     r12d, r11d
    jge     .done
    mov     r14, 1                      ; product
    mov     r15, 1                      ; lcm
    mov     r13d, r12d                  ; j
.inner:
    cmp     r13d, r11d
    jge     .next_outer
    mov     r10d, dword [rbp + r13 * 4] ; x
    movsxd  rcx, r10d
    imul    r14, rcx
    cmp     r14, 1000000000
    jg      .next_outer                 ; 乘积超过上限，继续扩展只会更大
    ; gcd(lcm, x)
    mov     r8, r15
    movsxd  r9, r10d
.gcd:
    test    r9, r9
    jz      .gcd_done
    mov     rax, r8
    xor     edx, edx
    div     r9
    mov     r8, r9
    mov     r9, rdx
    jmp     .gcd
.gcd_done:
    mov     rax, r15
    xor     edx, edx
    div     r8
    movsxd  rcx, r10d
    imul    rax, rcx
    mov     r15, rax                    ; lcm = lcm / g * x
    cmp     r14, r15
    jne     .inner_next
    mov     eax, r13d
    sub     eax, r12d
    inc     eax                         ; 长度 j - i + 1
    cmp     eax, ebx
    jle     .inner_next
    mov     ebx, eax
.inner_next:
    inc     r13d
    jmp     .inner
.next_outer:
    inc     r12d
    jmp     .outer
.done:
    mov     eax, ebx
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
