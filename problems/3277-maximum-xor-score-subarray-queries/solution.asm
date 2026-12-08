; LeetCode 3277. Maximum XOR Score Subarray Queries
; int *maximumSubarrayXor(int *nums, int numsSize, int **queries,
;                         int queriesSize, int *queriesColSize, int *returnSize)
; score(i,j) = score(i,j-1) xor score(i+1,j)，score(i,i)=nums[i]；
; mx(i,j) = max(score(i,j), mx(i+1,j), mx(i,j-1))。
; 按区间长度递增填表，查询直接取 mx(l,r)。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = queries,
;                     ecx = queriesSize, r8 = queriesColSize, r9 = returnSize

default rel

section .bss
align 16
xr_score: resd 1000000
xr_max:   resd 1000000
xr_out:   resd 100000

section .text
global maximumSubarrayXor
maximumSubarrayXor:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi                ; nums
    mov     rbx, rdx                ; queries
    mov     r15d, ecx               ; queriesSize
    mov     dword [r9], ecx
    mov     esi, esi                ; 清零高 32 位

    ; 清空 DP 表（n*n）
    mov     eax, esi
    imul    eax, esi
    mov     ecx, eax
    lea     rdi, [rel xr_score]
    xor     eax, eax
    rep stosd
    mov     eax, esi
    imul    eax, esi
    mov     ecx, eax
    lea     rdi, [rel xr_max]
    xor     eax, eax
    rep stosd

    lea     r14, [rel xr_score]
    lea     r13, [rel xr_max]

    mov     r8d, 1                  ; len
.len:
    cmp     r8d, esi
    jg      .queries
    mov     r9d, 0                  ; i
    mov     r10d, esi
    sub     r10d, r8d
    inc     r10d                    ; i 的个数
.i:
    cmp     r9d, r10d
    jge     .next_len
    mov     eax, r9d
    imul    eax, esi                ; i*n
    lea     edx, [r9 + r8 - 1]      ; j
    add     eax, edx                ; idx = i*n + j
    movsxd  r11, eax

    cmp     r8d, 1
    jne     .comb
    movsxd  rcx, r9d
    mov     ecx, dword [r12 + rcx*4]
    jmp     .store
.comb:
    mov     ecx, dword [r14 + r11*4 - 4]   ; score(i,j-1)
    lea     rax, [r11 + rsi]
    xor     ecx, dword [r14 + rax*4]       ; ^ score(i+1,j)
.store:
    mov     dword [r14 + r11*4], ecx
    mov     edx, ecx
    cmp     r8d, 1
    jne     .maxx
    jmp     .mxstore
.maxx:
    mov     eax, dword [r13 + r11*4 - 4]
    cmp     eax, edx
    jle     .mx2
    mov     edx, eax
.mx2:
    lea     rax, [r11 + rsi]
    mov     eax, dword [r13 + rax*4]
    cmp     eax, edx
    jle     .mxstore
    mov     edx, eax
.mxstore:
    mov     dword [r13 + r11*4], edx
    inc     r9d
    jmp     .i
.next_len:
    inc     r8d
    jmp     .len

.queries:
    lea     rdi, [rel xr_out]
    xor     eax, eax
    mov     ecx, r15d
    rep stosd
    xor     r8d, r8d
.q:
    cmp     r8d, r15d
    jge     .qdone
    mov     rax, qword [rbx + r8*8]
    movsxd  rcx, dword [rax]        ; l
    movsxd  rdx, dword [rax + 4]    ; r
    imul    ecx, esi
    add     ecx, edx                ; idx
    lea     rax, [rel xr_max]
    movsxd  rcx, ecx
    mov     eax, dword [rax + rcx*4]
    lea     rdx, [rel xr_out]
    mov     dword [rdx + r8*4], eax
    inc     r8d
    jmp     .q
.qdone:
    lea     rax, [rel xr_out]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
