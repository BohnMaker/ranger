#!/bin/bash

# 确保 conda 初始化脚本被加载
eval "$(conda shell.bash hook)"  # 根据你的 shell 类型，可能需要使用 .bashrc 或 .zshrc 中的脚本

# 记录当前虚拟环境的路径
if [ -n "$CONDA_PREFIX" ]; then
    # 如果是 conda 环境，保存环境路径
    ENV_VAR="CONDA_PREFIX=$CONDA_PREFIX"
    # 激活当前环境
    conda activate "$CONDA_DEFAULT_ENV"
elif [ -n "$VIRTUAL_ENV" ]; then
    # 如果是 virtualenv 环境，保存环境路径
    ENV_VAR="VIRTUAL_ENV=$VIRTUAL_ENV"
    # 激活虚拟环境
    source "$VIRTUAL_ENV/bin/activate"
fi

# 启动新的 SHELL，并传递当前环境变量
if [ -n "$ENV_VAR" ]; then
    exec env $ENV_VAR $SHELL -i
else
    # 如果没有激活环境，则仅启动交互式 SHELL
    exec $SHELL -i
fi
