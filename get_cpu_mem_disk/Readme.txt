# Use crontab -e 编辑定时任务， 设定任务
* * * * * /home/fred/fred-venv/test.sh

# 查看定时任务： crontab -l
# 加执行权限： chmod +x test.sh
# 启动任务： sudo service cron start
