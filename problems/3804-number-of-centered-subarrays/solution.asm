; LeetCode 3804. Number of Centered Subarrays
; int centeredSubarrays(int *nums, int numsSize)
; 枚举所有子数组（n <= 500），维护区间和，再检查和是否等于区间内某个元素。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .text
global centeredSubarrays
centeredSubarrays:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; nums
    mov     r13d, esi               ; n
    xor     r8d, r8d                ; 答案
    xor     r14d, r14d              ; 左端 i
.i:
    cmp     r14d, r13d
    jge     .fin
    xor     r11, r11                ; 区间和
    mov     ebx, r14d               ; 右端 j
.j:
    cmp     ebx, r13d
    jge     .inext
    movsxd  rax, dword [r12 + rbx*4]
    add     r11, rax
    mov     r15d, r14d              ; 区间内游标 k
.k:
    cmp     r15d, ebx
    jg      .jnext
    movsxd  rax, dword [r12 + r15*4]
    cmp     rax, r11
    je      .found
    inc     r15d
    jmp     .k
.found:
    inc     r8d
.jnext:
    inc     ebx
    jmp     .j
.inext:
    inc     r14d
    jmp     .i
.fin:
    mov     eax, r8d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits