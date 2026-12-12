; LeetCode 4. Median of Two Sorted Arrays
; double findMedianSortedArrays(int *nums1, int nums1Size, int *nums2, int nums2Size)
;
; 双指针归并遍历，只走到中位位置就停：合并后总长 t 时分别取第 (t-1)/2 与 t/2
; 个元素（0 基）。两个值转 double 后取平均，用 xmm0 返回。
;
; System V AMD64 ABI: rdi = nums1, esi = m, rdx = nums2, ecx = n

default rel

section .rodata
md_two: dq 2.0

section .text

global findMedianSortedArrays
findMedianSortedArrays:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 32

    mov     r8, rdi                 ; nums1
    mov     r9, rdx                 ; nums2
    mov     [rsp], esi              ; m
    mov     [rsp + 4], ecx          ; n

    mov     eax, esi
    add     eax, ecx                ; t = m + n
    mov     edx, eax
    dec     edx
    shr     edx, 1                  ; k1 = (t-1)/2
    mov     [rsp + 8], edx
    mov     edx, eax
    shr     edx, 1                  ; k2 = t/2
    mov     [rsp + 12], edx

    xor     r10d, r10d              ; i
    xor     r11d, r11d              ; j
    xor     r12d, r12d              ; k
    xor     r13d, r13d              ; v1
    xor     r14d, r14d              ; v2
.loop:
    mov     eax, [rsp]              ; m
    cmp     r10d, eax
    jge     .take2
    mov     eax, [rsp + 4]          ; n
    cmp     r11d, eax
    jge     .take1
    movsxd  rax, r10d
    mov     eax, dword [r8 + rax*4]
    movsxd  rcx, r11d
    mov     ecx, dword [r9 + rcx*4]
    cmp     eax, ecx
    jle     .take1
    jmp     .take2
.take1:
    movsxd  rax, r10d
    mov     ebx, dword [r8 + rax*4]
    inc     r10d
    jmp     .got
.take2:
    movsxd  rax, r11d
    mov     ebx, dword [r9 + rax*4]
    inc     r11d
.got:
    cmp     r12d, [rsp + 8]
    jne     .skip1
    mov     r13d, ebx
.skip1:
    cmp     r12d, [rsp + 12]
    jne     .skip2
    mov     r14d, ebx
    jmp     .done
.skip2:
    inc     r12d
    jmp     .loop
.done:
    movsxd  rax, r13d
    movsxd  rdx, r14d
    add     rax, rdx
    cvtsi2sd xmm0, rax
    divsd   xmm0, qword [rel md_two]

    add     rsp, 32
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
