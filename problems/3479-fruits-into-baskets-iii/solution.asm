; LeetCode 3479. Fruits Into Baskets III
; int numOfUnplacedFruits(int *fruits, int fruitsSize, int *baskets,
;                         int basketsSize)
; Segment tree of maximum capacities.  For each fruit, descend left-first to
; the leftmost basket whose capacity is at least the fruit, then set it to 0.
;
; System V AMD64 ABI: rdi = fruits, esi = fruitsSize, rdx = baskets,
;                      ecx = basketsSize

default rel

section .bss
align 4
fb_tree:
    resd 300000

section .text
global numOfUnplacedFruits
numOfUnplacedFruits:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; fruits
    mov     r13d, esi               ; fruitsSize
    mov     r14, rdx                ; baskets
    mov     r15d, ecx               ; basketsSize

    mov     ebx, 1
.size_loop:
    cmp     ebx, r15d
    jge     .size_done
    shl     ebx, 1
    jmp     .size_loop
.size_done:

    lea     rdi, [rel fb_tree]
    mov     edx, ebx
    add     edx, edx
    xor     ecx, ecx
.clear:
    cmp     ecx, edx
    jge     .cleared
    mov     dword [rdi + rcx*4], 0
    inc     ecx
    jmp     .clear
.cleared:

    ; leaves
    xor     ecx, ecx
.leaves:
    cmp     ecx, r15d
    jge     .leaves_done
    mov     eax, dword [r14 + rcx*4]
    lea     edx, [rbx + rcx]
    mov     dword [rdi + rdx*4], eax
    inc     ecx
    jmp     .leaves
.leaves_done:

    ; build internal nodes
    lea     ecx, [rbx - 1]
.build:
    cmp     ecx, 0
    jle     .built
    lea     edx, [rcx*2]
    mov     eax, dword [rdi + rdx*4]
    lea     esi, [rdx + 1]
    cmp     dword [rdi + rsi*4], eax
    jle     .store
    mov     eax, dword [rdi + rsi*4]
.store:
    mov     dword [rdi + rcx*4], eax
    dec     ecx
    jmp     .build
.built:

    xor     ebp, ebp                ; unplaced
    xor     r10d, r10d              ; fruit index
.fruit_loop:
    cmp     r10d, r13d
    jge     .done
    movsxd  rax, r10d
    mov     edx, dword [r12 + rax*4] ; fruit weight
    cmp     dword [rdi + 4], edx
    jl      .unplaced

    mov     ecx, 1
.descend:
    cmp     ecx, ebx
    jge     .leaf
    lea     eax, [rcx*2]
    cmp     dword [rdi + rax*4], edx
    jl      .go_right
    mov     ecx, eax
    jmp     .descend
.go_right:
    inc     eax
    mov     ecx, eax
    jmp     .descend

.leaf:
    mov     dword [rdi + rcx*4], 0
    shr     ecx, 1
.update:
    cmp     ecx, 0
    jle     .updated
    lea     eax, [rcx*2]
    mov     esi, dword [rdi + rax*4]
    lea     r11d, [rax + 1]
    cmp     dword [rdi + r11*4], esi
    jle     .update_store
    mov     esi, dword [rdi + r11*4]
.update_store:
    mov     dword [rdi + rcx*4], esi
    shr     ecx, 1
    jmp     .update
.updated:
    inc     r10d
    jmp     .fruit_loop

.unplaced:
    inc     ebp
    inc     r10d
    jmp     .fruit_loop

.done:
    mov     eax, ebp
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
