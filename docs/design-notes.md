# README
leetcode-asm/
├── README.md
├── LICENSE
├── CMakeLists.txt
├── CMakePresets.json
│
├── include/
│   ├── algorithms.h
│   └── data_structures.h
│
├── problems/
│   ├── 0001-two-sum/
│   ├── 0007-reverse-integer/
│   ├── 0009-palindrome-number/
│   ├── 0020-valid-parentheses/
│   ├── 0053-maximum-subarray/
│   ├── 0070-climbing-stairs/
│   ├── 0136-single-number/
│   │   ├── README.md
│   │   ├── solution.c
│   │   ├── solution_x86_64.asm
│   │   ├── solution_aarch64.S
│   │   ├── solution_riscv64.S
│   │   ├── solution_inline.c
│   │   ├── solution_avx2.asm
│   │   ├── test.c
│   │   └── benchmark.c
│   ├── 0191-number-of-1-bits/
│   ├── 0206-reverse-linked-list/
│   ├── 0344-reverse-string/
│   └── 0704-binary-search/
│
├── common/
│   ├── array/
│   ├── linked_list/
│   ├── stack/
│   ├── queue/
│   ├── hash_map/
│   ├── heap/
│   ├── tree/
│   └── memory/
│
├── tests/
│   ├── unit/
│   ├── randomized/
│   └── differential/
│
├── benchmarks/
├── scripts/
├── docs/
│   ├── x86-64-isa.md
│   ├── aarch64-isa.md
│   ├── riscv64-isa.md
│   ├── calling-conventions.md
│   ├── memory-layout.md
│   └── performance-report.md
│
└── .github/
    └── workflows/
        └── ci.yml
可以用 ASM（汇编语言）实现 LeetCode 算法题，但 LeetCode 官方在线判题平台通常不支持直接提交 ASM 代码。

可以采用以下三种方式：
方式  可行性 说明
LeetCode 直接提交 ASM   不支持 没有独立的汇编语言选项
C/C++ 内联汇编  部分可行    取决于判题环境、编译器和 CPU 架构
本地 NASM + C/C++ 测试  推荐  可以实现完整的汇编算法题库
本地纯 ASM 可行  需要自行实现测试、内存管理和输入输出

对于系统编程、高性能计算、CPU 指令集学习，使用汇编刷算法题非常有价值，而且可以进一步研究同一算法在 C、ASM、SIMD 下的性能差异。

官方编译环境：LeetCode Programming Languages。目前 C 使用 GCC 14，C++ 使用 Clang 19，均开启 -O2 优化，但没有独立的 ASM 编译环境。
Help Center

一、哪些 LeetCode 算法题适合使用 ASM？
算法分类    代表题目    ASM 适合度 学习重点
位运算 136. Single Number  极高  XOR
位运算 191. Number of 1 Bits   极高  POPCNT
位运算 190. Reverse Bits   极高  SHL、SHR
数学  7. Reverse Integer  极高  IMUL、IDIV
数学  9. Palindrome Number    高   整数运算
数组  1. Two Sum  高   内存寻址
数组  26. Remove Duplicates   高   指针、循环
数组  53. Maximum Subarray    极高  CMP、CMOV
数组  283. Move Zeroes    极高  内存读写
二分查找    704. Binary Search  极高  分支跳转
字符串 344. Reverse String 极高  字节操作
字符串 125. Valid Palindrome   高   字符比较
链表  206. Reverse Linked List    高   指针操作
链表  21. Merge Two Sorted Lists  高   结构体寻址
栈   20. Valid Parentheses   高   栈结构
二叉树 104. Maximum Depth  中高  递归、函数栈帧
动态规划    70. Climbing Stairs 极高  寄存器分配
动态规划    198. House Robber   高   状态转移
排序  912. Sort an Array  高   比较、交换
哈希表 49. Group Anagrams  中   哈希表实现
图算法 200. Number of Islands  中   DFS、BFS
回溯  46. Permutations    中   递归、栈帧
数据结构设计  146. LRU Cache  较低  内存管理、复杂结构

理论上所有普通算法题都可以使用 ASM 实现，只是复杂数据结构需要更多基础设施代码。
二、实际案例：LeetCode 136. Single Number
题目地址：https://leetcode.com/problems/single-number/

数组中除了一个数字出现一次，其他数字均出现两次，找出只出现一次的数字。
1. C 语言实现
int singleNumber(int* nums, int numsSize)
{
    int result = 0;

    for (int i = 0; i < numsSize; i++) {
        result ^= nums[i];
    }

    return result;
}


2. LeetCode C + 内联汇编实现
选择 C 语言提交：
int singleNumber(int* nums, int numsSize)
{
    int result = 0;

    for (int i = 0; i < numsSize; i++) {
        __asm__ volatile (
            "xorl %1, %0"
            : "+r"(result)
            : "r"(nums[i])
            : "cc"
        );
    }

    return result;
}


这是 GCC 扩展内联汇编，采用 AT&T 语法。适用于 x86/x86-64 编译环境。

四、ASM 刷题的完整学习演进路线
1
基础指令
MOV、ADD、SUB、XOR、CMP、JMP


2
基础算法
数学、位运算、数组、字符串


3
内存与指针
链表、结构体、内存寻址


4
函数与栈帧
递归、ABI、参数传递、寄存器保护


5
复杂数据结构
HashMap、Heap、Tree、Graph


6
高级算法
动态规划、回溯、DFS、BFS


7
微架构优化
Cache、流水线、分支预测、循环展开


8
SIMD 向量化
SSE、AVX2、AVX-512、NEON


9
跨 CPU 架构
x86-64、ARM64、RISC-V、MIPS


10
工业级性能工程
Benchmark、Perf、PMU、差分测试

五、每道题的性能优化版本
建议不是简单地把 C 翻译成 ASM，而是针对适合优化的题目，实现多个版本。
版本  实现方式    研究目标
V1  C Reference 正确性基准
V2  C -O2   编译器优化
V3  C -O3   自动向量化
V4  Scalar ASM  手工寄存器分配
V5  Unrolled ASM    循环展开
V6  Branchless ASM  减少条件分支
V7  SSE2 / SSE4.2   128 位向量计算
V8  AVX2    256 位向量计算
V9  AVX-512 512 位向量计算
V10 ARM NEON / SVE  ARM 架构优化
V11 RISC-V RVV  RISC-V 向量计算

并统一记录以下性能指标：执行时间、CPU Cycles、IPC、Cache Miss、Branch Miss、吞吐量、机器码大小。

不是所有题目都适合 SIMD，也不是手写 ASM 一定比 GCC/LLVM 优化后的 C 代码快，需要通过实际 Benchmark 验证。
