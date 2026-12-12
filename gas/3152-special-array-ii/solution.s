# LeetCode 3152. Special Array II
# bool *isArraySpecial(int *nums, int numsSize, int **queries,
#                      int queriesSize, int *queriesColSize, int *returnSize)
# 前缀和记录相邻同奇偶（即不特殊）的位置数量。
# 子数组 [l, r] 特殊当且仅当前缀和之差为 0。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = queries,
#                     ecx = queriesSize, r8 = queriesColSize, r9 = returnSize

    .text
    .globl  isArraySpecial
    .type   isArraySpecial, @function
isArraySpecial:
    pushq   %rbx
    movl    %ecx, %ebx              # queriesSize
    leaq    sa_pref(%rip), %r10
    movl    $0, (%r10)
    movl    $1, %eax
.Lsa_pref:
    cmpl    %esi, %eax
    jge     .Lsa_pref_done
    movl    (%rdi,%rax,4), %r11d
    movl    -4(%rdi,%rax,4), %r8d
    xorl    %r11d, %r8d
    andl    $1, %r8d                # 奇偶性不同则为 1
    xorl    $1, %r8d                # 取反：同奇偶为 1
    movl    -4(%r10,%rax,4), %r11d
    addl    %r8d, %r11d
    movl    %r11d, (%r10,%rax,4)
    incl    %eax
    jmp     .Lsa_pref
.Lsa_pref_done:
    movl    %ebx, (%r9)             # *returnSize = queriesSize
    leaq    sa_res(%rip), %r11
    xorl    %eax, %eax
.Lsa_qloop:
    cmpl    %ebx, %eax
    jge     .Lsa_done
    movq    (%rdx,%rax,8), %r8
    movl    4(%r8), %esi            # r
    movl    (%r10,%rsi,4), %edi
    movl    (%r8), %ecx             # l
    cmpl    (%r10,%rcx,4), %edi
    jne     .Lsa_zero
    movb    $1, (%r11,%rax)
    jmp     .Lsa_next
.Lsa_zero:
    movb    $0, (%r11,%rax)
.Lsa_next:
    incl    %eax
    jmp     .Lsa_qloop
.Lsa_done:
    movq    %r11, %rax
    popq    %rbx
    ret
    .size   isArraySpecial, .-isArraySpecial

    .bss
    .align  4
sa_pref:
    .zero   400020
sa_res:
    .zero   100005

    .section .note.GNU-stack,"",@progbits