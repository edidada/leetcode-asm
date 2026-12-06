; LeetCode 1630. Arithmetic Subarrays
; bool *checkArithmeticSubarrays(int *nums, int numsSize, int *l, int lSize,
;                                int *r, int rSize, int *returnSize)
; 对每个询问复制出 [l, r] 区间，插入排序后检查相邻差值是否都相等。
; 结果写入静态 bool 数组并返回。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = l, ecx = lSize,
;                     r8 = r, r9 = rSize, [rsp+8] = returnSize

default rel

section .bss
align 4
arith_tmp:
    resd 512
arith_res:
    resb 512

section .text
global checkArithmeticSubarrays
checkArithmeticSubarrays:
    mov     r11, [rsp + 8]          ; 第 7 个参数 returnSize

    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r15, r11
    mov     r12, rdi                ; nums
    mov     r13, rdx                ; l
    mov     r14, r8                 ; r
    mov     ebx, ecx                ; lSize
    lea     r10, [rel arith_tmp]
    lea     r9, [rel arith_res]
    xor     ebp, ebp                ; 询问下标 q

.qloop:
    cmp     ebp, ebx
    jge     .done

    mov     eax, dword [r13 + rbp*4] ; a = l[q]
    mov     ecx, dword [r14 + rbp*4] ; b = r[q]
    mov     edx, ecx
    sub     edx, eax
    inc     edx                      ; len = b - a + 1

    xor     esi, esi
.copy:
    cmp     esi, edx
    jge     .sort_start
    mov     edi, eax
    add     edi, esi
    mov     edi, dword [r12 + rdi*4]
    mov     dword [r10 + rsi*4], edi
    inc     esi
    jmp     .copy

.sort_start:
    mov     ecx, 1
.outer:
    cmp     ecx, edx
    jge     .check
    mov     eax, dword [r10 + rcx*4]
    mov     rsi, rcx
    dec     rsi
.inner:
    cmp     rsi, 0
    jl      .place
    mov     edi, dword [r10 + rsi*4]
    cmp     edi, eax
    jle     .place
    mov     dword [r10 + rsi*4 + 4], edi
    dec     rsi
    jmp     .inner
.place:
    mov     dword [r10 + rsi*4 + 4], eax
    inc     ecx
    jmp     .outer

.check:
    cmp     edx, 3
    jl      .true
    mov     eax, dword [r10 + 4]
    sub     eax, dword [r10]         ; 公差
    mov     ecx, 2
.chk:
    cmp     ecx, edx
    jge     .true
    mov     esi, dword [r10 + rcx*4]
    mov     edi, dword [r10 + rcx*4 - 4]
    sub     esi, edi
    cmp     esi, eax
    jne     .false
    inc     ecx
    jmp     .chk

.true:
    mov     byte [r9 + rbp], 1
    jmp     .nextq
.false:
    mov     byte [r9 + rbp], 0

.nextq:
    inc     ebp
    jmp     .qloop

.done:
    mov     dword [r15], ebx
    mov     rax, r9

    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
