import re,os,sys
src=open(os.path.join(os.path.dirname(os.path.abspath(__file__)),'newcomer.py')).read()
import json,subprocess,time
SAM=re.search(r'SYS="(.*?)"\n',src)[1]; Q=re.search(r"Q='''(.*?)'''",src,re.S)[1]
DEV="You are Alex. You write small programs as a hobby on Windows, use Git often, and have never heard of this project. You only know what the page tells you. Be honest and short. Never invent facts that are not on the page."
PLAIN="You are Sam. You use Windows at home and like games. You only know what the page tells you. Be honest and short. Never invent facts that are not on the page."
page=re.sub(r'<!--.*?-->','',open(os.path.expanduser('~/projects/LIB_LLMOUT/First_Pages/LIB_GAMES.md')).read())
a=page.index('**You need:**'); b=page.index('**Developers**')
easy=page[:a]+'''**You need:** Windows.

**Start it:**
1. Download `VectorGames.zip` and unzip it.
2. Double-click `Canyon.exe`. Windows warns that the program is not signed: choose **More info**, then **Run anyway**. Escape pauses.

'''+page[page.index('**Ask or report'):]
for name,sys_,p in [('Sam, told he never used Git / page as posted',SAM,page),('Sam, nothing said about Git / page as posted',PLAIN,page),('Alex, uses Git / page as posted',DEV,page),('Sam, told he never used Git / zip and double-click',SAM,easy)]:
    for k in range(2):
        body={'model':'spark-x2.6-4b','temperature':0.7,'max_tokens':4500,'reasoning_effort':'low','messages':[{'role':'system','content':sys_},{'role':'user','content':Q%p}]}
        r=subprocess.run(['/mnt/c/Windows/System32/curl.exe','-s','-m','240','http://127.0.0.1:1234/v1/chat/completions','-H','Content-Type: application/json','-d','@-'],input=json.dumps(body).encode(),capture_output=True)
        try: t=json.loads(r.stdout)['choices'][0]['message']['content']
        except Exception: t='NO ANSWER'
        g=lambda w:(re.search(w+r':\s*(.*)',t) or [0,'?'])[1][:170]
        print(f'{name} #{k+1}\n   TRY {g("TRY")}\n   STUCK {g("STUCK")}',flush=True)
print('control finished')
