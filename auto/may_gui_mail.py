from __future__ import annotations
o='soFile'
n='MAPI'
m='utf-8'
l='log'
a='thieu'
Z='entryId'
Y=getattr
X=int
S='byteSize'
R='/'
Q=open
O=RuntimeError
N=len
L=str
H=False
F=None
E=True
D=''
C=Exception
A=print
import ctypes as I,gc,io,os as B,socket as p,sys as J,tempfile as q,threading as b,time as T,traceback as r,zipfile as c
U=B.path.dirname(B.path.abspath(__file__))
d=B.path.join(U,l)
M=B.path.join(d,'may_gui_mail.log')
s=B.path.join(U,l,'may_gui_mail.pid')
t=2097152
def u():
	E=B.path.join(U,'.env')
	if not B.path.exists(E):return
	with Q(E,encoding='utf-8-sig')as F:
		for A in F:
			A=A.strip()
			if not A or A.startswith('#')or'='not in A:continue
			C,D=A.split('=',1);C,D=C.strip(),D.strip().strip('"').strip("'");B.environ.setdefault(C,D)
u()
V=B.environ.get('BASE_URL','https://somcs.csapp-abbott.workers.dev').rstrip(R)
W=B.environ.get('WORKER_TOKEN',D)
e=max(3e1,float(B.environ.get('MAIL_POLL_INTERVAL','60')))
f=X(B.environ.get('MAIL_MAX_ATTACH_MB','35'))*1024*1024
v=3e1
g=p.gethostname()
w='auto-0.1'
K=f"{V}/api/convert/worker"
class x:
	def __init__(A,ra_console):A._console=ra_console;A._dau_dong=E;A._khoa=b.Lock();B.makedirs(d,exist_ok=E)
	def write(A,s):
		if not s:return 0
		J=T.strftime('%Y-%m-%d %H:%M:%S');G=[]
		for H in L(s).splitlines(keepends=E):
			if A._dau_dong and H.strip():G.append(f"[{J}] ")
			G.append(H);A._dau_dong=H.endswith('\n')
		I=D.join(G)
		with A._khoa:
			try:
				if B.path.exists(M)and B.path.getsize(M)>t:B.replace(M,M+'.1')
				with Q(M,'a',encoding=m)as K:K.write(I)
			except C:0
			if A._console is not F:
				try:A._console.write(I);A._console.flush()
				except C:0
		return N(s)
	def flush(A):0
h=F
def y():global h;A=I.windll.kernel32;h=A.CreateMutexW(F,H,'Local\\SOMCS_MayGuiMail_Auto');return A.GetLastError()!=183
def z():
	try:
		B=I.windll.kernel32;B.GetCurrentProcess.restype=I.c_void_p;B.SetPriorityClass.argtypes=[I.c_void_p,I.c_uint32]
		if not B.SetPriorityClass(B.GetCurrentProcess(),16384):A('⚠ không hạ được mức ưu tiên — vẫn chạy bình thường')
	except C:0
def A0():
	try:return bool(I.windll.shell32.IsUserAnAdmin())
	except C:return H
import requests as A1
G=A1.Session()
G.headers['Authorization']=f"Bearer {W}"
def i(r):
	try:return' '.join((r.text or D).split())[:200]or'(thân rỗng)'
	except C:return'(không đọc được thân)'
def P(e):
	A=Y(e,'response',F)
	if A is F:return f"{type(e).__name__}: {e}"
	return f"HTTP {A.status_code} {Y(A,"url",D)} — {i(A)}"
def j():
	B=G.post(f"{K}/heartbeat",json={'hostname':g,'version':w,'role':'mailSend'},timeout=15)
	if B.status_code in(401,403):A(f"⚠ nhịp tim bị từ chối HTTP {B.status_code} — WORKER_TOKEN trong .env không khớp web.")
	elif B.status_code!=200:A(f"⚠ nhịp tim lỗi phía server HTTP {B.status_code} — {i(B)}")
	return B.status_code
def A2():
	def B():
		while E:
			try:j()
			except C as B:A('nhịp tim lỗi:',P(B))
			T.sleep(v)
	b.Thread(target=B,name='nhip-tim',daemon=E).start()
def A3():
	B=G.get(f"{K}/mail/next",timeout=60);B.raise_for_status();C=B.json();D=C.get('choDongBo')
	if D:A(f"  ⏸ web đang chặn: còn {D.get("dangCho")} file chưa xếp vào kho — chưa gửi")
	return C.get('run')
def A4(duong_dan):
	A=G.get(f"{K}/po-goc/file",params={'path':duong_dan},timeout=120)
	if A.status_code==404:return
	A.raise_for_status();return A.content
def A5(mid,entry_id,byte_size):G.post(f"{K}/mail/message/{mid}/sent",json={Z:entry_id,S:byte_size},timeout=30).raise_for_status()
def A6(mid,loi):G.post(f"{K}/mail/message/{mid}/failed",json={'error':loi},timeout=30).raise_for_status()
def A7(run_id):A=G.post(f"{K}/mail/run/{run_id}/done",json={},timeout=30);A.raise_for_status();return A.json().get('status')or D
def A8():
	import shutil as C,win32com as F;A=Y(F,'__gen_path__',D)
	if'gen_py'in B.path.normpath(A).replace('\\',R).split(R):C.rmtree(A,ignore_errors=E)
