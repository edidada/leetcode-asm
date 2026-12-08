; LeetCode 3301. Maximize the Total Height of Unique Towers
; long long maximumTotalSum(int *maximumHeight, int maximumHeightSize)
; 贪心：把所有上限降序排列，每座塔取不超过自身上限且严格低于前一座塔的高度。
;
; System V AMD64 ABI: rdi = maximumHeight, esi = maximumHeightSize, 返回值 rax

default rel

section .bss
align 4
t3301_buf:
    resd 100005

section .text
global maximumTotalSum
maximumTotalSum:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12d, esi               ; n
    lea     r13, [rel t3301_buf]

    ; 复制输入，避免修改调用方数组
    xor     ecx, ecx
.copy:
    cmp     ecx, r12d
    jge     .sort
    mov     eax, dword [rdi + rcx*4]
    mov     dword [r13 + rcx*4], eax
    inc     ecx
    jmp     .copy

.sort:
    mov     rdi, r13
    mov     esi, r12d
    call    t3301_sort              ; 升序堆排序

    mov     r14, 0x7fffffffffffffff ; prev = 无穷大
    xor     ebx, ebx                ; total
    mov     ecx, r12d
    dec     ecx
.loop:
    test    ecx, ecx
    js      .done
    movsxd  rax, dword [r13 + rcx*4]
    lea     r8, [r14 - 1]           ; 上一座塔高度减一
    cmp     rax, r8
    cmovg   rax, r8                 ; h = min(a[i], prev - 1)
    test    rax, rax
    jle     .bad                    ; 高度必须为正
    add     rbx, rax
    mov     r14, rax
    dec     ecx
    jmp     .loop

.done:
    mov     rax, rbx
    jmp     .ret
.bad:
    mov     rax, -1
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

; ---------------------------------------------------------------
; t3301_sort: 原地升序堆排序
;   rdi = 数组, esi = 长度
; ---------------------------------------------------------------
t3301_sort:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi
    mov     r14d, r13d
    sar     r14d, 1
    dec     r14d                    ; i = n/2 - 1
.build:
    test    r14d, r14d
    js      .build_done
    mov     rdi, r12
    mov     esi, r14d
    mov     edx, r13d
    call    t3301_sift
    dec     r14d
    jmp     .build
.build_done:
    mov     r14d, r13d
    dec     r14d
.extract:
    cmp     r14d, 0
    jle     .done
    mov     eax, dword [r12]
    mov     ecx, dword [r12 + r14*4]
    mov     dword [r12], ecx
    mov     dword [r12 + r14*4], eax
    mov     rdi, r12
    xor     esi, esi
    mov     edx, r14d
    call    t3301_sift
    dec     r14d
    jmp     .extract
.done:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

; ---------------------------------------------------------------
; t3301_sift: 最大堆下沉
;   rdi = 数组, esi = 起点, edx = 堆大小
; ---------------------------------------------------------------
t3301_sift:
    mov     r8d, esi                ; i
.loop:
    lea     r9d, [r8*2 + 1]         ; l = 2*i + 1
    cmp     r9d, edx
    jge     .done
    mov     r10d, r8d               ; largest = i
    mov     eax, dword [rdi + r9*4]
    cmp     eax, dword [rdi + r8*4]
    jle     .check_r
    mov     r10d, r9d
.check_r:
    lea     r11d, [r9 + 1]          ; r = l + 1
    cmp     r11d, edx
    jge     .maybe_swap
    mov     eax, dword [rdi + r11*4]
    cmp     eax, dword [rdi + r10*4]
    jle     .maybe_swap
    mov     r10d, r11d
.maybe_swap:
    cmp     r10d, r8d
    je      .done
    mov     eax, dword [rdi + r8*4]
    mov     ecx, dword [rdi + r10*4]
    mov     dword [rdi + r8*4], ecx
    mov     dword [rdi + r10*4], eax
    mov     r8d, r10d
    jmp     .loop
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
