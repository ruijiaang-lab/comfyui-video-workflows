#!/bin/bash
# ComfyUI 启动器 - Mac Mini M4
cd ~/Documents/comfy/ComfyUI
source venv/bin/activate

# 检查是否已在运行（--noproxy '*' 绕过 zshrc 里的本地代理 7897，防止误判）
if curl -s --noproxy '*' http://127.0.0.1:8188/system_stats >/dev/null 2>&1; then
    echo "✅ ComfyUI 已在运行，正在打开浏览器..."
    open http://127.0.0.1:8188
    exit 0
fi

echo "🚀 正在启动 ComfyUI..."
echo "   设备: Apple M4 (MPS)"
echo "   地址: http://127.0.0.1:8188"
echo ""
python main.py --listen 127.0.0.1 --port 8188 &
COMFY_PID=$!

# 等待启动完成
echo "⏳ 等待服务就绪..."
for i in {1..30}; do
    if curl -s --noproxy '*' http://127.0.0.1:8188/system_stats >/dev/null 2>&1; then
        echo ""
        echo "✅ ComfyUI 已启动！"
        echo "🌐 正在打开浏览器..."
        open http://127.0.0.1:8188
        echo ""
        echo "按 Ctrl+C 关闭此窗口（ComfyUI 会继续运行）"
        echo "如需停止 ComfyUI: kill $COMFY_PID"
        wait $COMFY_PID
        exit 0
    fi
    printf "."
    sleep 1
done

echo ""
echo "❌ 启动超时，请检查日志"
exit 1