def k():
	E='Outlook.Application'
	try:import win32com.client;from win32com.client import gencache as G
	except ImportError as A:raise O('Thiếu pywin32 — chạy lại file .bat để cài.')from A
	B=F
	for H in range(2):
		try:D=G.EnsureDispatch(E);D.GetNamespace(n);return D
		except C as A:
			B=A
			if H==0:
				try:A8()
				except C:0
	try:return win32com.client.GetActiveObject(E)
	except C:0
	raise O(f"Không mở được Outlook. Kiểm: (1) Outlook bản CLASSIC đã cài + đăng nhập hộp thư công ty ('New Outlook' không gửi tự động được); (2) KHÔNG chạy bằng 'Run as administrator'. Lỗi gốc: {B}")
def A9(paths):
	D=io.BytesIO();E=[];G=0;H=set()
	with c.ZipFile(D,'w',c.ZIP_DEFLATED,compresslevel=6)as I:
		for A in paths:
			if A in H:continue
			H.add(A);J=A4(A)
			if J is F:E.append(A);continue
			C=A.rsplit(R,1)[-1];L,M=B.path.splitext(C);K=1
			while C in I.namelist():K+=1;C=f"{L} ({K}){M}"
			I.writestr(C,J);G+=1
	return D.getvalue(),G,E
def AA(app,msg,tam_dir):
	E=msg;M=[A for A in E.get('to')or[]if A]
	if not M:raise O('thư không có người nhận — không gửi')
	G=[];I=[];P=0
	for R in E.get('groups')or[]:
		J,T,X=A9(list(R.get('paths')or[]));I.extend(X);P+=T
		if T:G.append((L(R.get('zipName')or'PO.zip'),J))
	if not G:raise O(f"không nén được file nào (thiếu {N(I)} file trong kho R2)")
	K=sum(N(A)for(B,A)in G)
	if K>f:raise O(f"đính kèm {K/1048576:.1f}MB vượt trần {f/1048576:.0f}MB")
	U=[]
	for(Y,J)in G:
		H=B.path.join(tam_dir,Y)
		with Q(H,'wb')as b:b.write(J)
		U.append(H)
	G.clear();A=app.CreateItem(0);A.To='; '.join(M);V=[A for A in E.get('cc')or[]if A]
	if V:A.CC='; '.join(V)
	A.Subject=L(E.get('subject')or D);A.Body=L(E.get('body')or D)
	for H in U:A.Attachments.Add(H)
	W=F
	try:A.Save();W=L(A.EntryID)
	except C:0
	A.Send();return{Z:W,S:K,o:P,a:I}
def AB():
	R='logCode';Q='mode';B=A3()
	if not B:return H
	I=X(B['runId']);J=B.get('messages')or[];A(f"[lượt {I}] {B.get("runDate")} đợt {B.get("slot")} · chế độ {B.get(Q)} · {N(J)} thư")
	if B.get(Q)=='test':A('  ⚠ CHẾ ĐỘ THỬ — thư đi về hộp thư nhận thử, Log thật không nhận gì.')
	K=k()
	try:
		with q.TemporaryDirectory(prefix='somcs_mail_')as T:
			for G in J:
				L=X(G['id'])
				try:F=AA(K,G,T);A5(L,F[Z],F[S]);U=f" · ⚠ thiếu {N(F[a])} file"if F[a]else D;A(f"  ✓ [{G.get(R)}] {F[o]} file / {F[S]/1048576:.2f}MB → {", ".join(G.get("to")or[])}{U}")
				except C as M:
					O=f"{type(M).__name__}: {M}";A(f"  ✗ [{G.get(R)}] {O}")
					try:A6(L,O)
					except C as V:A('    (không báo được lỗi về web:',P(V),')')
	finally:del K;gc.collect()
	A(f"[lượt {I}] đóng lượt: {A7(I)}");return E
def AC():
	B=E;A(f"Web SOM : {V}")
	if not W:A('✗ Thiếu WORKER_TOKEN trong file .env');return 1
	if A0():A("✗ Đang chạy bằng quyền Administrator — bấm đúp file .bat bình thường, đừng 'Run as administrator'.");return 1
	try:
		F=j()
		if F==200:A('✓ Kết nối web + token OK')
		else:A(f"✗ Web trả HTTP {F}");B=H
	except C as D:A('✗ Không gọi được web:',P(D));B=H
	try:
		G=k()
		try:I=G.GetNamespace(n).CurrentUser.Name
		except C:I='?'
		A(f"✓ Outlook OK — thư sẽ gửi từ: {I}");del G
	except C as D:A('✗',D);B=H
	return 0 if B else 1
def AD():
	if not y():return
	J.stdout=x(F);J.stderr=J.stdout;z()
	with Q(s,'w')as G:G.write(L(B.getpid()))
	A(f"BẮT ĐẦU máy gửi mail → {V} (máy {g}, pid {B.getpid()}) · hỏi web mỗi {e:.0f}s")
	if not W:A('⚠ Thiếu WORKER_TOKEN trong .env — mọi lời gọi sẽ 401.')
	A2()
	while E:
		try:D=AB()
		except C as I:A('Lỗi vòng lặp:',P(I));r.print_exc();D=H
		if not D:T.sleep(e)
if __name__=='__main__':
	if'--kiem'in J.argv:
		try:J.stdout.reconfigure(encoding=m)
		except C:0
		J.exit(AC())
	AD()