#!/usr/bin/env bash
# Agent 统一通知 · 多通道示例。密钥只填本地，勿提交公开仓库。
# 用法: ./notify.sh "标题" "正文"
TITLE="${1:?title}"; BODY="${2:?body}"; CHANNEL="${CHANNEL:-wxpusher}"

case "$CHANNEL" in
  wxpusher) # 国内默认：免费推微信。SPT 在 WxPusher 后台获取
    curl -s -X POST "https://wxpusher.zjiecode.com/api/send/message/simple-push" \
      -H "Content-Type: application/json" \
      -d "{\"spt\":\"<YOUR_SPT>\",\"summary\":\"$TITLE\",\"content\":\"$BODY\",\"contentType\":1}" ;;
  ntfy) # 海外默认：免费250条/天。topic 须用随机长名（topic名即密码）
    curl -s -H "Title: $TITLE" -d "$BODY" "https://ntfy.sh/<YOUR_RANDOM_TOPIC>" ;;
  bark) # iOS
    curl -s "https://api.day.app/<YOUR_BARK_KEY>/$TITLE/$BODY" ;;
  pushover) # 海外付费一次，紧急级可加 priority=2 重复提醒
    curl -s -F "token=<YOUR_APP_TOKEN>" -F "user=<YOUR_USER_KEY>" \
      -F "title=$TITLE" -F "message=$BODY" https://api.pushover.net/1/messages.json ;;
  serverchan) # 国内低频关键告警，免费5条/天
    curl -s "https://sctapi.ftqq.com/<YOUR_SENDKEY>.send" -d "title=$TITLE&desp=$BODY" ;;
esac
echo
