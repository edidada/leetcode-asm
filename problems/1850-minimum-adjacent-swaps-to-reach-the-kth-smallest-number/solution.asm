; LeetCode 1850. Minimum Adjacent Swaps to Reach the K-th Smallest Number
; int getMinSwaps(char *num, int k)
; 先对 num 连续求 k 次下一个排列得到目标串，再贪心地把原串逐位匹配到目标串，
; 每次找到目标位置上的字符并冒泡左移，移动次数即为最少相邻交换数。
;
; System V AMD64 ABI: rdi = num, esi = k

default rel

section .bss
swap_buf:
    resb 1002

section .text
global getMinSwaps
getMinSwaps:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi                ; 原串
    mov     r13d, esi               ; k
    lea     r14, [rel swap_buf]

    xor     ecx, ecx
.copy:
    mov     al, [r12 + rcx]
    mov     [r14 + rcx], al
    test    al, al
    jz      .copied
    inc     ecx
    jmp     .copy
.copied:

    mov     ebx, r13d
.perm:
    test    ebx, ebx
    jz      .count
    mov     rdi, r14
    call    next_perm
    dec     ebx
    jmp     .perm

.count:
    xor     r15d, r15d
.len:
    cmp     byte [r14 + r15], 0
    je      .outer_init
    inc     r15d
    jmp     .len

.outer_init:
    xor     r8d, r8d                ; i
    xor     r9d, r9d                ; 交换次数
.outer:
    cmp     r8d, r15d
    jge     .done
    mov     al, [r12 + r8]          ; 原串当前字符
    mov     ecx, r8d
.findj:
    cmp     byte [r14 + rcx], al
    je      .found
    inc     ecx
    jmp     .findj
.found:
    mov     edx, ecx
.bubble:
    cmp     edx, r8d
    jle     .nexti
    mov     r10b, [r14 + rdx - 1]
    mov     r11b, [r14 + rdx]
    mov     [r14 + rdx - 1], r11b
    mov     [r14 + rdx], r10b
    dec     edx
    inc     r9d
    jmp     .bubble
.nexti:
    inc     r8d
    jmp     .outer

.done:
    mov     eax, r9d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

; void next_perm(char *a)  原地求下一个字典序排列
next_perm:
    xor     r8d, r8d
.len:
    cmp     byte [rdi + r8], 0
    je      .got
    inc     r8d
    jmp     .len
.got:
    lea     edx, [r8 - 2]           ; i
.find_i:
    test    edx, edx
    js      .done
    mov     al, [rdi + rdx]
    cmp     al, [rdi + rdx + 1]
    jl      .found_i
    dec     edx
    jmp     .find_i
.found_i:
    lea     ecx, [r8 - 1]           ; j
.find_j:
    mov     al, [rdi + rcx]
    cmp     al, [rdi + rdx]
    jg      .swap
    dec     ecx
    jmp     .find_j
.swap:
    mov     al, [rdi + rdx]
    mov     r9b, [rdi + rcx]
    mov     [rdi + rdx], r9b
    mov     [rdi + rcx], al
    lea     eax, [rdx + 1]          ; l
    lea     ecx, [r8 - 1]           ; r
.rev:
    cmp     eax, ecx
    jge     .done
    mov     r9b, [rdi + rax]
    mov     r10b, [rdi + rcx]
    mov     [rdi + rax], r10b
    mov     [rdi + rcx], r9b
    inc     eax
    dec     ecx
    jmp     .rev
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
