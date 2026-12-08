; LeetCode 3469. Find Minimum Cost to Remove Array Elements
; int minCost(int *nums, int numsSize)
; State: (pos, carry) where nums[carry] is the single surviving element of
; the already processed prefix and nums[pos..] are untouched.  Remove two of
; {carry, nums[pos], nums[pos+1]} and keep the third.
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, return value eax

default rel

%define STRIDE 1005

section .bss
align 8
mc_dp:
    resq 1005*1005

section .text
global minCost
minCost:
    test    esi, esi
    jle     .zero

    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; nums
    mov     r13d, esi               ; n
    lea     r14, [rel mc_dp]
    mov     r15, 1152921504606846976 ; INF

    ; clear (n + 2) rows
    mov     edx, r13d
    add     edx, 2
    imul    edx, STRIDE
    xor     ecx, ecx
    mov     rax, r15
.clear:
    cmp     ecx, edx
    jge     .cleared
    mov     qword [r14 + rcx*8], rax
    inc     ecx
    jmp     .clear
.cleared:

    ; dp[1][0] = 0
    mov     qword [r14 + STRIDE*8], 0

    mov     ebx, 1                  ; pos
.pos_loop:
    cmp     ebx, r13d
    jg      .pos_done
    xor     ebp, ebp                ; carry
.carry_loop:
    cmp     ebp, ebx
    jge     .next_pos

    mov     eax, ebx
    imul    eax, STRIDE
    add     eax, ebp
    movsxd  rax, eax
    mov     r9, qword [r14 + rax*8]
    cmp     r9, r15
    jge     .next_carry

    ; final states
    cmp     ebx, r13d
    jl      .not_finished
    movsxd  rax, dword [r12 + rbp*4]
    add     rax, r9
    cmp     rax, r15
    jge     .next_carry
    mov     r15, rax
    jmp     .next_carry

.not_finished:
    lea     eax, [rbx + 1]
    cmp     eax, r13d
    jl      .can_transition
    ; exactly two elements remain
    movsxd  r10, dword [r12 + rbp*4]
    movsxd  r11, dword [r12 + rbx*4]
    cmp     r11, r10
    cmovg   r10, r11
    add     r10, r9
    cmp     r10, r15
    jge     .next_carry
    mov     r15, r10
    jmp     .next_carry

.can_transition:
    movsxd  r10, dword [r12 + rbp*4]     ; a
    movsxd  r11, dword [r12 + rbx*4]     ; b
    lea     eax, [rbx + 1]
    movsxd  rdx, dword [r12 + rax*4]     ; c

    ; keep a, remove b and c, cost max(b,c)
    mov     eax, r11d
    cmp     edx, eax
    cmovg   eax, edx
    movsxd  rax, eax
    add     rax, r9
    mov     edi, ebx
    add     edi, 2
    imul    edi, STRIDE
    add     edi, ebp
    movsxd  rdi, edi
    cmp     rax, qword [r14 + rdi*8]
    jge     .keep_b
    mov     qword [r14 + rdi*8], rax
.keep_b:
    ; keep b, remove a and c, cost max(a,c)
    mov     eax, r10d
    cmp     edx, eax
    cmovg   eax, edx
    movsxd  rax, eax
    add     rax, r9
    mov     edi, ebx
    add     edi, 2
    imul    edi, STRIDE
    add     edi, ebx
    movsxd  rdi, edi
    cmp     rax, qword [r14 + rdi*8]
    jge     .keep_c
    mov     qword [r14 + rdi*8], rax
.keep_c:
    ; keep c, remove a and b, cost max(a,b)
    mov     eax, r10d
    cmp     r11d, eax
    cmovg   eax, r11d
    movsxd  rax, eax
    add     rax, r9
    mov     edi, ebx
    add     edi, 2
    imul    edi, STRIDE
    lea     esi, [rbx + 1]
    add     edi, esi
    movsxd  rdi, edi
    cmp     rax, qword [r14 + rdi*8]
    jge     .next_carry
    mov     qword [r14 + rdi*8], rax

.next_carry:
    inc     ebp
    jmp     .carry_loop
.next_pos:
    inc     ebx
    jmp     .pos_loop
.pos_done:

    mov     eax, r15d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
