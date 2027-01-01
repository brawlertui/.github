// Original block lettering. Each character consists of integer grid cells.
// No external font or embedded raster image is needed.
import fs from 'node:fs';
import path from 'node:path';
const out=path.resolve(path.dirname(new URL(import.meta.url).pathname),'../wordmarks');
fs.mkdirSync(out,{recursive:true});
const glyphs = {
 B:['1111110','1111111','1100011','1100011','1111110','1100011','1100011','1111111','1111110'],
 r:['000000','000000','110111','111111','111000','110000','110000','110000','110000'],
 a:['0000000','0000000','0111110','1111111','0000011','0111111','1110011','1111111','0111111'],
 w:['000000000','000000000','110010011','110010011','110111011','110111011','111111111','111101111','011000110'],
 l:['110','110','110','110','110','110','110','110','111'],
 e:['0000000','0000000','0111110','1111111','1100011','1111111','1100000','1111110','0111111'],
 T:['111111111','111111111','000111000','000111000','000111000','000111000','000111000','000111000','000111000'],
 U:['1100011','1100011','1100011','1100011','1100011','1100011','1100011','1111111','0111110'],
 I:['11111','11111','00100','00100','00100','00100','00100','11111','11111']
};
const small={
 Y:['10001','10001','01010','00100','00100','00100','00100'],
 o:['00000','00000','01110','10001','10001','10001','01110'],
 u:['00000','00000','10001','10001','10001','10011','01101'],
 r:['00000','00000','10110','11001','10000','10000','10000'],
 w:['00000','00000','10001','10001','10101','10101','01010'],
 k:['10000','10000','10010','10100','11000','10100','10010'],
 l:['110','010','010','010','010','010','111'],
 '.':['00','00','00','00','00','00','11'],
 ' ':['000','000','000','000','000','000','000']
};
function metrics(s,map,gap){return [...s].reduce((acc,ch)=>acc+map[ch][0].length+gap,0)-gap;}
function draw(s,map,gap,x,y,scale,col){
 let result='';
 for(let i=0;i<s.length;i++){
  const ch=s[i],g=map[ch],color=typeof col==='function'?col(i):col;
  for(let row=0;row<g.length;row++){
   let start=-1;
   for(let j=0;j<=g[row].length;j++){
    if(g[row][j]==='1'&&start===-1) start=j;
    if(g[row][j]!=='1'&&start>=0){
     result+=`<rect x="${x+start*scale}" y="${y+row*scale}" width="${(j-start)*scale}" height="${scale}" fill="${color}"/>`;
     start=-1;
    }
   }
  }
  x+=(g[0].length+gap)*scale;
 }
 return result;
}
const title='BrawlerTUI', tagline='Your work. Your look.';
const variants=[
 ['arcade','#F4DBA5','#44B8D1'],
 ['electric-dusk','#F4DBA5','#8874D9'],
 ['light','#F4DBA5','#F4DBA5'],
 ['dark','#201C2B','#201C2B'],
];
const tw=metrics(title,glyphs,1)*4;
for(const [name,first,second] of variants){
 for(const locked of [false,true]){
  const pad=8, width=tw+pad*2, height=locked?70:52;
  let inside=draw(title,glyphs,1,pad,pad,4,i=>i<7?first:second);
  if(locked){let sw=metrics(tagline,small,1)*2;inside+=draw(tagline,small,1,Math.floor((width-sw)/2),52,2,first);}
  let label=locked?'BrawlerTUI — Your work. Your look.':'BrawlerTUI';
  let svg=`<svg xmlns="http://www.w3.org/2000/svg" width="${width}" height="${height}" viewBox="0 0 ${width} ${height}" role="img" aria-label="${label}" shape-rendering="crispEdges"><title>${label}</title>${inside}</svg>\n`;
  fs.writeFileSync(path.join(out,`brawlertui-${name}${locked?'-tagline':''}.svg`),svg);
 }
}
