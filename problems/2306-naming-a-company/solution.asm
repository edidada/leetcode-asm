; LeetCode 2306. Naming a Company
; long long distinctNames(char **ideas, int ideasSize)
; 按首字母分组，并对每组内的后缀排序去重。交换两个不同首字母时，合法方案数为
; (uniq[a] - common) * (uniq[b] - common)。
;
; System V AMD64 ABI: rdi = ideas, esi = ideasSize

default rel

section .bss
align 8
dn_arr: resq 50005
align 4
dn_start: resd 26
dn_end: resd 26
dn_uniq: resd 26

section .text
; 比较两个完整字符串，返回 -1/0/1
cmp_full:
    mov     r8, rdi
    mov     r9, rsi
.loop:
    movzx   eax, byte [r8]
    movzx   edx, byte [r9]
    cmp     eax, edx
    jl      .less
    jg      .greater
    test    eax, eax
    jz      .equal
    inc     r8
    inc     r9
    jmp     .loop
.less:
    mov     eax, -1
    ret
.greater:
    mov     eax, 1
    ret
.equal:
    xor     eax, eax
    ret

; 比较两个字符串去掉首字母后的后缀，返回 -1/0/1
cmp_suffix:
    lea     r8, [rdi + 1]
    lea     r9, [rsi + 1]
.loop:
    movzx   eax, byte [r8]
    movzx   edx, byte [r9]
    cmp     eax, edx
    jl      .less
    jg      .greater
    test    eax, eax
    jz      .equal
    inc     r8
    inc     r9
    jmp     .loop
.less:
    mov     eax, -1
    ret
.greater:
    mov     eax, 1
    ret
.equal:
    xor     eax, eax
    ret

; 快速排序指针数组：rdi = 数组, esi = lo, edx = hi
sort_ideas:
    cmp     esi, edx
    jge     .ret
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi
    mov     r14d, edx

    mov     eax, r13d
    add     eax, r14d
    shr     eax, 1
    mov     rcx, qword [r12 + rax*8]
    mov     rdx, qword [r12 + r14*8]
    mov     qword [r12 + rax*8], rdx
    mov     qword [r12 + r14*8], rcx
    mov     r15, qword [r12 + r14*8] ; pivot

    lea     ebx, [r13 - 1]
    mov     ebp, r13d
.part:
    cmp     ebp, r14d
    jge     .part_done
    mov     rdi, qword [r12 + rbp*8]
    mov     rsi, r15
    call    cmp_full
    test    eax, eax
    jge     .part_next
    inc     ebx
    mov     rcx, qword [r12 + rbx*8]
    mov     rdx, qword [r12 + rbp*8]
    mov     qword [r12 + rbx*8], rdx
    mov     qword [r12 + rbp*8], rcx
.part_next:
    inc     ebp
    jmp     .part
.part_done:
    inc     ebx
    mov     rcx, qword [r12 + rbx*8]
    mov     rdx, qword [r12 + r14*8]
    mov     qword [r12 + rbx*8], rdx
    mov     qword [r12 + r14*8], rcx

    mov     rdi, r12
    mov     esi, r13d
    lea     edx, [rbx - 1]
    call    sort_ideas
    mov     rdi, r12
    lea     esi, [rbx + 1]
    mov     edx, r14d
    call    sort_ideas

    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
.ret:
    ret

; 统计两个已排序组中相同后缀的个数，重复后缀只算一次
; rdi = 数组, esi = aStart, edx = aEnd, ecx = bStart, r8d = bEnd
count_common:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi
    mov     r14d, edx
    mov     r15d, ecx
    mov     ebp, r8d
    xor     ebx, ebx

.loop:
    cmp     r13d, r14d
    jge     .done
    cmp     r15d, ebp
    jge     .done
    mov     rdi, qword [r12 + r13*8]
    mov     rsi, qword [r12 + r15*8]
    call    cmp_suffix
    test    eax, eax
    jl      .adv_a
    jg      .adv_b

    inc     ebx                     ; 相同后缀
    mov     rdi, qword [r12 + r13*8]
