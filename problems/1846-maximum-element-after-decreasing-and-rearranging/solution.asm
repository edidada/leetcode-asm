; LeetCode 1846. Maximum Element After Decreasing and Rearranging
; int maximumElementAfterDecrementingAndRearranging(int *arr, int arrSize)
; 排序后令第一个元素为 1，之后每个元素最多取前一个元素加 1，
; 即 cur = min(arr[i], cur + 1)。
;
; System V AMD64 ABI: rdi = arr, esi = arrSize

default rel

section .bss
align 4
rearrange_sorted:
    resd 100000

section .text
global maximumElementAfterDecrementingAndRearranging
maximumElementAfterDecrementingAndRearranging:
    cmp     esi, 0
    jle     .zero
    push    rbx
    push    r12
    push    r13
    push    r14
    mov     r12, rdi                ; arr
    mov     r13d, esi               ; n
    lea     r14, [rel rearrange_sorted]

    xor     ecx, ecx
.copy:
    cmp     ecx, r13d
    jge     .sorted
    mov     eax, [r12 + rcx*4]
    mov     [r14 + rcx*4], eax
    inc     ecx
    jmp     .copy

.sorted:
    mov     rdi, r14
    mov     esi, r13d
    call    heap_sort_i32

    mov     eax, 1                  ; cur
    mov     ecx, 1
.loop:
    cmp     ecx, r13d
    jge     .done
    mov     edx, [r14 + rcx*4]
    lea     r8d, [rax + 1]
    cmp     edx, r8d
    jle     .set
    mov     edx, r8d
.set:
    mov     eax, edx
    inc     ecx
    jmp     .loop

.done:
    pop     r14
    pop     r13
    pop     r12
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
