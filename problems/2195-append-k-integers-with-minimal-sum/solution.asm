; LeetCode 2195. Append K Integers With Minimal Sum
; long long minimalKSum(int *nums, int numsSize, int k)
; 把数组复制一份排序，顺序扫描：每遇到一个已有的数，就在它之前把缺失的
; 正整数尽量补够；若补完 k 个就结束，否则跳过这个数继续；直到补满 k 个。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, 返回值 rax

default rel

section .bss
align 4
mks_copy: resd 100000

section .text
global minimalKSum
minimalKSum:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    lea     rbx, [rel mks_copy]
    mov     r12d, esi               ; n
    mov     ebp, edx                ; remaining = k

    ; 复制输入，避免修改调用者的数组
    xor     ecx, ecx
.copy:
    cmp     ecx, r12d
    jge     .copied
    mov     eax, dword [rdi + rcx*4]
    mov     dword [rbx + rcx*4], eax
    inc     ecx
    jmp     .copy

.copied:
    mov     rdi, rbx
    mov     esi, r12d
    call    hsort

    mov     r14, 1                  ; cur = 1
    xor     r15d, r15d              ; sum = 0
    xor     r13d, r13d              ; i = 0

.walk:
    test    ebp, ebp
    jz      .finish
    cmp     r13d, r12d
    jge     .tail

    movsxd  rax, dword [rbx + r13*4]
    inc     r13d
    cmp     rax, r14
    jl      .walk                   ; 小于 cur：已被覆盖

    mov     rcx, rax
    sub     rcx, r14                ; gap = v - cur
    movsxd  rdx, ebp
    cmp     rcx, rdx
    jle     .take_ready
    mov     rcx, rdx                ; take = min(gap, remaining)

.take_ready:
    lea     rdx, [r14 + r14]
    add     rdx, rcx
    dec     rdx
    imul    rdx, rcx
    shr     rdx, 1                  ; take * (2*cur + take - 1) / 2
    add     r15, rdx
    add     r14, rcx
    sub     ebp, ecx
    test    ebp, ebp
    jz      .finish
    cmp     r14, rax
    jne     .walk
    inc     r14                     ; 跳过这个已存在的数
    jmp     .walk

.tail:
    movsxd  rcx, ebp
    lea     rdx, [r14 + r14]
    add     rdx, rcx
    dec     rdx
    imul    rdx, rcx
    shr     rdx, 1
    add     r15, rdx

.finish:
    mov     rax, r15
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; void hsort(int *a, int n)：原地堆排序（升序）
hsort:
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
    call    sift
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
    call    sift
    dec     r13d
    jnz     .extract

    pop     r13
    pop     r12
    pop     rbx
.ret:
    ret

; void sift(int *a, int start, int end)：大顶堆下沉，end 为开区间
sift:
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
    cmp     dword [rdi + r9*4], r10d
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
