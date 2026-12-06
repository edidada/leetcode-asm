; LeetCode 1985. Find the Kth Largest Integer in the Array
; char *kthLargestNumber(char **nums, int numsSize, int k)
; 按数值把字符串升序排序（先比长度，再逐位比较），返回下标 numsSize - k。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k

default rel

section .text

; int str_gt(const char *a, const char *b)
; a 的数值大于 b 时返回 1，否则返回 0。
str_gt:
    xor     ecx, ecx
.len_a:
    cmp     byte [rdi + rcx], 0
    je      .len_a_done
    inc     ecx
    jmp     .len_a
.len_a_done:
    xor     edx, edx
.len_b:
    cmp     byte [rsi + rdx], 0
    je      .len_b_done
    inc     edx
    jmp     .len_b
.len_b_done:
    cmp     ecx, edx
    jg      .greater
    jl      .not_greater
    xor     r8d, r8d
.cmp_loop:
    cmp     r8d, ecx
    jge     .not_greater
    mov     al, byte [rdi + r8]
    cmp     al, byte [rsi + r8]
    ja      .greater
    jb      .not_greater
    inc     r8d
    jmp     .cmp_loop
.greater:
    mov     eax, 1
    ret
.not_greater:
    xor     eax, eax
    ret

; void str_sift(char **a, int start, int end)
str_sift:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     rbx, rdi
    mov     r12d, esi
    mov     r13d, edx
    mov     r14, qword [rbx + r12*8]

.loop:
    lea     r15d, [r12*2 + 1]
    cmp     r15d, r13d
    jge     .place
    lea     ecx, [r15 + 1]
    cmp     ecx, r13d
    jge     .have_child
    mov     rdi, qword [rbx + rcx*8]
    mov     rsi, qword [rbx + r15*8]
    call    str_gt
    test    eax, eax
    jz      .have_child
    lea     r15d, [r12*2 + 2]
.have_child:
    mov     rdi, qword [rbx + r15*8]
    mov     rsi, r14
    call    str_gt
    test    eax, eax
    jz      .place
    mov     rax, qword [rbx + r15*8]
    mov     qword [rbx + r12*8], rax
    mov     r12d, r15d
    jmp     .loop

.place:
    mov     qword [rbx + r12*8], r14
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

; void sort_strings(char **a, int n)
sort_strings:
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
    call    str_sift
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
    call    str_sift
    dec     r13d
    jnz     .extract
.done:
    pop     r13
    pop     r12
    pop     rbx
    ret

global kthLargestNumber
kthLargestNumber:
    push    rbx
    push    r12
    mov     rbx, rdi
    mov     r12d, esi
    sub     r12d, edx               ; ascending index of k-th largest
    call    sort_strings
    movsxd  rax, r12d
    mov     rax, qword [rbx + rax*8]
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
