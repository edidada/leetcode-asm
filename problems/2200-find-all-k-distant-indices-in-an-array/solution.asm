; LeetCode 2200. Find All K-Distant Indices in an Array
; int *findKDistantIndices(int *nums, int numsSize, int key, int k,
;                          int *returnSize)
; 先记录所有等于 key 的下标，再对每个下标 i 用双指针找到最近的 key 位置，
; 若它落在 [i-k, i+k] 内，则 i 是 k-distant 下标。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = key, ecx = k,
;                     r8 = returnSize

default rel

section .bss
align 4
kd_keypos: resd 100000
kd_out:    resd 100000

section .text
global findKDistantIndices
findKDistantIndices:
    push    rbx
    push    r12

    mov     r10, r8                 ; returnSize
    mov     r11d, ecx               ; k
    lea     r9, [rel kd_keypos]
    lea     r12, [rel kd_out]

    xor     eax, eax                ; m = 0
    xor     r8d, r8d                ; i = 0
.scan:
    cmp     r8d, esi
    jge     .scanned
    cmp     dword [rdi + r8*4], edx
    jne     .scan_next
    mov     dword [r9 + rax*4], r8d
    inc     eax
.scan_next:
    inc     r8d
    jmp     .scan

.scanned:
    xor     ecx, ecx                ; j
    xor     r8d, r8d                ; 输出个数
    xor     ebx, ebx                ; i
.emit:
    cmp     ebx, esi
    jge     .done
.wj:
    cmp     ecx, eax
    jge     .wj_done
    mov     edx, dword [r9 + rcx*4] ; 最近 key 的位置
    mov     edi, ebx
    sub     edi, r11d               ; i - k
    cmp     edx, edi
    jge     .wj_done
    inc     ecx
    jmp     .wj
.wj_done:
    cmp     ecx, eax
    jge     .next_i
    mov     edx, dword [r9 + rcx*4]
    mov     edi, ebx
    add     edi, r11d               ; i + k
    cmp     edx, edi
    jg      .next_i
    mov     dword [r12 + r8*4], ebx
    inc     r8d
.next_i:
    inc     ebx
    jmp     .emit

.done:
    mov     dword [r10], r8d
    mov     rax, r12
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
