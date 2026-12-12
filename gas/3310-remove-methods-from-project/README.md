# 3310. Remove Methods From Project（GAS 版）

[LeetCode](https://leetcode.com/problems/remove-methods-from-project/)

## 思路

把调用关系看成有向图，从可疑方法 `k` 出发做 DFS/BFS，得到所有可疑方法集合。
若存在集合外的方法调用了集合内的方法，则无法安全移除任何方法，返回全部编号；
否则返回所有未被标记的方法（天然升序）。

邻接表用 `head/next/to` 三个数组实现，避免库函数。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + m)，m 为调用边数
- 空间：O(n + m)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
