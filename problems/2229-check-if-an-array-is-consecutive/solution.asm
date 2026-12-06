; LeetCode 2229. Check if an Array Is Consecutive
; bool isConsecutive(int *nums, int numsSize)
; 复制并排序，然后判断每个相邻元素是否恰好相差 1（这样同时保证了无重复）。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize，返回值 al

default rel

section .bss
align 4
ic_copy: resd 100000

section .text
global isConsecutive
isConsecutive:
    push    rbx
    push    r12
    push    r13

    lea     rbx, [rel ic_copy]
    mov     r12d, esi
    xor     ecx, ecx
.copy:
    cmp     ecx, r12d
    jge     .copied
    mov     eax, dword [rdi + rcx*4]
    mov     dword [rbx + rcx*4], eax
    inc     ecx
    jmp     .copy

.copied:
    mov     rdi, rbx
    mov     esi, r12d
    call    hsort

    mov     eax, 1
    mov     ecx, 1
.check:
    cmp     ecx, r12d
    jge     .done
    mov     r8d, dword [rbx + rcx*4 - 4]
    inc     r8d
    cmp     dword [rbx + rcx*4], r8d
    jne     .false
    inc     ecx
    jmp     .check

.false:
    xor     eax, eax
.done:
    pop     r13
    pop     r12
    pop     rbx
    ret

; void hsort(int *a, int n)：原地堆排序（升序）
hsort:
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
    call    sift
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
    call    sift
    dec     r13d
    jnz     .extract

    pop     r13
    pop     r12
    pop     rbx
.ret:
    ret

; void sift(int *a, int start, int end)：大顶堆下沉，end 为开区间
sift:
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
    cmp     dword [rdi + r9*4], r10d
    jle     .no_right
    mov     ecx, r9d
.no_right:
    mov     r9d, dword [rdi + rcx*4]
    cmp     r8d, r9d
    jge     .place
    mov     dword [rdi + rax*4], r9d
    mov     eax, ecx
    jmp     .loop
.place:
    mov     dword [rdi + rax*4], r8d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
