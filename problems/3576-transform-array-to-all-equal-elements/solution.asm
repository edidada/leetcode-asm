; LeetCode 3576. Transform Array to All Equal Elements
; bool canMakeEqual(int *nums, int numsSize, int k)
; 最终数组只能全为 nums[0] 或 -nums[0]。从左到右贪心：若当前位置在
; 之前翻转的影响下仍不等于目标，就必须翻转 (i, i+1)，操作数加一。
; 检查操作数不超过 k 且最后一个元素也等于目标。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k

default rel

section .text

; bool cme_check(nums, n, target, k)
; rdi = nums, esi = n, edx = target, ecx = k
cme_check:
    xor     eax, eax                ; 操作数
    mov     r8d, 1                  ; 当前翻转符号
    xor     r9d, r9d                ; i
.loop:
    lea     r10d, [r9 + 1]
    cmp     r10d, esi
    jge     .last
    mov     r10d, dword [rdi + r9*4]
    imul    r10d, r8d
    cmp     r10d, edx
    jne     .flip
    mov     r8d, 1
    jmp     .next
.flip:
    mov     r8d, -1
    inc     eax
.next:
    inc     r9d
    jmp     .loop

.last:
    cmp     eax, ecx
    jg      .false
    mov     r10d, dword [rdi + r9*4]
    imul    r10d, r8d
    cmp     r10d, edx
    jne     .false
    mov     eax, 1
    ret
.false:
    xor     eax, eax
    ret

global canMakeEqual
canMakeEqual:
    push    rbx
    push    r12
    push    r13

    mov     r12, rdi
    mov     ebx, esi
    mov     r13d, edx

    mov     rdi, r12
    mov     esi, ebx
    mov     edx, dword [r12]
    mov     ecx, r13d
    call    cme_check
    test    eax, eax
    jnz     .yes

    mov     rdi, r12
    mov     esi, ebx
    mov     edx, dword [r12]
    neg     edx
    mov     ecx, r13d
    call    cme_check

.yes:
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
