// Render only our own integer-grid rect SVGs to transparent PNGs, at 4x.
import fs from 'node:fs';
import path from 'node:path';
import zlib from 'node:zlib';
const dir=path.resolve(path.dirname(new URL(import.meta.url).pathname),'../wordmarks');
const scale=4;
function crc32(b){let c=0xffffffff;for(const v of b){c^=v;for(let i=0;i<8;i++)c=(c>>>1)^(0xedb88320&-(c&1));}return(c^0xffffffff)>>>0;}
function chunk(type,data){let name=Buffer.from(type);let all=Buffer.concat([name,data]);let len=Buffer.alloc(4);len.writeUInt32BE(data.length);let crc=Buffer.alloc(4);crc.writeUInt32BE(crc32(all));return Buffer.concat([len,all,crc]);}
for(const f of fs.readdirSync(dir).filter(f=>f.endsWith('.svg'))){
 const svg=fs.readFileSync(path.join(dir,f),'utf8');
 const [,w,h]=svg.match(/<svg[^>]* width="(\d+)" height="(\d+)"/);
 const width=Number(w)*scale,height=Number(h)*scale,stride=width*4+1;
 const pixels=Buffer.alloc(stride*height);
 for(const [,sx,sy,sw,sh,c] of svg.matchAll(/<rect x="(\d+)" y="(\d+)" width="(\d+)" height="(\d+)" fill="#([0-9a-fA-F]{6})"\/>/g)){
  const rgb=Buffer.from(c,'hex');for(let y=Number(sy)*scale;y<(Number(sy)+Number(sh))*scale;y++)for(let x=Number(sx)*scale;x<(Number(sx)+Number(sw))*scale;x++){const i=y*stride+1+x*4;pixels[i]=rgb[0];pixels[i+1]=rgb[1];pixels[i+2]=rgb[2];pixels[i+3]=255;}
 }
 const ihdr=Buffer.alloc(13);ihdr.writeUInt32BE(width,0);ihdr.writeUInt32BE(height,4);ihdr[8]=8;ihdr[9]=6;
 fs.writeFileSync(path.join(dir,f.replace(/\.svg$/,'.png')),Buffer.concat([Buffer.from([137,80,78,71,13,10,26,10]),chunk('IHDR',ihdr),chunk('IDAT',zlib.deflateSync(pixels)),chunk('IEND',Buffer.alloc(0))]));
}
