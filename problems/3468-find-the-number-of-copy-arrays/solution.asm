; LeetCode 3468. Find the Number of Copy Arrays
; int countArrays(int *original, int originalSize, int **bounds,
;                 int boundsSize, int *boundsColSize)
; copy[i] = copy[0] + original[i] - original[0], so every bound restricts
; copy[0] to an interval.  Intersect all intervals and count the integers.
;
; System V AMD64 ABI: rdi = original, esi = n, rdx = bounds,
;                      ecx = boundsSize, r8 = boundsColSize

default rel

section .text
global countArrays
countArrays:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    movsxd  r10, dword [rdi]        ; original[0]
    mov     r11, -4000000000000000000   ; L
    mov     r12, 4000000000000000000    ; R
    xor     ebx, ebx                ; i

.loop:
    cmp     ebx, esi
    jge     .finish

    movsxd  rax, dword [rdi + rbx*4]
    sub     rax, r10                ; diff = original[i] - original[0]

    mov     r9, qword [rdx + rbx*8]
    movsxd  r13, dword [r9]         ; u
    sub     r13, rax                ; u - diff
    cmp     r13, r11
    cmovg   r11, r13

    movsxd  r13, dword [r9 + 4]     ; v
    sub     r13, rax                ; v - diff
    cmp     r13, r12
    cmovl   r12, r13

    inc     ebx
    jmp     .loop

.finish:
    xor     eax, eax
    cmp     r12, r11
    jl      .out
    mov     rax, r12
    sub     rax, r11
    inc     rax
    ; the number of valid arrays fits in 32 bits
    mov     eax, eax
.out:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
