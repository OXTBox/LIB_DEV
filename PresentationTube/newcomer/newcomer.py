import json,subprocess,sys,os,time,re
P=os.path.expanduser('~/projects/LIB_LLMOUT/First_Pages'); OUT=sys.argv[1]; names=sys.argv[2:]
SYS="You are Sam. You use Windows at home and like games. You are not a programmer and have never used Git, WSL or an IDE. You only know what the page tells you. Be honest and short. Never invent facts that are not on the page."
Q='''Here is the front page of a project you found on GitHub:

<<<
%s
>>>

Answer in exactly these five lines:
WHAT: what is this, in one plain sentence?
FIRST: the very first thing you would do.
STUCK: the first step where you would get stuck and why (or: nowhere).
WORDS: up to five words or names on the page you do not understand.
TRY: yes or no, would you go on and try it?'''
for n in names:
    t=re.sub(r'<!--.*?-->','',open(f'{P}/{n}.md').read())
    b={'model':'spark-x2.6-4b','temperature':0.2,'max_tokens':4500,'reasoning_effort':'low','messages':[{'role':'system','content':SYS},{'role':'user','content':Q%t}]}
    s=time.time()
    r=subprocess.run(['/mnt/c/Windows/System32/curl.exe','-s','-m','150','http://127.0.0.1:1234/v1/chat/completions','-H','Content-Type: application/json','-d','@-'],input=json.dumps(b).encode(),capture_output=True)
    try: a=json.loads(r.stdout)['choices'][0]['message']['content'].strip()
    except Exception as e: a='NO ANSWER '+r.stdout.decode('utf-8','replace')[:200]
    with open(OUT,'a') as f: f.write(f'## {n} ({time.time()-s:.0f} s)\n{a}\n\n')
