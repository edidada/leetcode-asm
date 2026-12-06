; LeetCode 1962. Remove Stones to Minimize the Total
; int minStoneSum(int *piles, int pilesSize, int k)
; 每次应操作当前最大的石堆。用大顶堆模拟：取出堆顶，移除 floor(x/2)
; 后放回，重复 k 次，剩余总和即答案。
;
; System V AMD64 ABI: rdi = piles, esi = pilesSize, edx = k, 返回值 eax

default rel

section .bss
stone_heap: resd 20000

section .text
global minStoneSum
minStoneSum:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    lea     rbx, [stone_heap]
    mov     r12d, esi               ; n
    mov     r13d, edx               ; k
    xor     r14, r14                ; 总和

    xor     ecx, ecx
.copy:
    cmp     ecx, r12d
    jge     .build_setup
    movsxd  rax, dword [rdi + rcx*4]
    add     r14, rax
    mov     dword [rbx + rcx*4], eax
    inc     ecx
    jmp     .copy

.build_setup:
    mov     r15d, r12d
    shr     r15d, 1
    dec     r15d
.build:
    cmp     r15d, 0
    jl      .ops
    mov     rdi, rbx
    mov     esi, r15d
    mov     edx, r12d
    call    sift_down
    dec     r15d
    jmp     .build

.ops:
    test    r13d, r13d
    jle     .done
    mov     eax, dword [rbx]        ; 最大值
    mov     ecx, eax
    shr     ecx, 1                  ; 移除 floor(x/2)
    sub     eax, ecx
    sub     r14d, ecx
    mov     dword [rbx], eax
    mov     rdi, rbx
    xor     esi, esi
    mov     edx, r12d
    call    sift_down
    dec     r13d
    jmp     .ops

.done:
    mov     eax, r14d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

; void sift_down(int *a, int start, int end)
; 大顶堆，end 为开区间；rdi = a, esi = start, edx = end
sift_down:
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
