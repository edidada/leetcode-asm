; LeetCode 2126. Destroying Asteroids
; bool asteroidsDestroyed(int mass, int *asteroids, int asteroidsSize)
; 升序排序后依次吸收；若当前质量小于下一颗小行星则失败。
; 累加后的质量可能超过 32 位，内部使用 64 位。
;
; System V AMD64 ABI: edi = mass, rsi = asteroids, edx = asteroidsSize

default rel

section .text
global asteroidsDestroyed
asteroidsDestroyed:
    push    rbx
    push    r12
    push    r13

    mov     r12d, edi               ; mass
    mov     r13d, edx               ; n
    mov     rbx, rsi                ; asteroids

    mov     rdi, rbx
    mov     esi, r13d
    call    heap_sort

    xor     ecx, ecx
.loop:
    cmp     ecx, r13d
    jge     .true
    movsxd  rax, dword [rbx + rcx*4]
    cmp     r12, rax
    jl      .false
    add     r12, rax
    inc     ecx
    jmp     .loop
.true:
    mov     eax, 1
    jmp     .ret
.false:
    xor     eax, eax
.ret:
    pop     r13
    pop     r12
    pop     rbx
    ret

; ---------------------------------------------------------------
; void heap_sort(int *a, int n)  — 升序堆排序，内部辅助函数
; rdi = a, esi = n
; ---------------------------------------------------------------
heap_sort:
    push    rbx
    push    rbp
    push    r12
    push    r13
    mov     r12, rdi
    mov     r13d, esi

    mov     ebx, r13d
    sar     ebx, 1
    dec     ebx
.build:
    test    ebx, ebx
    js      .build_done
    mov     rdi, r12
    mov     esi, ebx
    mov     edx, r13d
    call    sift_down
    dec     ebx
    jmp     .build
.build_done:
    mov     ebx, r13d
    dec     ebx
.extract:
    test    ebx, ebx
    jle     .done
    mov     eax, dword [r12]
    mov     ecx, dword [r12 + rbx*4]
    mov     dword [r12], ecx
    mov     dword [r12 + rbx*4], eax
    mov     rdi, r12
    xor     esi, esi
    mov     edx, ebx
    call    sift_down
    dec     ebx
    jmp     .extract
.done:
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; void sift_down(int *a, int root, int end)  — end 为开区间
sift_down:
    mov     ecx, esi
.loop:
    lea     r8d, [rcx + rcx + 1]
    cmp     r8d, edx
    jge     .done
    lea     r9d, [r8 + 1]
    cmp     r9d, edx
    jge     .no_right
    mov     eax, dword [rdi + r8*4]
    mov     r10d, dword [rdi + r9*4]
    cmp     eax, r10d
    jge     .no_right
    mov     r8d, r9d
.no_right:
    mov     eax, dword [rdi + rcx*4]
    mov     r10d, dword [rdi + r8*4]
    cmp     eax, r10d
    jge     .done
    mov     dword [rdi + rcx*4], r10d
    mov     dword [rdi + r8*4], eax
    mov     ecx, r8d
    jmp     .loop
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
