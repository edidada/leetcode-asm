; LeetCode 1996. The Number of Weak Characters in the Game
; int numberOfWeakCharacters(int **properties, int propertiesSize, int *propertiesColSize)
; 把每个角色编码成可排序的 64 位 key（攻击降序、防御升序），
; 排序后从强到弱扫描并维护已出现的最大防御值。
;
; System V AMD64 ABI: rdi = properties, esi = propertiesSize, rdx = propertiesColSize

default rel

section .bss
align 8
weak_keys:
    resq 100000

section .text

; void u64_sift(unsigned long long *a, int start, int end)
u64_sift:
    mov     eax, esi
    mov     r8, qword [rdi + rax*8]
.loop:
    lea     ecx, [rax*2 + 1]
    cmp     ecx, edx
    jge     .place
    lea     r9d, [rcx + 1]
    cmp     r9d, edx
    jge     .no_right
    mov     r10, qword [rdi + rcx*8]
    mov     r11, qword [rdi + r9*8]
    cmp     r11, r10
    jbe     .no_right
    mov     ecx, r9d
.no_right:
    mov     r10, qword [rdi + rcx*8]
    cmp     r8, r10
    jae     .place
    mov     qword [rdi + rax*8], r10
    mov     eax, ecx
    jmp     .loop
.place:
    mov     qword [rdi + rax*8], r8
    ret

; void u64_sort(unsigned long long *a, int n)
u64_sort:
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
    call    u64_sift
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
    call    u64_sift
    dec     r13d
    jnz     .extract
.done:
    pop     r13
    pop     r12
    pop     rbx
    ret

global numberOfWeakCharacters
numberOfWeakCharacters:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi                ; properties
    mov     r12d, esi               ; n
    lea     r13, [rel weak_keys]
    xor     ecx, ecx

.build_keys:
    cmp     ecx, r12d
    jge     .sorted
    mov     rax, qword [rbx + rcx*8]
    movsxd  rdx, dword [rax]        ; attack
    shl     rdx, 32
    mov     r8d, 100000
    sub     r8d, dword [rax + 4]    ; 100000 - defense
    or      rdx, r8
    mov     qword [r13 + rcx*8], rdx
    inc     ecx
    jmp     .build_keys

.sorted:
    mov     rdi, r13
    mov     esi, r12d
    call    u64_sort

    xor     r8d, r8d                ; weak count
    xor     r9d, r9d                ; max defense seen
    mov     ecx, r12d
    dec     ecx                     ; i = n - 1

.sweep:
    test    ecx, ecx
    js      .done
    mov     rax, qword [r13 + rcx*8]
    mov     edx, eax                ; 100000 - defense
    mov     r11d, 100000
    sub     r11d, edx               ; defense
    cmp     r11d, r9d
    jge     .update
    inc     r8d
.update:
    cmp     r11d, r9d
    jle     .next
    mov     r9d, r11d
.next:
    dec     ecx
    jmp     .sweep

.done:
    mov     eax, r8d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
