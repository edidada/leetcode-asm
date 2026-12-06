; LeetCode 2208. Minimum Operations to Halve Array Sum
; int halveArray(int *nums, int numsSize)
; 每次把最大的数减半。为了完全避免浮点，所有数都放大 2^32 倍存成 64 位，
; 总和用 128 位（rdx:rax 形式的高/低两半）维护，目标为原始总和的一半。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .bss
align 8
ha_heap: resq 100001

section .text
global halveArray
halveArray:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 24

    lea     rbx, [rel ha_heap]
    mov     r12d, esi               ; n

    ; 求原始总和 S
    xor     eax, eax
    xor     ecx, ecx
.sum:
    cmp     ecx, r12d
    jge     .sum_done
    movsxd  rdx, dword [rdi + rcx*4]
    add     rax, rdx
    inc     ecx
    jmp     .sum

.sum_done:
    ; total = S << 32：r14 = 低 64 位，r15 = 高 64 位
    mov     r14, rax
    shl     r14, 32
    mov     r15, rax
    shr     r15, 32
    ; target = S << 31：rbp = 低 64 位，[rsp] = 高 64 位
    mov     rbp, rax
    shl     rbp, 31
    mov     rdx, rax
    shr     rdx, 33
    mov     qword [rsp], rdx

    ; 复制并按 2^32 缩放
    xor     ecx, ecx
.copy:
    cmp     ecx, r12d
    jge     .copied
    movsxd  rax, dword [rdi + rcx*4]
    shl     rax, 32
    mov     qword [rbx + rcx*8], rax
    inc     ecx
    jmp     .copy

.copied:
    ; 建大顶堆
    mov     r13d, r12d
    shr     r13d, 1
    dec     r13d
.build:
    test    r13d, r13d
    js      .built
    mov     rdi, rbx
    mov     esi, r13d
    mov     edx, r12d
    call    max_sift
    dec     r13d
    jmp     .build

.built:
    xor     r13d, r13d              ; 操作次数
.loop:
    ; total <= target ?
    cmp     r15, qword [rsp]
    jb      .done
    ja      .step
    cmp     r14, rbp
    jbe     .done

.step:
    mov     rax, qword [rbx]
    shr     rax, 1                  ; 减半
    sub     r14, rax
    sbb     r15, 0
    mov     qword [rbx], rax
    mov     rdi, rbx
    xor     esi, esi
    mov     edx, r12d
    call    max_sift
    inc     r13d
    jmp     .loop

.done:
    mov     eax, r13d
    add     rsp, 24
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; void max_sift(qword *a, int start, int end)：64 位大顶堆下沉，end 开区间
max_sift:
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
    cmp     qword [rdi + r9*8], r10
    jbe     .no_right
    mov     ecx, r9d
.no_right:
    mov     r9, qword [rdi + rcx*8]
    cmp     r8, r9
    jae     .place
    mov     qword [rdi + rax*8], r9
    mov     eax, ecx
    jmp     .loop
.place:
    mov     qword [rdi + rax*8], r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
