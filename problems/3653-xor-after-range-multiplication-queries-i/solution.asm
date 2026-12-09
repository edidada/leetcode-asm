; LeetCode 3653. XOR After Range Multiplication Queries I
; int xorAfterQueries(int *nums, int numsSize, int **queries, int queriesSize, int *queriesColSize)
; 数据规模只有 1e3，按题意逐条查询暴力跳步更新，最后整体异或。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = queries, ecx = queriesSize, r8 = queriesColSize

default rel

section .text
global xorAfterQueries
xorAfterQueries:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; nums
    mov     r13d, esi               ; n
    mov     r14, rdx                ; queries
    mov     r15d, ecx               ; q
    xor     ebx, ebx

.qloop:
    cmp     ebx, r15d
    jge     .xorall
    mov     rsi, [r14 + rbx*8]
    mov     r8d, dword [rsi]        ; l
    mov     r9d, dword [rsi + 4]    ; r
    mov     r10d, dword [rsi + 8]   ; k
    mov     r11d, dword [rsi + 12]  ; v

.idx:
    cmp     r8d, r9d
    jg      .qnext
    movsxd  rdi, r8d
    movsxd  rax, dword [r12 + rdi*4]
    movsxd  rcx, r11d
    imul    rax, rcx
    xor     edx, edx
    mov     rcx, 1000000007
    div     rcx
    mov     dword [r12 + rdi*4], edx
    add     r8d, r10d
    jmp     .idx

.qnext:
    inc     ebx
    jmp     .qloop

.xorall:
    xor     eax, eax
    xor     ecx, ecx
.xl:
    cmp     ecx, r13d
    jge     .done
    movsxd  rdx, ecx
    xor     eax, dword [r12 + rdx*4]
    inc     ecx
    jmp     .xl

.done:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
