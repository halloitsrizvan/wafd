import { getDemo } from "@/lib/demo/store";
import { notFound } from "next/navigation";

export default async function Receipt({params,searchParams}:{params:Promise<{id:string}>,searchParams:Promise<{token?:string}>}) {
  const {id}=await params; const {token=""}=await searchParams;
  const row=getDemo(id,token); if(!row||row.status!=="captured") notFound();
  return <article className="card" style={{maxWidth:700,margin:"50px auto"}}>
    <div className="demo">DEMO RECEIPT — NOT A REAL PAYMENT</div>
    <div className="eyebrow" style={{marginTop:25}}>Contribution receipt</div><h1>{row.receiptNumber}</h1>
    <p>Darul Irfan Islamic Academy, Pandikkad</p>
    <table><tbody><tr><th>Fund</th><td>{row.option.replaceAll("_"," ")}</td></tr><tr><th>Amount</th><td>₹{(row.amountPaise/100).toLocaleString("en-IN")}</td></tr><tr><th>Date</th><td>{new Date(row.createdAt).toLocaleDateString("en-IN")}</td></tr><tr><th>Payment reference</th><td>DEMO-{row.id.slice(0,12)}</td></tr></tbody></table>
    <p className="muted">This is not a tax certificate and makes no claim of tax deductibility.</p>
  </article>;
}

