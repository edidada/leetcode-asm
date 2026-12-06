; LeetCode 1838. Frequency of the Most Frequent Element
; int maxFrequency(int *nums, int numsSize, int k)
; 排序后使用滑动窗口。窗口内把元素都提升到 nums[right] 的成本为
; nums[right] * len - sum，若超过 k 就收缩左边界。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k

default rel

section .bss
align 4
freq_sorted:
    resd 100000

section .text
global maxFrequency
maxFrequency:
    cmp     esi, 0
    jle     .zero
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r13d, edx               ; k
    mov     r14d, esi               ; n
    lea     r15, [rel freq_sorted]

    xor     ecx, ecx
.copy:
    cmp     ecx, r14d
    jge     .sorted
    mov     eax, [rdi + rcx*4]
    mov     [r15 + rcx*4], eax
    inc     ecx
    jmp     .copy

.sorted:
    mov     rdi, r15
    mov     esi, r14d
    call    heap_sort_i32

    xor     ebx, ebx                ; left
    xor     ebp, ebp                ; right
    xor     r12, r12                ; 窗口和
    xor     r11d, r11d              ; best
.loop:
    cmp     ebp, r14d
    jge     .done
    mov     eax, [r15 + rbp*4]
    add     r12, rax
.inner:
    mov     ecx, ebp
    sub     ecx, ebx
    inc     ecx                     ; len
    mov     eax, [r15 + rbp*4]
    imul    rax, rcx
    sub     rax, r12                ; 提升成本
    cmp     rax, r13
    jle     .ok
    mov     eax, [r15 + rbx*4]
    sub     r12, rax
    inc     ebx
    jmp     .inner
.ok:
    mov     ecx, ebp
    sub     ecx, ebx
    inc     ecx
    cmp     ecx, r11d
    jle     .next
    mov     r11d, ecx
.next:
    inc     ebp
    jmp     .loop

.done:
    mov     eax, r11d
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