.skip_a:
    inc     r13d
    cmp     r13d, r14d
    jge     .skip_b_start
    mov     rsi, qword [r12 + r13*8]
    call    cmp_suffix
    test    eax, eax
    jz      .skip_a
.skip_b_start:
    mov     rdi, qword [r12 + r15*8]
.skip_b:
    inc     r15d
    cmp     r15d, ebp
    jge     .loop
    mov     rsi, qword [r12 + r15*8]
    call    cmp_suffix
    test    eax, eax
    jz      .skip_b
    jmp     .loop

.adv_a:
    inc     r13d
    jmp     .loop
.adv_b:
    inc     r15d
    jmp     .loop
.done:
    mov     eax, ebx
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

global distinctNames
distinctNames:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi

    lea     rdi, [rel dn_arr]
    xor     ecx, ecx
.copy:
    cmp     ecx, r13d
    jge     .sorted
    mov     rax, qword [r12 + rcx*8]
    mov     qword [rdi + rcx*8], rax
    inc     ecx
    jmp     .copy
.sorted:
    lea     rdi, [rel dn_arr]
    xor     esi, esi
    lea     edx, [r13 - 1]
    call    sort_ideas

    lea     r12, [rel dn_arr]
    xor     r14d, r14d              ; idx
    xor     r15d, r15d              ; letter
.letter_loop:
    cmp     r15d, 26
    jge     .letters_done
    lea     rax, [rel dn_start]
    mov     dword [rax + r15*4], r14d
.advance:
    cmp     r14d, r13d
    jge     .end_group
    mov     rax, qword [r12 + r14*8]
    movzx   ecx, byte [rax]
    lea     edx, [r15 + 97]
    cmp     ecx, edx
    jne     .end_group
    inc     r14d
    jmp     .advance
.end_group:
    lea     rax, [rel dn_end]
    mov     dword [rax + r15*4], r14d

    ; 统计该组内不同后缀数量
    lea     rax, [rel dn_start]
    mov     ebp, dword [rax + r15*4]
    xor     ebx, ebx
    xor     r11d, r11d
.uniq_loop:
    cmp     ebp, r14d
    jge     .uniq_done
    test    ebx, ebx
    jz      .new_unique
    mov     rdi, qword [r12 + rbp*8]
    mov     rsi, r11
    call    cmp_suffix
    test    eax, eax
    jz      .uniq_next
.new_unique:
    inc     ebx
    mov     r11, qword [r12 + rbp*8]
.uniq_next:
    inc     ebp
    jmp     .uniq_loop
.uniq_done:
    lea     rax, [rel dn_uniq]
    mov     dword [rax + r15*4], ebx
    inc     r15d
    jmp     .letter_loop

.letters_done:
    xor     r14d, r14d              ; i
    xor     ebx, ebx                ; answer
.outer:
    cmp     r14d, 26
    jge     .done
    lea     r15d, [r14 + 1]
.inner:
    cmp     r15d, 26
    jge     .next_i
    lea     rax, [rel dn_uniq]
    mov     ecx, dword [rax + r14*4]
    test    ecx, ecx
    jz      .next_j
    mov     edx, dword [rax + r15*4]
    test    edx, edx
    jz      .next_j

    lea     rdi, [rel dn_arr]
    lea     rax, [rel dn_start]
    mov     esi, dword [rax + r14*4]
    lea     rax, [rel dn_end]
    mov     edx, dword [rax + r14*4]
    lea     rax, [rel dn_start]
    mov     ecx, dword [rax + r15*4]
    lea     rax, [rel dn_end]
    mov     r8d, dword [rax + r15*4]
    call    count_common

    lea     r10, [rel dn_uniq]
    mov     ecx, dword [r10 + r14*4]
    sub     ecx, eax
    mov     edx, dword [r10 + r15*4]
    sub     edx, eax
    movsxd  rcx, ecx
    movsxd  rdx, edx
    imul    rcx, rdx
    add     rcx, rcx                ; 两个方向的公司名都算不同
    add     rbx, rcx

.next_j:
    inc     r15d
    jmp     .inner
.next_i:
    inc     r14d
    jmp     .outer

.done:
    mov     rax, rbx
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
