; LeetCode 3640. Trionic Array II
; long long maxSumTrionic(int *nums, int numsSize)
; 求最大和的“递增-递减-递增”子数组。
;
; dp1[i]：以 i 开头、长度至少 2 的最大严格递增子数组和
; dp2[i]：以 i 结尾、长度至少 2 的最大严格递增子数组和
; 枚举每一段极长严格递减区间 [i, j]（i 是峰、j 是谷），
; 候选值 = dp2[i] + dp1[j] - nums[i] - nums[j] + sum(nums[i..j])。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

%define NEG 0xC000000000000000

section .bss
align 8
dp1:    resq 100005
dp2:    resq 100005

section .text
global maxSumTrionic
maxSumTrionic:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 16

    mov     r12d, esi               ; n
    mov     r13, rdi                ; nums
    lea     r14, [rel dp1]
    lea     r15, [rel dp2]

    ; 边界哨兵：dp1[n-1]、dp2[0] 不可能构成递增段
    mov     rax, NEG
    mov     ecx, r12d
    dec     ecx
    movsxd  rcx, ecx
    mov     [r14 + rcx*8], rax
    mov     [r15], rax

    ; dp1：从右往左
    mov     ecx, r12d
    sub     ecx, 2
.dp1_loop:
    test    ecx, ecx
    js      .dp1_done
    mov     eax, [r13 + rcx*4]
    mov     edx, [r13 + rcx*4 + 4]
    cmp     edx, eax
    jle     .dp1_neg
    mov     r8, [r14 + rcx*8 + 8]   ; dp1[i+1]
    movsxd  rax, eax
    movsxd  rdx, edx
    cmp     rdx, r8
    jge     .dp1_max
    mov     rdx, r8
.dp1_max:
    add     rax, rdx
    mov     [r14 + rcx*8], rax
    jmp     .dp1_next
.dp1_neg:
    mov     rax, NEG
    mov     [r14 + rcx*8], rax
.dp1_next:
    dec     ecx
    jmp     .dp1_loop
.dp1_done:

    ; dp2：从左往右
    mov     ecx, 1
.dp2_loop:
    cmp     ecx, r12d
    jge     .dp2_done
    mov     eax, [r13 + rcx*4]
    mov     edx, [r13 + rcx*4 - 4]
    cmp     eax, edx
    jle     .dp2_neg
    mov     r8, [r15 + rcx*8 - 8]   ; dp2[i-1]
    movsxd  rax, eax
    movsxd  rdx, edx
    cmp     rdx, r8
    jge     .dp2_max
    mov     rdx, r8
.dp2_max:
    add     rax, rdx
    mov     [r15 + rcx*8], rax
    jmp     .dp2_next
.dp2_neg:
    mov     rax, NEG
    mov     [r15 + rcx*8], rax
.dp2_next:
    inc     ecx
    jmp     .dp2_loop
.dp2_done:

    mov     rax, NEG
    mov     qword [rsp], rax        ; 答案
    mov     ecx, 1                  ; 峰 i

.run_loop:
    lea     eax, [r12 - 2]
    cmp     ecx, eax
    jg      .fin

    mov     eax, [r13 + rcx*4]
    cmp     eax, [r13 + rcx*4 + 4]
    jle     .run_next

    ; 极长递减区间 [i, j]
    movsxd  rax, eax
    mov     [rsp + 8], rax          ; s = nums[i]
    mov     edx, ecx                ; j = i
.desc_loop:
    lea     eax, [r12 - 1]
    cmp     edx, eax
    jge     .desc_done
    mov     eax, [r13 + rdx*4]
    cmp     eax, [r13 + rdx*4 + 4]
    jle     .desc_done
    inc     edx
    movsxd  rax, dword [r13 + rdx*4]
    add     [rsp + 8], rax
    jmp     .desc_loop
.desc_done:

    ; 谷必须还能向右递增：j <= n-2
    lea     eax, [r12 - 1]
    cmp     edx, eax
    jge     .advance

    ; dp2[i] 与 dp1[j] 都必须存在
    mov     rax, [r15 + rcx*8]
    mov     r8, NEG
    cmp     rax, r8
    je      .advance
    mov     rax, [r14 + rdx*8]
    cmp     rax, r8
    je      .advance

    ; cand = dp2[i] + dp1[j] - nums[i] - nums[j] + s
    add     rax, [r15 + rcx*8]
    movsxd  r8, dword [r13 + rcx*4]
    sub     rax, r8
    movsxd  r8, dword [r13 + rdx*4]
    sub     rax, r8
    add     rax, [rsp + 8]
    cmp     rax, [rsp]
    jle     .advance
    mov     [rsp], rax

.advance:
    lea     ecx, [rdx + 1]
    jmp     .run_loop
.run_next:
    inc     ecx
    jmp     .run_loop

.fin:
    mov     rax, [rsp]
    add     rsp, 16
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
