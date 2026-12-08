; LeetCode 3583. Count Special Triplets
; int specialTriplets(int *nums, int numsSize)
; 枚举中间下标 j，需要 nums[i] == nums[j]*2 == nums[k]。
; 用 left / right 两个计数数组维护 j 左右两侧每个值出现次数，
; 对每个 j 累加 left[x*2] * right[x*2]。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

%define ST_MOD 1000000007
%define ST_MAX 200005

section .bss
align 4
st_left:
    resd ST_MAX
st_right:
    resd ST_MAX

section .text
global specialTriplets
specialTriplets:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi
    mov     r13d, esi
    lea     r14, [rel st_left]
    lea     r15, [rel st_right]

    xor     eax, eax
.clear:
    mov     dword [r14 + rax*4], 0
    mov     dword [r15 + rax*4], 0
    inc     eax
    cmp     eax, ST_MAX
    jl      .clear

    xor     r9d, r9d
.build:
    cmp     r9d, r13d
    jge     .build_done
    mov     ecx, dword [r12 + r9*4]
    inc     dword [r15 + rcx*4]
    inc     r9d
    jmp     .build
.build_done:

    xor     ebx, ebx                 ; 答案（64 位）
    xor     r9d, r9d
.loop:
    cmp     r9d, r13d
    jge     .done
    mov     ecx, dword [r12 + r9*4]
    dec     dword [r15 + rcx*4]

    mov     edi, ecx
    add     edi, edi                 ; x * 2
    cmp     edi, 200000
    jg      .after
    mov     eax, dword [r14 + rdi*4]
    mov     esi, dword [r15 + rdi*4]
    imul    rax, rsi
    xor     edx, edx
    mov     r8d, ST_MOD
    div     r8
    add     rbx, rdx
    cmp     rbx, r8
    jl      .after
    sub     rbx, r8

.after:
    inc     dword [r14 + rcx*4]
    inc     r9d
    jmp     .loop

.done:
    mov     rax, rbx
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
