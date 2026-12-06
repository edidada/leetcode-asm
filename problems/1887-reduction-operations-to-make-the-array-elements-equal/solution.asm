; LeetCode 1887. Reduction Operations to Make the Array Elements Equal
; int reductionOperations(int *nums, int numsSize)
; 升序排序后，每个元素需要经过它下面所有不同的取值层级才能变成最小值。
; 扫描相邻元素，每出现一个新的不同值，层级数加一；把当前层级累加到答案。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text

; heapsort: rdi = int 数组, esi = 长度
hs_sort:
    cmp     esi, 1
    jle     .ret
    mov     r8d, esi
    sar     r8d, 1
    dec     r8d
.build:
    test    r8d, r8d
    js      .built
    mov     r9d, r8d
    mov     r10d, esi
    call    .sift
    dec     r8d
    jmp     .build
.built:
    mov     r8d, esi
    dec     r8d
.extract:
    test    r8d, r8d
    jle     .ret
    mov     eax, dword [rdi]
    mov     ecx, dword [rdi + r8*4]
    mov     dword [rdi], ecx
    mov     dword [rdi + r8*4], eax
    xor     r9d, r9d
    mov     r10d, r8d
    call    .sift
    dec     r8d
    jmp     .extract
.ret:
    ret

; 下沉：r9d = 根, r10d = 元素个数
.sift:
    lea     eax, [r9 + r9 + 1]
.sift_loop:
    cmp     eax, r10d
    jge     .sift_done
    lea     ecx, [rax + 1]
    cmp     ecx, r10d
    jge     .no_right
    mov     edx, dword [rdi + rax*4]
    cmp     edx, dword [rdi + rcx*4]
    jge     .no_right
    mov     eax, ecx
.no_right:
    mov     edx, dword [rdi + r9*4]
    cmp     edx, dword [rdi + rax*4]
    jge     .sift_done
    mov     r11d, dword [rdi + rax*4]
    mov     dword [rdi + r9*4], r11d
    mov     dword [rdi + rax*4], edx
    mov     r9d, eax
    lea     eax, [r9 + r9 + 1]
    jmp     .sift_loop
.sift_done:
    ret

global reductionOperations
reductionOperations:
    push    r12
    push    r13

    mov     r12, rdi
    mov     r13d, esi
    mov     rdi, r12
    mov     esi, r13d
    call    hs_sort

    xor     eax, eax                ; 操作总数
    xor     ecx, ecx                ; 当前层级
    mov     edx, 1                  ; i
.loop:
    cmp     edx, r13d
    jge     .done
    mov     r8d, dword [r12 + rdx*4 - 4]
    cmp     r8d, dword [r12 + rdx*4]
    je      .same
    inc     ecx
.same:
    add     eax, ecx
    inc     edx
    jmp     .loop

.done:
    pop     r13
    pop     r12
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
