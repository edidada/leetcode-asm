; LeetCode 3457. Eat Pizzas!
; long long maxWeight(int *pizzas, int pizzasSize)
; Sort ascending.  There are n/4 days; ceil(days/2) odd days take the
; largest available pizza, and the remaining even days take the second
; largest of the next group of four.
;
; System V AMD64 ABI: rdi = pizzas, esi = pizzasSize, return value rax

default rel

section .bss
align 4
ep_buf:
    resd 200005

section .text
global maxWeight
maxWeight:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r14d, esi               ; n
    lea     r12, [rel ep_buf]
    xor     ecx, ecx
.copy:
    cmp     ecx, r14d
    jge     .copied
    mov     eax, dword [rdi + rcx*4]
    mov     dword [r12 + rcx*4], eax
    inc     ecx
    jmp     .copy
.copied:
    mov     rdi, r12
    mov     esi, r14d
    call    sort_ints

    mov     r13d, r14d
    shr     r13d, 2                 ; days
    mov     ebx, r13d
    inc     ebx
    shr     ebx, 1                  ; odd days
    mov     ecx, r13d
    shr     ecx, 1                  ; even days

    xor     r9, r9                  ; total weight
    xor     edx, edx                ; t
.odd_loop:
    cmp     edx, ebx
    jge     .even_setup
    mov     eax, r14d
    dec     eax
    sub     eax, edx                ; n - 1 - t
    movsxd  rax, eax
    movsxd  r11, dword [r12 + rax*4]
    add     r9, r11
    inc     edx
    jmp     .odd_loop

.even_setup:
    mov     eax, r14d
    sub     eax, ebx
    sub     eax, 2                  ; n - odd - 2
    mov     r10d, eax
    xor     edx, edx
.even_loop:
    cmp     edx, ecx
    jge     .done
    movsxd  rax, r10d
    movsxd  r11, dword [r12 + rax*4]
    add     r9, r11
    sub     r10d, 2
    inc     edx
    jmp     .even_loop

.done:
    mov     rax, r9
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

; ascending heapsort for 32-bit integers
; rdi = array, esi = n
sort_ints:
    push    rbx
    mov     ebx, esi
    cmp     ebx, 2
    jl      .sort_done
    mov     r8d, ebx
    shr     r8d, 1
    dec     r8d
.build:
    cmp     r8d, 0
    jl      .extract_init
    mov     esi, r8d
    lea     edx, [rbx - 1]
    call    sift_int
    dec     r8d
    jmp     .build
.extract_init:
    dec     ebx
.extract:
    cmp     ebx, 0
    jle     .sort_done
    mov     eax, dword [rdi]
    mov     ecx, dword [rdi + rbx*4]
    mov     dword [rdi], ecx
    mov     dword [rdi + rbx*4], eax
    xor     esi, esi
    mov     edx, ebx
    dec     edx
    call    sift_int
    dec     ebx
    jmp     .extract
.sort_done:
    pop     rbx
    ret

; rdi = array, esi = root, edx = end (inclusive)
sift_int:
    push    r8
    push    r9
    push    r10
    push    r11
    mov     r8d, esi
.sift_loop:
    lea     r9d, [r8d*2 + 1]
    cmp     r9d, edx
    jg      .sift_done
    mov     r10d, r9d
    lea     r11d, [r9d + 1]
    cmp     r11d, edx
    jg      .child_chosen
    mov     eax, dword [rdi + r10*4]
    cmp     dword [rdi + r11*4], eax
    jle     .child_chosen
    mov     r10d, r11d
.child_chosen:
    mov     eax, dword [rdi + r8*4]
    cmp     eax, dword [rdi + r10*4]
    jge     .sift_done
    mov     eax, dword [rdi + r8*4]
    mov     ecx, dword [rdi + r10*4]
    mov     dword [rdi + r8*4], ecx
    mov     dword [rdi + r10*4], eax
    mov     r8d, r10d
    jmp     .sift_loop
.sift_done:
    pop     r11
    pop     r10
    pop     r9
    pop     r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
