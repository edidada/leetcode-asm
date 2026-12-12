; LeetCode 23. Merge k Sorted Lists
; struct ListNode *mergeKLists(struct ListNode **lists, int listsSize)
;
; 两两归并（分治归并）：每轮把 lists[2i] 与 lists[2i+1] 合成一个，链表节点原地复用，
; 奇数个时把最后一个直接挪到一半位置，轮数 O(log k)。
;
; struct ListNode { int val; struct ListNode *next; } → val 偏移 0，next 偏移 8
;
; System V AMD64 ABI: rdi = lists, esi = listsSize

default rel

section .text

; merge2(rdi = a, rsi = b) → rax
merge2:
    xor     rax, rax                ; head
    xor     rdx, rdx                ; tail
.loop:
    test    rdi, rdi
    jz      .rest_b
    test    rsi, rsi
    jz      .rest_a
    mov     ecx, [rdi]
    cmp     ecx, [rsi]
    jg      .take_b
    mov     r8, rdi
    mov     rdi, [rdi + 8]
    jmp     .append
.take_b:
    mov     r8, rsi
    mov     rsi, [rsi + 8]
.append:
    test    rdx, rdx
    jnz     .has_tail
    mov     rax, r8
    mov     rdx, r8
    jmp     .loop
.has_tail:
    mov     [rdx + 8], r8
    mov     rdx, r8
    jmp     .loop

.rest_a:
    mov     r8, rdi
    jmp     .append_rest
.rest_b:
    mov     r8, rsi
.append_rest:
    test    rdx, rdx
    jnz     .rest_tail
    mov     rax, r8
    ret
.rest_tail:
    mov     [rdx + 8], r8
    ret

global mergeKLists
mergeKLists:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; lists
    mov     r14d, esi               ; count
    test    r14d, r14d
    jz      .ret_zero

.round:
    cmp     r14d, 1
    jle     .finish
    mov     ebx, r14d
    shr     ebx, 1                  ; half
    xor     r15d, r15d              ; i
.pairs:
    cmp     r15d, ebx
    jge     .pairs_done
    mov     eax, r15d
    add     eax, eax
    movsxd  rax, eax
    mov     rdi, [r12 + rax*8]
    mov     rsi, [r12 + rax*8 + 8]
    call    merge2
    movsxd  rcx, r15d
    mov     [r12 + rcx*8], rax
    inc     r15d
    jmp     .pairs
.pairs_done:
    test    r14d, 1
    jz      .next_count
    mov     eax, r14d
    dec     eax
    movsxd  rax, eax
    mov     rdx, [r12 + rax*8]
    movsxd  rcx, ebx
    mov     [r12 + rcx*8], rdx
.next_count:
    mov     eax, r14d
    inc     eax
    shr     eax, 1
    mov     r14d, eax
    jmp     .round

.finish:
    mov     rax, [r12]
    jmp     .done
.ret_zero:
    xor     eax, eax
.done:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
