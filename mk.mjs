import postcss from "postcss";
import tw from "@tailwindcss/postcss";
import fs from "fs";
const css=fs.readFileSync("mock2.css","utf8");
const r=await postcss([tw({base:process.cwd()})]).process(css,{from:process.cwd()+"/mock2.css"});
fs.writeFileSync("/home/claude/mock2/site.css",r.css);console.log(r.css.length);
