; LeetCode 3462. Maximum Sum With at Most K Elements
; long long maxSum(int **grid, int gridSize, int *gridColSize,
;                  int *limits, int limitsSize, int k)
; Sort every row ascending, keep its largest limits[i] values, then take
; the k largest values from the collected candidates.
;
; System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize,
;                      rcx = limits, r8d = limitsSize, r9d = k

default rel

section .bss
align 4
ms_vals:
    resd 250005
ms_row:
    resd 505
ms_k:
    resd 1

section .text
global maxSum
maxSum:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; grid
    mov     r13d, esi               ; rows
    mov     r14, rdx                ; gridColSize
    mov     r15, rcx                ; limits
    mov     dword [rel ms_k], r9d

    xor     ebp, ebp                ; number of collected values
    xor     ebx, ebx                ; row index
.row_loop:
    cmp     ebx, r13d
    jge     .rows_done

    mov     ecx, dword [r14]        ; m
    mov     rdi, qword [r12 + rbx*8]
    lea     rsi, [rel ms_row]
    xor     edx, edx
.copy_row:
    cmp     edx, ecx
    jge     .row_copied
    mov     eax, dword [rdi + rdx*4]
    mov     dword [rsi + rdx*4], eax
    inc     edx
    jmp     .copy_row
.row_copied:
    lea     rdi, [rel ms_row]
    mov     esi, ecx
    call    sort_ints

    mov     edx, dword [r15 + rbx*4] ; limit
    mov     ecx, dword [r14]         ; m
    cmp     edx, ecx
    jle     .limit_ok
    mov     edx, ecx
.limit_ok:
    mov     eax, ecx
    sub     eax, edx                 ; first of the largest limit values
    lea     rsi, [rel ms_row]
    lea     rdi, [rel ms_vals]
.append_loop:
    cmp     eax, ecx
    jge     .append_done
    movsxd  r10, eax
    mov     r11d, dword [rsi + r10*4]
    mov     dword [rdi + rbp*4], r11d
    inc     ebp
    inc     eax
    jmp     .append_loop
.append_done:
    inc     ebx
    jmp     .row_loop
.rows_done:

    lea     rdi, [rel ms_vals]
    mov     esi, ebp
    call    sort_ints

    mov     ecx, dword [rel ms_k]
    cmp     ecx, ebp
    jle     .k_ok
    mov     ecx, ebp
.k_ok:
    xor     r8, r8                  ; total
    mov     eax, ebp
    sub     eax, ecx
    movsxd  r9, eax
    lea     rdi, [rel ms_vals]
.sum_loop:
    cmp     r9d, ebp
    jge     .sum_done
    movsxd  rax, dword [rdi + r9*4]
    add     r8, rax
    inc     r9d
    jmp     .sum_loop
.sum_done:
    mov     rax, r8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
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
