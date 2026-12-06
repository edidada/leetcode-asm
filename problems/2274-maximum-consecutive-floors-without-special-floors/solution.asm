; LeetCode 2274. Maximum Consecutive Floors Without Special Floors
; int maxConsecutive(int bottom, int top, int *special, int specialSize)
; 把 special 排序后，答案来自三段区间的最大值：
;   special[0] - bottom
;   special[i] - special[i-1] - 1
;   top - special[最后一项]
; 使用堆排序，并把输入复制到静态缓冲区，避免修改调用者的数组。
;
; System V AMD64 ABI: edi = bottom, esi = top, rdx = special,
;                     ecx = specialSize, 返回值 eax

default rel

section .bss
align 4
floor_buf:
    resd 100000

section .text
global maxConsecutive
maxConsecutive:
    test    ecx, ecx
    jle     .no_special

    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12d, edi                   ; bottom
    mov     r13d, esi                   ; top
    mov     r14, rdx                    ; special
    mov     r15d, ecx                   ; specialSize
    lea     rbx, [rel floor_buf]

    xor     ecx, ecx
.copy:
    cmp     ecx, r15d
    jge     .sort
    mov     eax, dword [r14 + rcx*4]
    mov     dword [rbx + rcx*4], eax
    inc     ecx
    jmp     .copy

.sort:
    mov     rdi, rbx
    mov     esi, r15d
    call    floor_sort

    mov     eax, dword [rbx]
    sub     eax, r12d                   ; best = special[0] - bottom
    mov     ecx, 1
.scan:
    cmp     ecx, r15d
    jge     .tail
    mov     edx, dword [rbx + rcx*4]
    sub     edx, dword [rbx + rcx*4 - 4]
    dec     edx
    cmp     edx, eax
    jle     .scan_next
    mov     eax, edx
.scan_next:
    inc     ecx
    jmp     .scan

.tail:
    mov     edx, r13d
    sub     edx, dword [rbx + r15*4 - 4]
    cmp     edx, eax
    jle     .finish
    mov     eax, edx

.finish:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

.no_special:
    mov     eax, esi
    sub     eax, edi
    inc     eax
    ret

; floor_sort(int *a, int n) —— 原地堆排序（升序）
floor_sort:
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
    call    floor_sift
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
    call    floor_sift
    dec     r13d
    jnz     .extract

    pop     r13
    pop     r12
    pop     rbx
.ret:
    ret

; floor_sift(int *a, int start, int end)，end 为开区间
floor_sift:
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
