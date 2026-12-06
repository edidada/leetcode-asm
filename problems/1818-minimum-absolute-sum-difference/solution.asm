; LeetCode 1818. Minimum Absolute Sum Difference
; int minAbsoluteSumDiff(int *nums1, int *nums2, int n)
; 先计算原始绝对差之和，同时把 nums1 排序。对每个 i 在有序数组中二分
; 找到最接近 nums2[i] 的值，计算替换后能获得的最大收益，最后用总和减去收益。
;
; System V AMD64 ABI: rdi = nums1, rsi = nums2, edx = n

default rel

section .bss
align 4
absdiff_sorted:
    resd 100000

section .text
global minAbsoluteSumDiff
minAbsoluteSumDiff:
    test    edx, edx
    jle     .zero
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi                ; nums1
    mov     r13, rsi                ; nums2
    mov     r14d, edx               ; n
    lea     r15, [rel absdiff_sorted]

    xor     ecx, ecx
.copy:
    cmp     ecx, r14d
    jge     .sorted
    mov     eax, [r12 + rcx*4]
    mov     [r15 + rcx*4], eax
    inc     ecx
    jmp     .copy

.sorted:
    mov     rdi, r15
    mov     esi, r14d
    call    heap_sort_i32

    xor     rbx, rbx                ; 原始总和
    xor     ebp, ebp                ; 最大收益
    xor     r8d, r8d                ; i
.loop:
    cmp     r8d, r14d
    jge     .after

    mov     r9d, [r12 + r8*4]       ; a
    mov     r10d, [r13 + r8*4]      ; b
    mov     edx, r9d
    sub     edx, r10d
    mov     esi, edx
    sar     esi, 31
    xor     edx, esi
    sub     edx, esi                ; diff = |a - b|
    mov     r11d, edx
    add     rbx, r11

    ; 在有序 nums1 中找 >= b 的第一个位置
    xor     eax, eax                ; lo
    mov     ecx, r14d
    dec     ecx                     ; hi
.lower:
    cmp     eax, ecx
    jg      .pos
    lea     edx, [rax + rcx]
    shr     edx, 1
    cmp     dword [r15 + rdx*4], r10d
    jl      .go_right
    lea     ecx, [rdx - 1]
    jmp     .lower
.go_right:
    lea     eax, [rdx + 1]
    jmp     .lower

.pos:
    mov     r9d, 0x7fffffff         ; 最接近的距离
    cmp     eax, r14d
    jge     .skip_pos
    mov     edx, [r15 + rax*4]
    sub     edx, r10d
    mov     esi, edx
    sar     esi, 31
    xor     edx, esi
    sub     edx, esi
    mov     r9d, edx
.skip_pos:
    test    eax, eax
    jle     .skip_prev
    mov     edx, [r15 + rax*4 - 4]
    sub     edx, r10d
    mov     esi, edx
    sar     esi, 31
    xor     edx, esi
    sub     edx, esi
    cmp     edx, r9d
    jge     .skip_prev
    mov     r9d, edx
.skip_prev:
    sub     r11d, r9d               ; 收益
    cmp     r11d, ebp
    jle     .next
    mov     ebp, r11d
.next:
    inc     r8d
    jmp     .loop

.after:
    mov     rax, rbx
    sub     rax, rbp
    xor     edx, edx
    mov     rcx, 1000000007
    div     rcx
    mov     eax, edx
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

; void heap_sort_i32(int *a, int n)
heap_sort_i32:
    cmp     esi, 2
    jl      .ret
    push    rbx
    push    r12
    push    r13
    mov     rbx, rdi
    mov     r12d, esi
    mov     r13d, esi
    shr     r13d, 1
    dec     r13d
.build:
    mov     rdi, rbx
    mov     esi, r13d
    mov     edx, r12d
    call    sift_down_i32
    dec     r13d
    jns     .build
    mov     r13d, r12d
    dec     r13d
.extract:
    mov     eax, [rbx]
    mov     ecx, [rbx + r13*4]
    mov     [rbx], ecx
    mov     [rbx + r13*4], eax
    mov     rdi, rbx
    xor     esi, esi
    mov     edx, r13d
    call    sift_down_i32
    dec     r13d
    jnz     .extract
    pop     r13
    pop     r12
    pop     rbx
.ret:
    ret

; void sift_down_i32(int *a, int start, int end)
sift_down_i32:
    mov     eax, esi
    mov     r8d, [rdi + rax*4]
.loop:
    lea     ecx, [rax*2 + 1]
    cmp     ecx, edx
    jge     .place
    lea     r9d, [rcx + 1]
    cmp     r9d, edx
    jge     .no_right
    mov     r10d, [rdi + rcx*4]
    mov     r11d, [rdi + r9*4]
    cmp     r11d, r10d
    jle     .no_right
    mov     ecx, r9d
.no_right:
    mov     r9d, [rdi + rcx*4]
    cmp     r8d, r9d
    jge     .place
    mov     [rdi + rax*4], r9d
    mov     eax, ecx
    jmp     .loop
.place:
    mov     [rdi + rax*4], r8d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
