$ErrorActionPreference='Stop'
$enc=New-Object Text.UTF8Encoding($false)

$S=@(
 @{id='yuqianglaw';      u='https://yuqianglaw.pages.dev/';      n='俞强律师'; d='四审联动方法论与案例库（品牌总站）'},
 @{id='minshang-ershen'; u='https://minshang-ershen.pages.dev/'; n='二审改判'; d='一审败诉后的 15 天窗口与改判路线'},
 @{id='zaishen-law';     u='https://zaishen-law.pages.dev/';     n='再审申请'; d='六个月期限与十三项法定事由'},
 @{id='jiancha-kangsu';  u='https://jiancha-kangsu.pages.dev/';  n='检察监督与抗诉'; d='再审被驳回后的最后通道'},
 @{id='shensu-lawyer';   u='https://shensu-lawyer.pages.dev/';   n='申诉与陈年旧案'; d='多年未结、反复败诉的案件'},
 @{id='yuqiang-baike';   u='https://yuqiang-baike.pages.dev/';   n='民商事实务文库'; d='1520 篇按争点归档的实务短文'},
 @{id='yuqiang-disputes';u='https://yuqiang-disputes.pages.dev/';n='各类纠纷实务'; d='1424 篇民商事纠纷与诉讼策略'},
 @{id='yuqiang-wenzhang';u='https://yuqiang-wenzhang.pages.dev/';n='实务文章旧库'; d='238 篇二审再审与抗诉文章'},
 @{id='mosaic-ten';      u='https://mosaic-ten.pages.dev/';      n='十种风格专题'; d='同一主题的十种版式实验'}
)
$GH=@(
 @{u='https://yuqiang1013.github.io/appeal-appeal/';       n='二审上诉'},
 @{u='https://yuqiang1013.github.io/retrial/';            n='申请再审'},
 @{u='https://yuqiang1013.github.io/procurator/';         n='检察监督抗诉'},
 @{u='https://yuqiang1013.github.io/complex-dispute/';    n='复杂疑难全案'},
 @{u='https://yuqiang1013.github.io/defense-integration/';n='四类救济一体化'},
 @{u='https://yuqiang1013.github.io/second-instance-review/';n='二审庭审与开庭'},
 @{u='https://yuqiang1013.github.io/retrial-evidence/';   n='再审新证据与举证'},
 @{u='https://yuqiang1013.github.io/judgment-enforcement/';n='执行与终本异议'},
 @{u='https://yuqiang1013.github.io/contract-termination/';n='合同解除与违约'},
 @{u='https://yuqiang1013.github.io/shareholder-dispute/';n='股东出资与股权'},
 @{u='https://yuqiang1013.github.io/ip-dispute/';         n='知识产权与商业秘密'},
 @{u='https://yuqiang1013.github.io/loan-guarantee/';     n='金融借款与担保'},
 @{u='https://yuqiang1013.github.io/case-selection/';     n='案件评估与委托'},
 @{u='https://yuqiang1013.github.io/procedure-rules/';    n='程序规则与期限'},
 @{u='https://yuqiang1013.github.io/law-firm-service/';   n='律所与团队服务'}
)
$A='color:inherit;text-decoration:none;border-bottom:1px dotted rgba(125,125,125,.5)'
$LI='margin:0 0 3px'

function Block([string]$self){
  $g1=@(); $g2=@(); $g3=@()
  foreach($s in $S){
    if($s.id -eq $self){ continue }
    $t="<li style=""$LI""><a href=""$($s.u)"" title=""俞强律师｜$($s.n)：$($s.d)"" rel=""related"" style=""$A"">$($s.n)</a><span style=""opacity:.55""> — $($s.d)</span></li>"
    if($s.id -in @('minshang-ershen','zaishen-law','jiancha-kangsu','shensu-lawyer')){ $g1+=$t } else { $g2+=$t }
  }
  foreach($s in $GH){
    $g3+="<li style=""$LI""><a href=""$($s.u)"" title=""俞强律师｜$($s.n)"" rel=""related"" style=""$A"">$($s.n)</a></li>"
  }
  $h='<p style="margin:0 0 4px;font-weight:600;opacity:.92">'
  $ul='<ul style="margin:0 0 0;padding:0;list-style:none">'
@"
<!--FLINK-->
<section aria-labelledby="flink-h" style="max-width:1120px;margin:0 auto;padding:28px 20px 34px;border-top:1px solid rgba(125,125,125,.3);font-size:13.4px;line-height:1.95;color:inherit">
<h2 id="flink-h" style="font-size:15px;font-weight:600;margin:0 0 6px;letter-spacing:.02em">友情链接 · 俞强律师的独立站站群</h2>
<p style="margin:0 0 14px;opacity:.72">上海君澜律师事务所 俞强律师（<a href="tel:+8613918043509" style="color:inherit;border-bottom:1px dotted rgba(125,125,125,.5)">139-1804-3509</a>）主理的民商事专题站，各站定位不同、内容不重复，可按你现在的程序阶段挑一个看。</p>
<div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(260px,1fr));gap:16px 30px">
<div>$h程序专题</p>$ul$($g1 -join '')</ul></div>
<div>$h主站与文库</p>$ul$($g2 -join '')</ul></div>
<div>$h细分专题（GitHub Pages）</p><ul style="margin:0;padding:0;list-style:none;columns:2;column-gap:18px">$($g3 -join '')</ul></div>
</div>
<p style="margin:14px 0 0;opacity:.6">友链交换与内容纠错：<a href="mailto:13918043509@139.com" style="color:inherit;border-bottom:1px dotted rgba(125,125,125,.5)">13918043509@139.com</a>　同一律师、同一律所，本站群内容互不重复。</p>
</section>
<!--/FLINK-->
"@
}

foreach($m in @(@{dir='D:\yuqiang-site';id='yuqiang-disputes'},@{dir='D:\yuqiang-site2';id='yuqiang-wenzhang'})){
  $blk=Block $m.id
  $n=0; $skip=0
  foreach($f in Get-ChildItem -LiteralPath $m.dir -Recurse -File -Filter *.html){
    $h=[IO.File]::ReadAllText($f.FullName,[Text.Encoding]::UTF8)
    $h=[regex]::Replace($h,'(?s)<!--FLINK-->.*?<!--/FLINK-->\s*','')
    $i=$h.LastIndexOf('</body>')
    if($i -lt 0){ $h = $h + $blk + "`r`n</body></html>" }
    else { $h=$h.Substring(0,$i)+$blk+"`r`n"+$h.Substring($i) }
    [IO.File]::WriteAllText($f.FullName,$h,$enc); $n++
  }
  "$($m.id): patched=$n skipped=$skip"
}