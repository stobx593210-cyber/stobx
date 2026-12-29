
document.querySelectorAll('pre').forEach(function(pre){
  var b=document.createElement('button');b.className='copy';b.textContent='Copy';
  b.onclick=function(){navigator.clipboard.writeText(pre.innerText.replace(/^Copy\n?/,''));b.textContent='Copied';setTimeout(function(){b.textContent='Copy'},1400)};
  pre.appendChild(b);
});
var s=document.getElementById('sigsearch');
if(s){s.addEventListener('input',function(){
  var q=s.value.toLowerCase();
  document.querySelectorAll('tbody tr').forEach(function(r){r.style.display=r.innerText.toLowerCase().includes(q)?'':'none'});
});}
