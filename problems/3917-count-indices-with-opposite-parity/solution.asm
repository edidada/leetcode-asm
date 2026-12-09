; LeetCode 3917. Count Indices With Opposite Parity
; int *countOppositeParity(int *nums, int numsSize, int *returnSize)
; 后缀计数：先统计全数组奇偶个数，从左往右每处理一个就从自己的奇偶计数里减一，
; 答案即为另一奇偶的剩余后缀个数。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize

default rel

section .bss
align 8
cp_buf:     resd 100005

section .text
global countOppositeParity
countOppositeParity:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdx
    lea     r13, [rel cp_buf]
    xor     r14d, r14d              ; 偶数个数
    xor     r15d, r15d              ; 奇数个数
    xor     ecx, ecx
.count:
    cmp     ecx, esi
    jge     .scan
    mov     eax, [rdi + rcx*4]
    test    eax, 1
    jnz     .odd
    inc     r14d
    jmp     .n1
.odd:
    inc     r15d
.n1:
    inc     ecx
    jmp     .count
.scan:
    xor     ecx, ecx
.each:
    cmp     ecx, esi
    jge     .done
    mov     eax, [rdi + rcx*4]
    test    eax, 1
    jz      .even
    dec     r15d
    mov     edx, r14d
    jmp     .store
.even:
    dec     r14d
    mov     edx, r15d
.store:
    movsxd  rax, ecx
    mov     [r13 + rax*4], edx
    inc     ecx
    jmp     .each
.done:
    mov     [r12], esi
    mov     rax, r13
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits