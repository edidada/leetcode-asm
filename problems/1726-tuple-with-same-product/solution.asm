; LeetCode 1726. Tuple with Same Product
; int tupleSameProduct(int *nums, int numsSize)
; 枚举所有下标对并记录乘积，排序后统计相同乘积出现的次数 k，
; 每组贡献 8 * C(k, 2) = 4 * k * (k - 1)。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .bss
align 8
tp_prod:
    resq 500005

section .text
; rdi = 数组基址, esi = 起始下标, edx = 堆大小
tp_sift:
.loop:
    lea     eax, [rsi*2 + 1]
    cmp     eax, edx
    jge     .done
    lea     ecx, [rax + 1]
    cmp     ecx, edx
    jge     .compare
    mov     r8, [rdi + rax*8]
    mov     r9, [rdi + rcx*8]
    cmp     r9, r8
    jle     .compare
    mov     eax, ecx
.compare:
    mov     r8, [rdi + rsi*8]
    mov     r9, [rdi + rax*8]
    cmp     r8, r9
    jge     .done
    mov     [rdi + rsi*8], r9
    mov     [rdi + rax*8], r8
    mov     esi, eax
    jmp     .loop
.done:
    ret

global tupleSameProduct
tupleSameProduct:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; nums
    mov     r13d, esi               ; n
    lea     rdi, [rel tp_prod]
    xor     r14d, r14d              ; 下标对数量

    xor     ecx, ecx
.outer:
    mov     eax, r13d
    dec     eax
    cmp     ecx, eax
    jge     .heapify
    lea     edx, [rcx + 1]
.inner:
    cmp     edx, r13d
    jge     .next_i
    movsxd  rax, dword [r12 + rcx*4]
    movsxd  r8, dword [r12 + rdx*4]
    imul    rax, r8
    mov     [rdi + r14*8], rax
    inc     r14d
    inc     edx
    jmp     .inner
.next_i:
    inc     ecx
    jmp     .outer

.heapify:
    mov     edx, r14d
    mov     r15d, edx
    sar     r15d, 1
    dec     r15d
.heap_loop:
    test    r15d, r15d
    js      .sort_start
    mov     esi, r15d
    call    tp_sift
    dec     r15d
    jmp     .heap_loop

.sort_start:
    mov     r15d, r14d
    dec     r15d
.sort_loop:
    test    r15d, r15d
    jle     .count
    mov     rax, [rdi]
    mov     rcx, [rdi + r15*8]
    mov     [rdi], rcx
    mov     [rdi + r15*8], rax
    xor     esi, esi
    mov     edx, r15d
    call    tp_sift
    dec     r15d
    jmp     .sort_loop

.count:
    xor     r8d, r8d                ; 下标
    xor     r9d, r9d                ; 答案
.run_outer:
    cmp     r8d, r14d
    jge     .done
    mov     rax, [rdi + r8*8]       ; 当前乘积
    xor     ecx, ecx                ; 相同乘积个数
.run_inner:
    cmp     r8d, r14d
    jge     .run_end
    cmp     qword [rdi + r8*8], rax
    jne     .run_end
    inc     ecx
    inc     r8d
    jmp     .run_inner
.run_end:
    mov     edx, ecx
    dec     edx
    movsxd  rax, ecx
    movsxd  rdx, edx
    imul    rax, rdx
    shl     rax, 2                  ; 4 * k * (k-1)
    add     r9, rax
    jmp     .run_outer

.done:
    mov     eax, r9d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
