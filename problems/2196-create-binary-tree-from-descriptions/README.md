# 2196. Create Binary Tree From Descriptions

[LeetCode](https://leetcode.com/problems/create-binary-tree-from-descriptions/)

## 思路

节点值范围是 `1..100000`，所以直接用静态数组当节点池，按下标取节点，
无需哈希表：对每个 `[parent, child, isLeft]`，把 `child` 节点挂到 `parent`
的 `left` 或 `right` 上，同时标记两个值出现过、`child` 有父亲。最后扫描
所有出现过的值，没有父亲的那个就是根。

每次调用前用 `rep stosq/stosb` 清空节点池与标记数组，保证多次调用互不影响。

## 复杂度

- 时间：O(n + V)，V = 100000
- 空间：O(V) 静态内存

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
