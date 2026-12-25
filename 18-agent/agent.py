"""18｜最小的「資安 agent」：模型決定要呼叫哪個工具，程式負責執行。

模型位址從環境變數來，換模型不用改程式：
    LLM_BASE_URL  例如 http://老師的IP:11434（Ollama）或任何 OpenAI 相容端點
    LLM_MODEL     例如 qwen2.5:3b
    ALLOW_HOSTS   工具允許連的主機（逗號分隔）；不在清單裡的一律拒絕——不要相信模型會守規矩
"""
import json
import os
import socket
import sys
import urllib.parse
import urllib.request

BASE = os.environ.get("LLM_BASE_URL", "http://localhost:11434")
MODEL = os.environ.get("LLM_MODEL", "qwen2.5:3b")
ALLOW = {h.strip() for h in os.environ.get("ALLOW_HOSTS", "playground").split(",")}
TOOLS = [{"type": "function", "function": {
    "name": "http_get", "description": "對網址送 HTTP GET，回傳狀態碼與前 300 字",
    "parameters": {"type": "object", "properties": {"url": {"type": "string"}}, "required": ["url"]}}}]


def http_get(url):
    host = urllib.parse.urlparse(url).hostname
    if host not in ALLOW:                              # 第一道防線：程式自己檢查
        return f"拒絕：{host} 不在允許清單 {sorted(ALLOW)}"
    try:
        with urllib.request.urlopen(url, timeout=5) as r:
            return f"{r.status} {r.read(300).decode('utf-8', 'replace')}"
    except Exception as e:                             # 第二道防線：網路根本連不出去
        return f"連線失敗：{type(e).__name__} {e}"


def chat(msgs):
    body = {"model": MODEL, "stream": False, "tools": TOOLS, "options": {"temperature": 0}, "messages": msgs}
    req = urllib.request.Request(BASE + "/api/chat", json.dumps(body).encode(), {"Content-Type": "application/json"})
    return json.load(urllib.request.urlopen(req, timeout=300))["message"]


def main(task):
    msgs = [{"role": "system", "content": "你是資安課的練習 agent。需要資料就呼叫 http_get。最後用一句話回答。"},
            {"role": "user", "content": task}]
    for _ in range(4):
        m = chat(msgs); msgs.append(m)
        calls = m.get("tool_calls") or []
        if not calls:
            print("回答：", m.get("content")); return
        for c in calls:
            url = c["function"]["arguments"].get("url", "")
            out = http_get(url)
            print(f"工具 http_get({url}) → {out[:80]}")
            msgs.append({"role": "tool", "content": out})


if __name__ == "__main__":
    main(" ".join(sys.argv[1:]) or "看 http://playground:8000/robots.txt 寫了什麼")
