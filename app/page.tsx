"use client";
import { useMemo, useState } from "react";
import { Search, Copy, Download, Code2, Layers3, Sparkles, Menu, X, ArrowUpRight } from "lucide-react";

type ComponentItem={id:number;title:string;category:string;language:string;description:string;tags:string[];code:string;theme:string};
const items:ComponentItem[]=[
{id:1,title:"Analytics Dashboard",category:"Dashboard",language:"TSX",description:"A clean analytics overview with KPI cards and a compact activity chart.",tags:["analytics","dashboard","cards"],theme:"violet",code:`export default function Dashboard() {
  return <main className="dashboard">
    <h1>Overview</h1>
    <section className="stats">
      <article><span>Revenue</span><strong>$48,290</strong></article>
      <article><span>Active users</span><strong>8,492</strong></article>
    </section>
  </main>;
}`},
{id:2,title:"Glass Login",category:"Forms",language:"HTML",description:"A frosted-glass sign-in panel with a soft gradient backdrop.",tags:["login","glass","auth"],theme:"blue",code:`<form class="login-card">
  <h1>Welcome back</h1>
  <label>Email</label>
  <input type="email" placeholder="you@example.com" />
  <label>Password</label>
  <input type="password" placeholder="••••••••" />
  <button>Sign in</button>
</form>`},
{id:3,title:"Product Spotlight",category:"Cards",language:"TSX",description:"A product card with image area, rating, price and a clear action.",tags:["ecommerce","product","card"],theme:"orange",code:`export function ProductCard() {
  return <article className="product-card">
    <div className="product-image" />
    <span>NEW ARRIVAL</span>
    <h2>Studio Headphones</h2>
    <p>₹8,499</p>
    <button>Add to bag</button>
  </article>;
}`},
{id:4,title:"Bottom Navigation",category:"Navigation",language:"CSS",description:"A compact mobile navigation bar with a floating active state.",tags:["mobile","navigation","tabs"],theme:"green",code:`.bottom-nav {
  position: fixed;
  inset: auto 16px 16px;
  display: flex;
  justify-content: space-around;
  padding: 14px;
  border-radius: 22px;
  background: #171923;
  box-shadow: 0 12px 40px #0003;
}`},
{id:5,title:"Pricing Plans",category:"Cards",language:"TSX",description:"Three-tier pricing with a highlighted recommended plan.",tags:["pricing","saas","plans"],theme:"pink",code:`const plans = ["Starter", "Pro", "Business"];
export function Pricing() {
  return <section className="plans">
    {plans.map(plan => <article key={plan}>
      <h2>{plan}</h2><button>Choose plan</button>
    </article>)}
  </section>;
}`},
{id:6,title:"Gradient CTA",category:"Buttons",language:"CSS",description:"A vibrant gradient button with a subtle hover lift and glow.",tags:["button","gradient","hover"],theme:"cyan",code:`.cta-button {
  border: 0; border-radius: 999px;
  padding: 14px 24px; color: white;
  font-weight: 700;
  background: linear-gradient(110deg,#7c3aed,#2563eb);
  transition: transform .2s, box-shadow .2s;
}
.cta-button:hover { transform: translateY(-2px); }`}
 ,{id:7,title:"Glossy Glass Card",category:"Cards",language:"Dart / Flutter",description:"A custom-painted glassmorphism card with ambient glow, bevelled rim and three colour themes.",tags:["flutter","glassmorphism","custom-painter"],theme:"cyan",code:`// Full source: components/flutter/glossy_card.dart
import 'package:flutter/material.dart';
import 'dart:ui' as ui;
// GlossyCard, GlossTheme, GlossScope, GlossThemeTween and squirclePath
// are implemented in the downloadable source file.
`}];
const categories=["All","Dashboard","Cards","Forms","Navigation","Buttons"];
export default function Home(){
 const [query,setQuery]=useState("");const [category,setCategory]=useState("All");const [active,setActive]=useState<ComponentItem|null>(null);const [menu,setMenu]=useState(false);const [notice,setNotice]=useState("");
 const filtered=useMemo(()=>items.filter(x=>(category==="All"||x.category===category)&&[x.title,x.description,x.category,...x.tags].join(" ").toLowerCase().includes(query.toLowerCase())),[query,category]);
 async function copy(code:string){try{await navigator.clipboard.writeText(code);setNotice("Code copied to clipboard");setTimeout(()=>setNotice(""),2200)}catch{setNotice("Clipboard unavailable in this browser")}}
 function download(item:ComponentItem){const blob=new Blob([item.code],{type:"text/plain"});const url=URL.createObjectURL(blob);const a=document.createElement("a");a.href=url;a.download=item.title.toLowerCase().replace(/[^a-z0-9]+/g,"-")+".txt";a.click();URL.revokeObjectURL(url)}
 return <main className="shell">
 <header className="topbar"><a className="brand" href="#"><span className="brand-icon"><Layers3 size={19}/></span>UI<span className="accent">_</span>Vault</a><nav className={menu?"nav open":"nav"}><a href="#explore">Explore</a><a href="#categories">Categories</a><a href="#about">About</a><a className="admin" href="/admin">Admin studio <ArrowUpRight size={14}/></a></nav><button className="menu-button" onClick={()=>setMenu(!menu)} aria-label="Toggle navigation">{menu?<X/>:<Menu/>}</button></header>
 <section className="hero"><div className="eyebrow"><Sparkles size={14}/> THE COMPONENT LIBRARY</div><h1>Beautiful UI.<br/><span>Ready to build.</span></h1><p>A growing vault of thoughtful interface components. Explore ideas, preview patterns, and take the code straight into your next project.</p><div className="search"><Search size={19}/><input value={query} onChange={e=>setQuery(e.target.value)} placeholder="Search components, tags, categories..."/></div><div className="meta"><span>● {items.length} starter components</span><span>Made for makers ✦</span></div></section>
 <section className="library" id="explore"><div className="section-head"><div><div className="eyebrow muted">THE COLLECTION</div><h2>Explore components <small>{String(filtered.length).padStart(2,"0")}</small></h2></div></div><div className="chips" id="categories">{categories.map(c=><button key={c} onClick={()=>setCategory(c)} className={category===c?"chip selected":"chip"}>{c}</button>)}</div>
 {filtered.length===0?<div className="empty">No components found. Try another search.</div>:<div className="grid">{filtered.map(item=><article className="card" key={item.id}><button className={"preview "+item.theme} onClick={()=>setActive(item)} aria-label={"Preview "+item.title}><div className="mock-window"><div className="mock-dots">● ● ●</div><div className="mock-lines"><i/><i/><i/></div><div className="mock-blocks"><i/><i/><i/></div></div><span>Preview ↗</span></button><div className="card-body"><div className="card-meta"><span>{item.category}</span><small>{item.language}</small></div><h3>{item.title}</h3><p>{item.description}</p><div className="card-bottom"><div>{item.tags.slice(0,2).map(t=><small key={t}>#{t}</small>)}</div><button className="icon-button" onClick={()=>setActive(item)} aria-label="View source"><Code2 size={17}/></button></div></div></article>)}</div>}</section>
 <section className="bottom-cta" id="about"><Code2 size={24}/><div><h2>Your next great interface starts here.</h2><p>Browse the vault, find a pattern, and make it yours.</p></div><a href="#explore">Explore library ↗</a></section><footer><a className="brand" href="#">UI<span className="accent">_</span>Vault</a><span>Built for the love of good interfaces.</span><span>© 2026 UI_Vault</span></footer>
 {active&&<div className="backdrop" onClick={()=>setActive(null)}><section className="modal" onClick={e=>e.stopPropagation()}><div className="modal-head"><div><span className="eyebrow muted">{active.category} · {active.language}</span><h2>{active.title}</h2></div><button className="icon-button" onClick={()=>setActive(null)}><X/></button></div><p>{active.description}</p><div className="code-actions"><button onClick={()=>copy(active.code)}><Copy size={15}/> Copy code</button><button onClick={()=>download(active)}><Download size={15}/> Download</button></div><pre><code>{active.code}</code></pre></section></div>}
 {notice&&<div className="toast">{notice}</div>}
 </main>
}