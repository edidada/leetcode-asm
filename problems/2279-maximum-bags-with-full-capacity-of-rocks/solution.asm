; LeetCode 2279. Maximum Bags With Full Capacity of Rocks
; int maximumBags(int *capacity, int capacitySize, int *rocks,
;                 int rocksSize, int additionalRocks)
; 每个袋子还缺 capacity[i] - rocks[i] 块石头。
; 把缺口排序，从小到大尽量补充，能补满的袋子数就是答案。
;
; System V AMD64 ABI: rdi = capacity, esi = capacitySize, rdx = rocks,
;                     ecx = rocksSize, r8d = additionalRocks, 返回值 eax

default rel

section .bss
align 4
bags_deficit:
    resd 100000

section .text
global maximumBags
maximumBags:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                    ; capacity
    mov     r13, rdx                    ; rocks
    mov     r14d, esi                   ; n
    mov     r15d, r8d                   ; additionalRocks
    lea     rbx, [rel bags_deficit]

    xor     ecx, ecx
.copy:
    cmp     ecx, r14d
    jge     .sort
    mov     eax, dword [r12 + rcx*4]
    sub     eax, dword [r13 + rcx*4]
    mov     dword [rbx + rcx*4], eax
    inc     ecx
    jmp     .copy

.sort:
    mov     rdi, rbx
    mov     esi, r14d
    call    bags_sort

    xor     eax, eax                    ; 已补满的袋子数
    xor     ecx, ecx
.fill:
    cmp     ecx, r14d
    jge     .done
    mov     edx, dword [rbx + rcx*4]
    cmp     edx, r15d
    jg      .done                       ; 后面的缺口只会更大
    sub     r15d, edx
    inc     eax
    inc     ecx
    jmp     .fill

.done:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

; bags_sort(int *a, int n) —— 原地堆排序（升序）
bags_sort:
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
    call    bags_sift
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
    call    bags_sift
    dec     r13d
    jnz     .extract

    pop     r13
    pop     r12
    pop     rbx
.ret:
    ret

; bags_sift(int *a, int start, int end)，end 为开区间
bags_sift:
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
