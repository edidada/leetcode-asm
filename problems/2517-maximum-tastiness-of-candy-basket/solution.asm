; LeetCode 2517. Maximum Tastiness of Candy Basket
; int maximumTastiness(int *price, int priceSize, int k)
; 排序后二分答案：判断能否选出 k 个价格，使相邻差值都 >= mid。
; 贪心检查：总是选取第一个满足价格差 >= mid 的糖果。
;
; System V AMD64 ABI: rdi = price, esi = priceSize, edx = k, 返回值 eax

default rel

section .bss
align 4
mt_scratch:
    resd 100005

section .text
global maximumTastiness
maximumTastiness:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; price
    mov     r13d, esi               ; n
    mov     r14d, edx               ; k

    mov     rdi, r12
    lea     rsi, [rel mt_scratch]
    mov     edx, r13d
    call    .tsort
    mov     r15, rax                ; sorted prices

    xor     ebx, ebx                ; lo = 0
    mov     eax, r13d
    dec     eax
    mov     ebp, dword [r15 + rax*4]
    sub     ebp, dword [r15]        ; hi = max - min
    xor     r12d, r12d              ; answer

.bs:
    cmp     ebx, ebp
    jg      .done
    lea     eax, [rbx + rbp]
    sar     eax, 1                  ; mid

    mov     ecx, 1                  ; chosen count
    mov     edx, dword [r15]        ; last chosen price
    mov     esi, 1                  ; index
.chk:
    cmp     esi, r13d
    jge     .chk_done
    mov     edi, dword [r15 + rsi*4]
    sub     edi, edx
    cmp     edi, eax
    jl      .chk_next
    mov     edx, dword [r15 + rsi*4]
    inc     ecx
    cmp     ecx, r14d
    jge     .chk_done
.chk_next:
    inc     esi
    jmp     .chk

.chk_done:
    cmp     ecx, r14d
    jl      .too_big
    mov     r12d, eax               ; feasible
    lea     ebx, [rax + 1]
    jmp     .bs
.too_big:
    lea     ebp, [rax - 1]
    jmp     .bs

.done:
    mov     eax, r12d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; 自底向上归并排序
; 输入：rdi = 数组, rsi = 临时数组, edx = 长度
; 输出：rax = 指向有序数组
.tsort:
    push    rbx
    push    rbp
    mov     r8, rdi
    mov     r9, rsi
    mov     r10d, edx
    mov     r11d, 1
.ts_outer:
    cmp     r11d, r10d
    jge     .ts_finish
    xor     edx, edx
.ts_run:
    cmp     edx, r10d
    jge     .ts_pass
    lea     ebx, [rdx + r11]
    cmp     ebx, r10d
    jle     .ts_mid
    mov     ebx, r10d
.ts_mid:
    lea     ebp, [rdx + r11*2]
    cmp     ebp, r10d
    jle     .ts_end
    mov     ebp, r10d
.ts_end:
    mov     esi, edx
    mov     edi, ebx
.ts_merge:
    cmp     esi, ebx
    jge     .ts_right
    cmp     edi, ebp
    jge     .ts_left
    mov     eax, dword [r8 + rsi*4]
    mov     ecx, dword [r8 + rdi*4]
    cmp     eax, ecx
    jg      .ts_take_r
    mov     dword [r9 + rdx*4], eax
    inc     esi
    inc     edx
    jmp     .ts_merge
.ts_take_r:
    mov     dword [r9 + rdx*4], ecx
    inc     edi
    inc     edx
    jmp     .ts_merge
.ts_left:
    cmp     esi, ebx
    jge     .ts_run_end
    mov     eax, dword [r8 + rsi*4]
    mov     dword [r9 + rdx*4], eax
    inc     esi
    inc     edx
    jmp     .ts_left
.ts_right:
    cmp     edi, ebp
    jge     .ts_run_end
    mov     eax, dword [r8 + rdi*4]
    mov     dword [r9 + rdx*4], eax
    inc     edi
    inc     edx
    jmp     .ts_right
.ts_run_end:
    mov     edx, ebp
    jmp     .ts_run
.ts_pass:
    mov     rax, r8
    mov     r8, r9
    mov     r9, rax
    add     r11d, r11d
    jmp     .ts_outer
.ts_finish:
    mov     rax, r8
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
