# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3273. Minimum Amount of Damage Dealt to Bob
    # long long minDamage(int power, int *damage, int damageSize,
    #                     int *health, int healthSize)
    # 每个敌人需要 ceil(health/power) 次攻击。按 t/d（攻击次数 / 每秒伤害）
    # 升序击杀最优。用最大堆 heapsort 排序后模拟累计伤害。
    #
    # System V AMD64 ABI: edi = power, rsi = damage, edx = damageSize,
    #                     rcx = health, r8d = healthSize, 返回值 rax
    .bss
    .balign 16
pz_t:
    .zero 100000 * 4
pz_d:
    .zero 100000 * 4
    .text
    .globl minDamage
    # eax = 1 当且仅当 t[i]*d[j] > t[j]*d[i]（i 的比例更大）
greater:
    leaq pz_t(%rip), %r8
    leaq pz_d(%rip), %r9
    movslq %edi, %r10
    movslq %esi, %r11
    movslq (%r8,%r10,4), %rcx
    movslq (%r9,%r10,4), %rdx
    movslq (%r8,%r11,4), %rsi
    movslq (%r9,%r11,4), %rdi
    imulq %rdi, %rcx
    imulq %rdx, %rsi
    xorl %eax, %eax
    cmpq %rsi, %rcx
    setg %al
    ret
    # 大顶堆下滤：edi = root, esi = end
sift_pz:
    pushq %rbx
    pushq %r12
    pushq %r13
    movl %edi, %r12d
    movl %esi, %r13d
.Lsift_pzloop:
    leal 1(%r12,%r12,1), %ebx
    cmpl %r13d, %ebx
    jg .Lsift_pzdone
    leal 1(%rbx), %eax
    cmpl %r13d, %eax
    jg .Lsift_pzhave
    movl %eax, %edi
    movl %ebx, %esi
    call greater
    testl %eax, %eax
    jz .Lsift_pzhave
    incl %ebx
.Lsift_pzhave:
    movl %ebx, %edi
    movl %r12d, %esi
    call greater
    testl %eax, %eax
    jz .Lsift_pzdone
    leaq pz_t(%rip), %r8
    leaq pz_d(%rip), %r9
    movslq %r12d, %rdi
    movslq %ebx, %rsi
    movl (%r8,%rdi,4), %eax
    movl (%r8,%rsi,4), %ecx
    movl %ecx, (%r8,%rdi,4)
    movl %eax, (%r8,%rsi,4)
    movl (%r9,%rdi,4), %eax
    movl (%r9,%rsi,4), %ecx
    movl %ecx, (%r9,%rdi,4)
    movl %eax, (%r9,%rsi,4)
    movl %ebx, %r12d
    jmp .Lsift_pzloop
.Lsift_pzdone:
    popq %r13
    popq %r12
    popq %rbx
    ret
minDamage:
    pushq %rbp
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movl %edx, %r12d  # n
    leaq pz_t(%rip), %r9
    leaq pz_d(%rip), %r10
    xorl %r11d, %r11d
.LminDamagefill:
    cmpl %r12d, %r11d
    jge .LminDamagefilled
    movl (%rcx,%r11,4), %eax
    addl %edi, %eax
    decl %eax
    xorl %edx, %edx
    divl %edi  # t = ceil(health / power)
    movl %eax, (%r9,%r11,4)
    movl (%rsi,%r11,4), %eax
    movl %eax, (%r10,%r11,4)
    incl %r11d
    jmp .LminDamagefill
.LminDamagefilled:
    xorq %r14, %r14  # 总伤害
    xorl %ecx, %ecx
.LminDamagesumd:
    cmpl %r12d, %ecx
    jge .LminDamagesorted_sum
    movslq (%r10,%rcx,4), %rax
    addq %rax, %r14
    incl %ecx
    jmp .LminDamagesumd
.LminDamagesorted_sum:
    # heapsort：按 t/d 升序
    movl %r12d, %r13d
    subl $2, %r13d
    sarl $1, %r13d
.LminDamagebuild:
    testl %r13d, %r13d
    js .LminDamagebd
    movl %r13d, %edi
    leal -1(%r12), %esi
    call sift_pz
    decl %r13d
    jmp .LminDamagebuild
.LminDamagebd:
    movl %r12d, %r13d
    decl %r13d
.LminDamageext:
    testl %r13d, %r13d
    jle .LminDamagesorted
    leaq pz_t(%rip), %r8
    leaq pz_d(%rip), %r9
    movslq %r13d, %rax
    movl (%r8), %ecx
    movl (%r8,%rax,4), %edx
    movl %edx, (%r8)
    movl %ecx, (%r8,%rax,4)
    movl (%r9), %ecx
    movl (%r9,%rax,4), %edx
    movl %edx, (%r9)
    movl %ecx, (%r9,%rax,4)
    decl %r13d
    xorl %edi, %edi
    movl %r13d, %esi
    call sift_pz
    jmp .LminDamageext
.LminDamagesorted:
    xorq %r15, %r15  # 答案
    xorl %ecx, %ecx
    leaq pz_t(%rip), %r8
    leaq pz_d(%rip), %r9
.LminDamagesim:
    cmpl %r12d, %ecx
    jge .LminDamagesim_done
    movslq (%r8,%rcx,4), %rax
    imulq %r14, %rax
    addq %rax, %r15
    movslq (%r9,%rcx,4), %rdx
    subq %rdx, %r14
    incl %ecx
    jmp .LminDamagesim
.LminDamagesim_done:
    movq %r15, %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
    .section .note.GNU-stack,"",@progbits

