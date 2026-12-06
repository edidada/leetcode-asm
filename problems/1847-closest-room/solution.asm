; LeetCode 1847. Closest Room
; int *closestRoom(int **rooms, int roomsSize, int *roomsColSize,
;                  int **queries, int queriesSize, int *queriesColSize,
;                  int *returnSize)
; 房间按面积排序、查询按最小面积排序，离线处理：面积阈值下降时不断把
; 满足条件的房间 id 插入一个有序数组，再二分查找最接近 preferred 的 id。
; 返回静态数组。
;
; System V AMD64 ABI: rdi = rooms, esi = roomsSize, rdx = roomsColSize,
;                     rcx = queries, r8 = queriesSize, r9 = queriesColSize,
;                     [rsp+8] = returnSize

default rel

section .bss
align 8
room_keys:
    resq 100000
query_keys:
    resq 100000
align 4
room_ids:
    resd 100000
closest_ans:
    resd 100000

section .text
global closestRoom
closestRoom:
    mov     rax, [rsp + 8]
    mov     [rax], r8d
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 48
    mov     r12, rdi                ; rooms
    mov     r13d, esi               ; roomsSize
    mov     r14, rcx                ; queries
    mov     r15d, r8d               ; queriesSize

    lea     rax, [rel room_keys]
    mov     [rsp + 16], rax
    lea     rax, [rel query_keys]
    mov     [rsp + 24], rax

    ; room key = (size << 32) | id
    xor     ecx, ecx
.rb:
    cmp     ecx, r13d
    jge     .rb_done
    mov     rax, [r12 + rcx*8]
    mov     edx, [rax + 4]          ; size
    mov     r8d, [rax]              ; id
    mov     rax, rdx
    shl     rax, 32
    or      rax, r8
    mov     rdi, [rsp + 16]
    mov     [rdi + rcx*8], rax
    inc     ecx
    jmp     .rb
.rb_done:
    mov     rdi, [rsp + 16]
    mov     esi, r13d
    call    heap_sort_i64

    ; query key = (minSize << 32) | queryIndex
    xor     ecx, ecx
.qb:
    cmp     ecx, r15d
    jge     .qb_done
    mov     rax, [r14 + rcx*8]
    mov     edx, [rax + 4]          ; minSize
    mov     rax, rdx
    shl     rax, 32
    or      rax, rcx
    mov     rdi, [rsp + 24]
    mov     [rdi + rcx*8], rax
    inc     ecx
    jmp     .qb
.qb_done:
    mov     rdi, [rsp + 24]
    mov     esi, r15d
    call    heap_sort_i64

    lea     rbx, [rel room_ids]
    lea     rbp, [rel closest_ans]
    mov     dword [rsp + 12], 0     ; 有序 id 数组长度
    mov     eax, r13d
    dec     eax
    mov     [rsp + 32], eax         ; ri
    mov     eax, r15d
    dec     eax
    mov     [rsp + 36], eax         ; qi

.qloop:
    mov     ecx, [rsp + 36]
    test    ecx, ecx
    js      .done
    mov     rax, [rsp + 24]
    mov     rax, [rax + rcx*8]
    mov     rdx, rax
    shr     rdx, 32
    mov     [rsp + 8], edx          ; minSize
    and     eax, 0xffffffff         ; queryIndex
    mov     [rsp], eax
    mov     rdi, [r14 + rax*8]
    mov     eax, [rdi]
    mov     [rsp + 4], eax          ; preferred

.add:
    mov     ecx, [rsp + 32]
    test    ecx, ecx
    js      .search
    mov     rax, [rsp + 16]
    mov     rax, [rax + rcx*8]
    mov     rdx, rax
    shr     rdx, 32                 ; size
    cmp     edx, [rsp + 8]
    jl      .search
    and     eax, 0xffffffff         ; id
    mov     edx, eax
    mov     rdi, rbx
    mov     esi, [rsp + 12]
    call    insert_id
    mov     [rsp + 12], eax
    dec     dword [rsp + 32]
    jmp     .add

.search:
    mov     esi, [rsp + 12]         ; m
    xor     eax, eax                ; lo
    mov     ecx, esi                ; hi
    mov     edx, [rsp + 4]          ; preferred
.lb:
    cmp     eax, ecx
    jge     .pos
    lea     r8d, [rax + rcx]
    shr     r8d, 1
    cmp     dword [rbx + r8*4], edx
    jl      .lb_right
    mov     ecx, r8d
    jmp     .lb
.lb_right:
    lea     eax, [r8 + 1]
    jmp     .lb

.pos:
    mov     r8d, -1                 ; best
    cmp     eax, esi
    jge     .no_upper
    mov     r8d, [rbx + rax*4]
.no_upper:
    test    eax, eax
    jle     .store
    mov     r9d, [rbx + rax*4 - 4]  ; 小于 preferred 的最大 id
    cmp     r8d, -1
    je      .take_lower
    mov     r10d, edx
    sub     r10d, r9d               ; preferred - lower
    mov     r11d, r8d
    sub     r11d, edx               ; upper - preferred
    cmp     r10d, r11d
    jle     .take_lower             ; 距离相等时取较小 id
    jmp     .store
.take_lower:
    mov     r8d, r9d

.store:
    mov     ecx, [rsp]
    mov     [rbp + rcx*4], r8d
    dec     dword [rsp + 36]
    jmp     .qloop

.done:
    mov     rax, rbp
    add     rsp, 48
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; int insert_id(int *ids, int m, int id)  返回插入后的长度
insert_id:
    xor     eax, eax                ; lo
    mov     ecx, esi                ; hi
.lb:
    cmp     eax, ecx
    jge     .pos
    lea     r8d, [rax + rcx]
    shr     r8d, 1
    cmp     dword [rdi + r8*4], edx
    jl      .right
    mov     ecx, r8d
    jmp     .lb
.right:
    lea     eax, [r8 + 1]
    jmp     .lb
.pos:
    mov     ecx, esi
.shift:
    cmp     ecx, eax
    jle     .store
    mov     r8d, [rdi + rcx*4 - 4]
    mov     [rdi + rcx*4], r8d
    dec     ecx
    jmp     .shift
.store:
    mov     [rdi + rax*4], edx
    inc     esi
    mov     eax, esi
    ret

; void heap_sort_i64(long *a, int n)
heap_sort_i64:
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
    call    sift_down_i64
    dec     r13d
    jns     .build
    mov     r13d, r12d
    dec     r13d
.extract:
    mov     rax, [rbx]
    mov     rcx, [rbx + r13*8]
    mov     [rbx], rcx
    mov     [rbx + r13*8], rax
    mov     rdi, rbx
    xor     esi, esi
    mov     edx, r13d
    call    sift_down_i64
    dec     r13d
    jnz     .extract
    pop     r13
    pop     r12
    pop     rbx
.ret:
    ret

; void sift_down_i64(long *a, int start, int end)
sift_down_i64:
    mov     eax, esi
    mov     r8, [rdi + rax*8]
.loop:
    lea     ecx, [rax*2 + 1]
    cmp     ecx, edx
    jge     .place
    lea     r9d, [rcx + 1]
    cmp     r9d, edx
    jge     .no_right
    mov     r10, [rdi + rcx*8]
    mov     r11, [rdi + r9*8]
    cmp     r11, r10
    jle     .no_right
    mov     ecx, r9d
.no_right:
    mov     r9, [rdi + rcx*8]
    cmp     r8, r9
    jge     .place
    mov     [rdi + rax*8], r9
    mov     eax, ecx
    jmp     .loop
.place:
    mov     [rdi + rax*8], r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
