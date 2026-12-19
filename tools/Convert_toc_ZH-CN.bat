@echo off
cd /d "%~dp0"
python hhc_to_toc.py --title "CLaunch °ïÖú" --lang zh-CN --encoding CP936 "%1" toc.html
