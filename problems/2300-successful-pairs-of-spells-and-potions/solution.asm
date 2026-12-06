; LeetCode 2300. Successful Pairs of Spells and Potions
; int *successfulPairs(int *spells, int spellsSize, int *potions,
;                      int potionsSize, long long success, int *returnSize)
; 把药水排序后，对每个咒语二分查找第一个满足
;   spell * potion >= success
; 的药水下标 pos，那么成功配对数就是 potionsSize - pos。
; 乘积用 64 位，避免溢出。
;
; System V AMD64 ABI: rdi = spells, esi = spellsSize, rdx = potions,
;                     ecx = potionsSize, r8 = success, r9 = returnSize

default rel

section .bss
align 4
pairs_potions:
    resd 100000
align 4
pairs_result:
    resd 100000

section .text
global successfulPairs
successfulPairs:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi                    ; spells
    mov     r12d, esi                   ; spellsSize
    mov     r13d, ecx                   ; potionsSize
    mov     r14, r8                     ; success
    mov     r15, r9                     ; returnSize

    lea     rsi, [rel pairs_potions]
    xor     ecx, ecx
.copy:
    cmp     ecx, r13d
    jge     .sort
    mov     eax, dword [rdx + rcx*4]
    mov     dword [rsi + rcx*4], eax
    inc     ecx
    jmp     .copy

.sort:
    lea     rdi, [rel pairs_potions]
    mov     esi, r13d
    call    pairs_sort

    mov     dword [r15], r12d
    lea     rsi, [rel pairs_potions]
    lea     rdi, [rel pairs_result]
    xor     r8d, r8d                    ; i = 0

.spell_loop:
    cmp     r8d, r12d
    jge     .done

    movsxd  r10, dword [rbx + r8*4]     ; spell
    xor     eax, eax                    ; lo = 0
    mov     ecx, r13d                   ; hi = potionsSize
.bs_loop:
    cmp     eax, ecx
    jge     .bs_done
    lea     edx, [rax + rcx]
    shr     edx, 1                      ; mid
    movsxd  r11, dword [rsi + rdx*4]
    imul    r11, r10
    cmp     r11, r14
    jge     .go_left
    lea     eax, [rdx + 1]              ; lo = mid + 1
    jmp     .bs_loop
.go_left:
    mov     ecx, edx                    ; hi = mid
    jmp     .bs_loop

.bs_done:
    mov     edx, r13d
    sub     edx, eax                    ; count = m - lo
    mov     dword [rdi + r8*4], edx
    inc     r8d
    jmp     .spell_loop

.done:
    mov     rax, rdi
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

; pairs_sort(int *a, int n) —— 原地堆排序（升序）
pairs_sort:
    cmp     esi, 2
    jl      .ret
    push    rbx
    push    r12
    push    r13
    mov     rbx, rdi
    mov     r12d, esi

    mov     r13d, esi
    shr     r13d, 1
    dec     r13d
.build:
    mov     rdi, rbx
    mov     esi, r13d
    mov     edx, r12d
    call    pairs_sift
    dec     r13d
    jns     .build

    mov     r13d, r12d
    dec     r13d
.extract:
    mov     eax, dword [rbx]
    mov     ecx, dword [rbx + r13*4]
    mov     dword [rbx], ecx
    mov     dword [rbx + r13*4], eax
    mov     rdi, rbx
    xor     esi, esi
    mov     edx, r13d
    call    pairs_sift
    dec     r13d
    jnz     .extract

    pop     r13
    pop     r12
    pop     rbx
.ret:
    ret

; pairs_sift(int *a, int start, int end)，end 为开区间
pairs_sift:
    mov     eax, esi
    mov     r8d, dword [rdi + rax*4]
.loop:
    lea     ecx, [rax*2 + 1]
    cmp     ecx, edx
    jge     .place
    lea     r9d, [rcx + 1]
    cmp     r9d, edx
    jge     .no_right
    mov     r10d, dword [rdi + rcx*4]
    mov     r11d, dword [rdi + r9*4]
    cmp     r11d, r10d
    jle     .no_right
    mov     ecx, r9d
.no_right:
    mov     r9d, dword [rdi + rcx*4]
    cmp     r8d, r9d
    jge     .place
    mov     dword [rdi + rax*4], r9d
    mov     eax, ecx
    jmp     .loop
.place:
    mov     dword [rdi + rax*4], r8d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
