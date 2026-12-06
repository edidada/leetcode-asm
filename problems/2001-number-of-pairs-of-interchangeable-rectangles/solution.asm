; LeetCode 2001. Number of Pairs of Interchangeable Rectangles
; long long interchangeableRectangles(int **rectangles, int rectanglesSize,
;                                    int *rectanglesColSize)
; 用 gcd 把每个矩形约分成最简比例，排序后统计相同比例的组，
; 每组内两两配对，累加 C(k, 2)。
;
; System V AMD64 ABI: rdi = rectangles, esi = rectanglesSize, rdx = rectanglesColSize

default rel

section .bss
align 4
rect_pairs:
    resd 200000

section .text

; int gcd(int a, int b)   rdi = a, esi = b  ->  eax
gcd:
    mov     eax, edi
    mov     ecx, esi
.loop:
    test    ecx, ecx
    jz      .done
    xor     edx, edx
    div     ecx
    mov     eax, ecx
    mov     ecx, edx
    jmp     .loop
.done:
    ret

; void pair_sift(int *a, int start, int end)   每个元素是 (w, h)
pair_sift:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     rbx, rdi
    mov     r12d, esi
    mov     r13d, edx
    mov     r14d, dword [rbx + r12*8]
    mov     r15d, dword [rbx + r12*8 + 4]

.loop:
    lea     eax, [r12*2 + 1]
    cmp     eax, r13d
    jge     .place
    mov     esi, eax                ; best child = left
    lea     edi, [rax + 1]
    cmp     edi, r13d
    jge     .have_child
    movsxd  r8, dword [rbx + rdi*8]       ; right w
    movsxd  r9, dword [rbx + rdi*8 + 4]   ; right h
    movsxd  r10, dword [rbx + rsi*8]      ; left w
    movsxd  r11, dword [rbx + rsi*8 + 4]  ; left h
    mov     rax, r8
    imul    rax, r11                ; right w * left h
    mov     rdx, r10
    imul    rdx, r9                 ; left w * right h
    cmp     rax, rdx
    jle     .have_child
    mov     esi, edi
.have_child:
    movsxd  r8, dword [rbx + rsi*8]       ; child w
    movsxd  r9, dword [rbx + rsi*8 + 4]   ; child h
    mov     rax, r8
    imul    rax, r15                ; child w * root h
    mov     rdx, r14
    imul    rdx, r9                 ; root w * child h
    cmp     rax, rdx
    jle     .place
    mov     rax, qword [rbx + rsi*8]
    mov     qword [rbx + r12*8], rax
    mov     r12d, esi
    jmp     .loop

.place:
    mov     dword [rbx + r12*8], r14d
    mov     dword [rbx + r12*8 + 4], r15d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

; void pair_sort(int *a, int n)
pair_sort:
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
    call    pair_sift
    dec     r13d
    jns     .build
    mov     r13d, r12d
    dec     r13d
.extract:
    mov     rax, qword [rbx]
    mov     rcx, qword [rbx + r13*8]
    mov     qword [rbx], rcx
    mov     qword [rbx + r13*8], rax
    mov     rdi, rbx
    xor     esi, esi
    mov     edx, r13d
    call    pair_sift
    dec     r13d
    jnz     .extract
.done:
    pop     r13
    pop     r12
    pop     rbx
    ret

global interchangeableRectangles
interchangeableRectangles:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi                ; rectangles
    mov     r12d, esi               ; n
    lea     r15, [rel rect_pairs]
    xor     r13d, r13d

.reduce:
    cmp     r13d, r12d
    jge     .sort
    mov     r14, qword [rbx + r13*8]
    mov     edi, dword [r14]
    mov     esi, dword [r14 + 4]
    call    gcd
    mov     ecx, eax                ; g
    mov     eax, dword [r14]
    xor     edx, edx
    div     ecx
    mov     r8d, eax                ; reduced width
    mov     eax, dword [r14 + 4]
    xor     edx, edx
    div     ecx
    lea     edx, [r13 + r13]
    mov     dword [r15 + rdx*4], r8d
    mov     dword [r15 + rdx*4 + 4], eax
    inc     r13d
    jmp     .reduce

.sort:
    lea     rdi, [rel rect_pairs]
    mov     esi, r12d
    call    pair_sort

    lea     rbx, [rel rect_pairs]
    xor     r8, r8                  ; total pairs (64-bit)
    xor     ecx, ecx                ; run start
.count:
    cmp     ecx, r12d
    jge     .done
    mov     edx, ecx
    inc     edx                     ; run end (exclusive)
.run:
    cmp     edx, r12d
    jge     .run_done
    mov     rax, qword [rbx + rcx*8]
    cmp     rax, qword [rbx + rdx*8]
    jne     .run_done
    inc     edx
    jmp     .run
.run_done:
    mov     eax, edx
    sub     eax, ecx                ; run length
    movsxd  rax, eax
    mov     r9, rax
    dec     r9
    imul    rax, r9
    shr     rax, 1                  ; C(len, 2)
    add     r8, rax
    mov     ecx, edx
    jmp     .count
.done:
    mov     rax, r8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
