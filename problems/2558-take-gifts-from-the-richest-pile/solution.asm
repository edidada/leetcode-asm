; LeetCode 2558. Take Gifts From the Richest Pile
; long long pickGifts(int *gifts, int giftsSize, int k)
; 原地建大顶堆，每次把堆顶 x 替换为 floor(sqrt(x))，堆顶变成 1 时提前结束。
; 用整数二分求平方根，避免浮点运算。
;
; System V AMD64 ABI: rdi = gifts, esi = giftsSize, edx = k, 返回值 rax

default rel

section .text
global pickGifts
pickGifts:
    mov     edx, edx                ; k 零扩展
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    mov     r12, rdi
    mov     r13d, esi
    mov     r14d, edx

    mov     ebx, r13d
    sar     ebx, 1
    dec     ebx
.build:
    cmp     ebx, 0
    jl      .built
    mov     rdi, r12
    mov     esi, r13d
    mov     edx, ebx
    call    mx_sift
    dec     ebx
    jmp     .build
.built:
    xor     ebp, ebp                ; 总和
    xor     ecx, ecx
.sum:
    cmp     ecx, r13d
    jge     .sum_done
    mov     eax, dword [r12 + rcx*4]
    add     rbp, rax
    inc     ecx
    jmp     .sum
.sum_done:
.op:
    test    r14d, r14d
    jle     .done
    mov     ebx, dword [r12]        ; 当前最大值
    cmp     ebx, 1
    jle     .done                   ; 全为 1 后不再变化
    mov     edi, ebx
    call    sq_int                  ; eax = floor(sqrt(old))
    mov     ecx, ebx
    sub     ecx, eax
    mov     ecx, ecx                ; 零扩展
    sub     rbp, rcx                ; 总和减少 old - new
    mov     dword [r12], eax
    mov     rdi, r12
    mov     esi, r13d
    xor     edx, edx
    call    mx_sift
    dec     r14d
    jmp     .op
.done:
    mov     rax, rbp
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; sq_int(int v) —— 整数二分求 floor(sqrt(v))，v <= 1e9
sq_int:
    mov     edx, edi                ; v
    xor     eax, eax                ; lo
    mov     ecx, 31623              ; hi
.loop:
    cmp     eax, ecx
    jge     .done
    lea     r8d, [rax + rcx + 1]
    shr     r8d, 1                  ; mid
    mov     r9d, r8d
    imul    r9d, r9d
    cmp     r9d, edx
    jle     .go
    lea     ecx, [r8 - 1]
    jmp     .loop
.go:
    mov     eax, r8d
    jmp     .loop
.done:
    ret

; mx_sift(int *heap, int n, int i) —— 大顶堆下沉
mx_sift:
    mov     esi, esi
    mov     edx, edx
.outer:
    mov     eax, edx
    add     eax, eax
    inc     eax
    cmp     eax, esi
    jge     .done
    mov     r8d, eax
    lea     r9d, [rax + 1]
    cmp     r9d, esi
    jge     .cmp
    mov     r10d, dword [rdi + r9*4]
    mov     r11d, dword [rdi + rax*4]
    cmp     r10d, r11d
    jle     .cmp
    mov     r8d, r9d
.cmp:
    mov     r10d, dword [rdi + rdx*4]
    mov     r11d, dword [rdi + r8*4]
    cmp     r11d, r10d
    jle     .done
    mov     dword [rdi + rdx*4], r11d
    mov     dword [rdi + r8*4], r10d
    mov     edx, r8d
    jmp     .outer
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
