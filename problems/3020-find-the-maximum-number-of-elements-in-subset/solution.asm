; LeetCode 3020. Find the Maximum Number of Elements in Subset
; int maximumLength(int *nums, int numsSize)
; 合法子集形如 [x, x^2, x^4, ..., x^4, x^2, x]。
; 对每个不同的 x，沿平方链向上走；链上中间层各需要两个元素，
; 峰值只需要一个元素。x = 1 时答案是不超过出现次数的最大奇数。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global maximumLength
maximumLength:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8                  ; 保持调用前 16 字节对齐

    mov     r12, rdi                ; nums
    mov     r13d, esi               ; n
    test    r13d, r13d
    jle     .zero

    mov     rdi, r12
    mov     esi, r13d
    call    mle_heapsort            ; 升序排序，便于统计和二分

    xor     r14d, r14d              ; i
    xor     r15d, r15d              ; best
.main:
    cmp     r14d, r13d
    jge     .finish
    mov     eax, dword [r12 + r14*4]
    mov     edx, eax
    mov     rdi, r12
    mov     esi, r13d
    call    mle_count               ; 当前不同值的出现次数
    mov     r10d, eax
    mov     eax, dword [r12 + r14*4]
    cmp     eax, 1
    je      .one

    mov     ebx, eax                ; cur = x
    xor     ebp, ebp                ; 已经成对向上的层数
    mov     r11d, r10d              ; count(cur)
.chain:
    cmp     r11d, 2
    jb      .peak
    mov     eax, ebx
    imul    rax, rax                ; cur * cur
    cmp     rax, 1000000000
    ja      .peak
    mov     r11d, eax               ; sq
    mov     edx, r11d
    mov     rdi, r12
    mov     esi, r13d
    call    mle_count
    test    eax, eax
    jz      .peak
    inc     ebp
    mov     ebx, r11d               ; cur = sq
    mov     r11d, eax               ; count(sq)
    jmp     .chain

.peak:
    lea     eax, [rbp*2 + 1]        ; 两侧成对 + 中间一个
    cmp     eax, r15d
    jle     .advance
    mov     r15d, eax
.advance:
    add     r14d, r10d
    jmp     .main

.one:
    mov     eax, r10d               ; 1 的链全是 1，取最大奇数
    test    eax, 1
    jnz     .one_ok
    dec     eax
.one_ok:
    cmp     eax, r15d
    jle     .one_advance
    mov     r15d, eax
.one_advance:
    add     r14d, r10d
    jmp     .main

.finish:
    mov     eax, r15d
    jmp     .epilogue
.zero:
    xor     eax, eax
.epilogue:
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; ---------------------------------------------------------------
; 堆排序：rdi = 数组, esi = 长度
; ---------------------------------------------------------------
mle_heapsort:
    push    r12
    push    r13
    sub     rsp, 8
    mov     r12d, esi
    mov     r13d, esi
    shr     r13d, 1
    dec     r13d
.build:
    test    r13d, r13d
    js      .built
    mov     esi, r12d
    mov     edx, r13d
    call    mle_sift
    dec     r13d
    jmp     .build
.built:
    mov     r13d, r12d
    dec     r13d
.extract:
    test    r13d, r13d
    jle     .done
    mov     eax, dword [rdi]
    mov     ecx, dword [rdi + r13*4]
    mov     dword [rdi], ecx
    mov     dword [rdi + r13*4], eax
    mov     esi, r13d
    xor     edx, edx
    call    mle_sift
    dec     r13d
    jmp     .extract
.done:
    add     rsp, 8
    pop     r13
    pop     r12
    ret

; 下沉：rdi = 数组, esi = 堆大小, edx = 根下标
mle_sift:
    mov     eax, edx
.loop:
    lea     ecx, [rax + rax + 1]    ; 左孩子
    cmp     ecx, esi
    jge     .done
    mov     r8d, ecx
    inc     r8d                     ; 右孩子
    mov     r9d, dword [rdi + rcx*4]
    mov     r10d, dword [rdi + rax*4]
    cmp     r9d, r10d
    jle     .right
    mov     r11d, ecx
    jmp     .check_right
.right:
    mov     r11d, eax
.check_right:
    cmp     r8d, esi
    jge     .maybe_swap
    mov     r9d, dword [rdi + r8*4]
    mov     r10d, dword [rdi + r11*4]
    cmp     r9d, r10d
    jle     .maybe_swap
    mov     r11d, r8d
.maybe_swap:
    cmp     r11d, eax
    je      .done
    mov     r9d, dword [rdi + rax*4]
    mov     r10d, dword [rdi + r11*4]
    mov     dword [rdi + rax*4], r10d
    mov     dword [rdi + r11*4], r9d
    mov     eax, r11d
    jmp     .loop
.done:
    ret

; 统计：rdi = 有序数组, esi = 长度, edx = 值 -> eax = 出现次数
mle_count:
    xor     eax, eax
    mov     ecx, esi
.lb:
    cmp     eax, ecx
    jge     .lb_done
    lea     r9d, [rax + rcx]
    shr     r9d, 1
    cmp     dword [rdi + r9*4], edx
    jl      .lb_right
    mov     ecx, r9d
    jmp     .lb
.lb_right:
    lea     eax, [r9 + 1]
    jmp     .lb
.lb_done:
    mov     r8d, eax
    xor     eax, eax
    mov     ecx, esi
.ub:
    cmp     eax, ecx
    jge     .ub_done
    lea     r9d, [rax + rcx]
    shr     r9d, 1
    cmp     dword [rdi + r9*4], edx
    jle     .ub_right
    mov     ecx, r9d
    jmp     .ub
.ub_right:
    lea     eax, [r9 + 1]
    jmp     .ub
.ub_done:
    sub     eax, r8d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
