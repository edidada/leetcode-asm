# FreeBSD 15.1 构建与运行记录

- 日期：2026-12-10
- 测试机：FreeBSD 15.1-RELEASE amd64（VM111，4 vCPU / 8 GiB）
- 工具链：cmake 3.31.12、clang 19.1.7、nasm 2.16.03
- 分支：`freebsd`（基于 `main`）

## 结论

1547 个测试目标全部构建成功，`ctest` **1545 通过 / 2 失败**（99%）。

## 构建记录

```sh
cmake -S . -B build-freebsd -DCMAKE_BUILD_TYPE=Release
cmake --build build-freebsd -j4
```

构建输出到 `4125_find_the_mirror_exception`，100% 完成。

## 运行记录

```text
99% tests passed, 2 tests failed out of 1547
```

失败用例：

### 0778. Swim in Rising Water

```text
FAIL problems/0778-swim-in-rising-water/test.c:21: expected 16, got 24
```

二分答案 + BFS 的实现返回了错误结果，属于算法逻辑问题。

### 0789. Escape The Ghosts

```text
FAIL problems/0789-escape-the-ghosts/test.c:19: expected 1, got 0
```

`solution.asm` 按 SysV AMD64 调用约定读取参数时，把第 4 个参数（`target`）从 `rdx` 读取；实际 `rdx` 是 `ghostsColSize`，`target` 在 `rcx`。参数寄存器用错，导致结果错误。

## 说明

- 其余 1545 个题目在 FreeBSD 15.1 + NASM 2.16.03 上通过。
- 这 2 个失败与操作系统无关，是源码/测试本身的缺陷；本轮未修改题目实现。