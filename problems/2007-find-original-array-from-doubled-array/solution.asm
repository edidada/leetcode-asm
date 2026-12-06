; LeetCode 2007. Find Original Array From Doubled Array
; int *findOriginalArray(int *changed, int changedSize, int *returnSize)
; 排序后从小到大配对 x 与 2x；任一元素无法配对就返回空数组。
;
; System V AMD64 ABI: rdi = changed, esi = changedSize, rdx = returnSize

default rel

section .bss
align 4
changed_counts:
    resd 100002
original_array:
    resd 50000

section .text

; void int_sift(int *a, int start, int end)
int_sift:
    mov     eax, esi
    mov     r8d, dword [rdi + rax*4]
.loop:
    lea     ecx, [rax*2 + 1]
    cmp     ecx, edx
    jge     .place
    lea     r9d, [rcx + 1]
    cmp     r9d, edx
    jge     .no_right
    mov     r10d, dword [rdi + rcx*4]
    mov     r11d, dword [rdi + r9*4]
    cmp     r11d, r10d
    jle     .no_right
    mov     ecx, r9d
.no_right:
    mov     r10d, dword [rdi + rcx*4]
    cmp     r8d, r10d
    jge     .place
    mov     dword [rdi + rax*4], r10d
    mov     eax, ecx
    jmp     .loop
.place:
    mov     dword [rdi + rax*4], r8d
    ret

; void int_sort(int *a, int n)
int_sort:
    push    rbx
    push    r12
    push    r13
    mov     rbx, rdi
    mov     r12d, esi
    cmp     r12d, 2
    jl      .done
    mov     r13d, r12d
    shr     r13d, 1
    dec     r13d
.build:
    mov     rdi, rbx
    mov     esi, r13d
    mov     edx, r12d
    call    int_sift
    dec     r13d
    jns     .build
    mov     r13d, r12d
    dec     r13d
.extract:
    mov     eax, dword [rbx]
    mov     ecx, dword [rbx + r13*4]
    mov     dword [rbx], ecx
    mov     dword [rbx + r13*4], eax
    mov     rdi, rbx
    xor     esi, esi
    mov     edx, r13d
    call    int_sift
    dec     r13d
    jnz     .extract
.done:
    pop     r13
    pop     r12
    pop     rbx
    ret

global findOriginalArray
findOriginalArray:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi                ; changed
    mov     r12d, esi               ; n
    mov     r13, rdx                ; returnSize
    lea     r14, [rel changed_counts]
    lea     r15, [rel original_array]

    xor     ecx, ecx
.clear:
    cmp     ecx, 100002
    jge     .cleared
    mov     dword [r14 + rcx*4], 0
    inc     ecx
    jmp     .clear
.cleared:
    test    r12d, r12d
    jz      .empty
    test    r12d, 1
    jnz     .empty

    mov     rdi, rbx
    mov     esi, r12d
    call    int_sort

    xor     ecx, ecx
.count:
    cmp     ecx, r12d
    jge     .consume
    mov     eax, dword [rbx + rcx*4]
    inc     dword [r14 + rax*4]
    inc     ecx
    jmp     .count

.consume:
    xor     r8d, r8d                ; result length

    ; 0 只能和 0 配对
    mov     eax, dword [r14]
    test    eax, 1
    jnz     .empty
    shr     eax, 1
    xor     ecx, ecx
.zero_loop:
    cmp     ecx, eax
    jge     .zero_done
    mov     dword [r15 + r8*4], 0
    inc     r8d
    inc     ecx
    jmp     .zero_loop
.zero_done:
    mov     dword [r14], 0

    mov     ecx, 1                  ; x
.loop_x:
    cmp     ecx, 100001
    jge     .ok
    mov     eax, dword [r14 + rcx*4]
    test    eax, eax
    jz      .next_x
    lea     edx, [rcx*2]
    cmp     edx, 100001
    jge     .empty
    mov     eax, dword [r14 + rdx*4]
    test    eax, eax
    jz      .empty
    dec     dword [r14 + rcx*4]
    dec     dword [r14 + rdx*4]
    mov     dword [r15 + r8*4], ecx
    inc     r8d
    jmp     .loop_x
.next_x:
    inc     ecx
    jmp     .loop_x

.ok:
    mov     dword [r13], r8d
    mov     rax, r15
    jmp     .restore
.empty:
    mov     dword [r13], 0
    mov     rax, r15

.restore:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
