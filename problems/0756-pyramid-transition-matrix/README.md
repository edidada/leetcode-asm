# 756. Pyramid Transition Matrix

[LeetCode](https://leetcode.com/problems/pyramid-transition-matrix/)

## 思路

把 `(a,b) -> c` 的规则塞进 26×26 的 32 位掩码表。自底向上逐层构造：每层用一个 DFS 生成所有合法的新行，铺满一层就递归进入上一层，直到只剩一个块。

## 复杂度

- 时间：指数级（但字符串长度 ≤ 6，实际很小）
- 空间：O(字母对表 + 层数 × 长度)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。