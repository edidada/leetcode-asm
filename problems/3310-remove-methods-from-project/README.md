# 3310. Remove Methods From Project

[LeetCode](https://leetcode.com/problems/remove-methods-from-project/)

## 思路

把调用关系看成有向图，从可疑方法 `k` 出发做 DFS/BFS，得到所有可疑方法集合。
若存在集合外的方法调用了集合内的方法，则无法安全移除任何方法，返回全部编号；
否则返回所有未被标记的方法（天然升序）。

邻接表用 `head/next/to` 三个数组实现，避免库函数。

## 复杂度

- 时间：O(n + m)，m 为调用边数
- 空间：O(n + m)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
